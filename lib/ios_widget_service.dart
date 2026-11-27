import 'dart:convert';
import 'dart:io';

import 'package:home_widget/home_widget.dart';
import 'package:intl/intl.dart';

/// Syncs recent JotMsg notes to the iOS home screen widget via App Groups.
/// Number of recent messages synced to the iOS home-screen widget.
/// Override at build time with:
///   flutter build ios --dart-define=IOS_WIDGET_RECENT_LIMIT=40
const int iosWidgetRecentMessageLimit = int.fromEnvironment(
  'IOS_WIDGET_RECENT_LIMIT',
  defaultValue: 30,
);

class IosWidgetService {
  static const appGroupId = 'group.com.codestopapp.jotmsg';
  static const iosWidgetName = 'JotMsgWidget';

  static Future<void> initialize() async {
    if (!Platform.isIOS) return;
    await HomeWidget.setAppGroupId(appGroupId);
  }

  /// Updates widget data from app messages. [getText], [getTimestamp], etc. avoid
  /// coupling this file to the Message class in main.dart.
  static Future<void> syncMessages({
    required String Function(dynamic message) getText,
    required DateTime Function(dynamic message) getTimestamp,
    required List<String> Function(dynamic message) getTags,
    required bool Function(dynamic message) isDrawing,
    required bool Function(dynamic message) isImage,
    required Iterable<dynamic> messages,
  }) async {
    if (!Platform.isIOS) return;

    final sorted = messages.toList()
      ..sort((a, b) => getTimestamp(b).compareTo(getTimestamp(a)));

    final recent = sorted.take(iosWidgetRecentMessageLimit).map((message) {
      final text = getText(message);
      final preview = _previewText(
        text: text,
        isDrawing: isDrawing(message),
        isImage: isImage(message),
      );
      return {
        'text': preview,
        'time': _formatTime(getTimestamp(message)),
        'tags': getTags(message).take(2).toList(),
      };
    }).toList();

    await HomeWidget.saveWidgetData<String>(
      'recent_messages',
      jsonEncode(recent),
    );
    await HomeWidget.saveWidgetData<int>('message_count', messages.length);
    await HomeWidget.saveWidgetData<String>('app_name', 'JotMsg');
    await HomeWidget.updateWidget(iOSName: iosWidgetName);
  }

  static String _previewText({
    required String text,
    required bool isDrawing,
    required bool isImage,
  }) {
    if (isDrawing) return 'Drawing';
    if (isImage) return 'Photo';
    final trimmed = text.trim();
    if (trimmed.isEmpty) return 'Note';
    return trimmed.length > 120 ? '${trimmed.substring(0, 117)}...' : trimmed;
  }

  static String _formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final messageDay = DateTime(timestamp.year, timestamp.month, timestamp.day);

    if (messageDay == today) {
      return DateFormat.jm().format(timestamp);
    }
    if (messageDay == today.subtract(const Duration(days: 1))) {
      return 'Yesterday';
    }
    return DateFormat.MMMd().format(timestamp);
  }
}
