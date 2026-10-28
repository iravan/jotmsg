import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jotmsg/main.dart';

void main() {
  testWidgets('App launches without errors', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Messages render oldest at top, latest at bottom', (
    WidgetTester tester,
  ) async {
    final now = DateTime.now();
    Map<String, dynamic> msg(String id, String text, DateTime t) =>
        {'id': id, 'text': text, 'timestamp': t.toIso8601String(), 'tags': []};
    SharedPreferences.setMockInitialValues({
      'isFirstRun': false,
      'messages': jsonEncode([
        msg('1', 'older message', now.subtract(const Duration(days: 3))),
        msg('2', 'latest message', now),
      ]),
    });

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    double y(Finder f) => tester.getTopLeft(f).dy;
    final older = find.text('older message');
    final today = find.text('Today');
    final latest = find.text('latest message');
    expect(y(older), lessThan(y(today)));
    expect(y(today), lessThan(y(latest)));
  });
}
