import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path_provider/path_provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:jotmsg/l10n/app_localizations.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:jotmsg/ios_widget_service.dart';

// App constants - will be replaced with localization
const String appName = 'JotMsg';

// Drawing screen widget
class DrawingScreen extends StatefulWidget {
  final Function(String) onDrawingSaved;
  final String? existingDrawingPath; // Path to existing drawing for editing
  final String? messageId; // Message ID if editing

  const DrawingScreen({
    super.key,
    required this.onDrawingSaved,
    this.existingDrawingPath,
    this.messageId,
  });

  @override
  State<DrawingScreen> createState() => _DrawingScreenState();
}

class _DrawingScreenState extends State<DrawingScreen> {
  List<_Stroke> _strokes = []; // List of completed strokes
  _Stroke? _currentStroke; // Current stroke being drawn
  final ValueNotifier<_Stroke?> _currentStrokeNotifier =
      ValueNotifier<_Stroke?>(null);
  Color _currentColor = Colors.black;
  double _strokeWidth = 3.0;
  bool _isDrawing = false;
  ui.Image? _backgroundImage; // Background image when editing

  void _clearDrawing() {
    setState(() {
      _strokes.clear();
      _currentStroke = null;
      // When editing, also clear the original drawing so user can start fresh
      if (_backgroundImage != null) {
        _backgroundImage!.dispose();
        _backgroundImage = null;
      }
    });
  }

  Future<void> _loadExistingDrawing() async {
    if (widget.existingDrawingPath != null &&
        widget.existingDrawingPath!.isNotEmpty) {
      try {
        final file = File(widget.existingDrawingPath!);
        if (await file.exists()) {
          final bytes = await file.readAsBytes();
          final codec = await ui.instantiateImageCodec(bytes);
          final frame = await codec.getNextFrame();
          setState(() {
            _backgroundImage = frame.image;
          });
        }
      } catch (e) {
        // Ignore errors when loading
        debugPrint('Error loading existing drawing: $e');
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _loadExistingDrawing();
  }

  @override
  void dispose() {
    _currentStrokeNotifier.dispose();
    _backgroundImage?.dispose();
    super.dispose();
  }

  Future<void> _saveDrawing() async {
    if (_strokes.isEmpty && _currentStroke == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)?.drawingEmpty ?? 'Drawing is empty',
          ),
        ),
      );
      return;
    }

    try {
      final directory = await getApplicationDocumentsDirectory();
      // Use existing path if editing, otherwise create new path
      final imagePath =
          widget.existingDrawingPath ??
          '${directory.path}/drawing_${DateTime.now().millisecondsSinceEpoch}.png';

      // Get the canvas size from MediaQuery
      final mediaQuery = MediaQuery.of(context);
      final size = Size(
        mediaQuery.size.width,
        mediaQuery.size.height -
            mediaQuery.padding.top -
            kToolbarHeight -
            80, // Approximate height of color picker bar
      );

      if (size.width <= 0 || size.height <= 0) {
        throw Exception('Invalid canvas size');
      }

      // Create a picture recorder
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);

      // Draw white background
      canvas.drawRect(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Paint()..color = Colors.white,
      );

      // Draw background image if editing
      if (_backgroundImage != null) {
        final imageWidth = _backgroundImage!.width.toDouble();
        final imageHeight = _backgroundImage!.height.toDouble();
        final scaleX = size.width / imageWidth;
        final scaleY = size.height / imageHeight;
        final scale = scaleX < scaleY ? scaleX : scaleY;

        final scaledWidth = imageWidth * scale;
        final scaledHeight = imageHeight * scale;
        final offsetX = (size.width - scaledWidth) / 2;
        final offsetY = (size.height - scaledHeight) / 2;

        canvas.drawImageRect(
          _backgroundImage!,
          Rect.fromLTWH(0, 0, imageWidth, imageHeight),
          Rect.fromLTWH(offsetX, offsetY, scaledWidth, scaledHeight),
          Paint(),
        );
      }

      // Draw all strokes
      final allStrokes = List<_Stroke>.from(_strokes);
      if (_currentStroke != null) {
        allStrokes.add(_currentStroke!);
      }

      for (final stroke in allStrokes) {
        if (stroke.points.length < 2) continue;

        final paint = Paint()
          ..color = stroke.color
          ..strokeWidth = stroke.width
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke;

        final path = Path();
        path.moveTo(stroke.points[0].dx, stroke.points[0].dy);
        for (int i = 1; i < stroke.points.length; i++) {
          path.lineTo(stroke.points[i].dx, stroke.points[i].dy);
        }
        canvas.drawPath(path, paint);
      }

      // Convert to image
      final picture = recorder.endRecording();
      final image = await picture.toImage(
        size.width.toInt(),
        size.height.toInt(),
      );
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final bytes = byteData!.buffer.asUint8List();

      // Save to file
      final file = File(imagePath);
      await file.writeAsBytes(bytes);

      // If editing, pass the message ID along with the path
      widget.onDrawingSaved(imagePath);
      Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error saving drawing: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)?.drawing ?? 'Drawing'),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: _clearDrawing,
            tooltip: AppLocalizations.of(context)?.clear ?? 'Clear',
          ),
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveDrawing,
            tooltip: AppLocalizations.of(context)?.save ?? 'Save',
          ),
        ],
      ),
      body: Column(
        children: [
          // Color and stroke width selector
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              border: Border(
                bottom: BorderSide(
                  color: Theme.of(
                    context,
                  ).colorScheme.outline.withValues(alpha: 0.12),
                ),
              ),
            ),
            child: Row(
              children: [
                // Color picker - scrollable
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children:
                          [
                                Colors.black,
                                Colors.red,
                                Colors.blue,
                                Colors.green,
                                Colors.orange,
                                Colors.purple,
                                Colors.pink,
                              ]
                              .map(
                                (color) => GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _currentColor = color;
                                    });
                                  },
                                  child: Container(
                                    width: 32,
                                    height: 32,
                                    margin: const EdgeInsets.only(right: 8),
                                    decoration: BoxDecoration(
                                      color: color,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: _currentColor == color
                                            ? Theme.of(
                                                context,
                                              ).colorScheme.onSurface
                                            : Colors.transparent,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Stroke width selector
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () {
                        setState(() {
                          _strokeWidth = (_strokeWidth - 1).clamp(1.0, 20.0);
                        });
                      },
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 32,
                        minHeight: 32,
                      ),
                    ),
                    SizedBox(
                      width: 30,
                      child: Text(
                        '${_strokeWidth.toInt()}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        setState(() {
                          _strokeWidth = (_strokeWidth + 1).clamp(1.0, 20.0);
                        });
                      },
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 32,
                        minHeight: 32,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Drawing canvas
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return RepaintBoundary(
                  child: Container(
                    color: Colors.white,
                    width: constraints.maxWidth,
                    height: constraints.maxHeight,
                    child: Listener(
                      behavior: HitTestBehavior.opaque,
                      onPointerDown: (event) {
                        setState(() {
                          _isDrawing = true;
                          _currentStroke = _Stroke(
                            points: [event.localPosition],
                            color: _currentColor,
                            width: _strokeWidth,
                          );
                          _currentStrokeNotifier.value = _currentStroke;
                        });
                      },
                      onPointerMove: (event) {
                        if (_isDrawing && _currentStroke != null) {
                          // Add point to current stroke
                          _currentStroke!.points.add(event.localPosition);
                          // Create new instance with updated points to trigger repaint
                          final updatedStroke = _Stroke(
                            points: List<Offset>.from(_currentStroke!.points),
                            color: _currentStroke!.color,
                            width: _currentStroke!.width,
                          );
                          _currentStroke = updatedStroke;
                          // Update notifier - this triggers ValueListenableBuilder immediately
                          _currentStrokeNotifier.value = updatedStroke;
                        }
                      },
                      onPointerUp: (event) {
                        setState(() {
                          _isDrawing = false;
                          if (_currentStroke != null &&
                              _currentStroke!.points.length > 0) {
                            _strokes.add(_currentStroke!);
                            _currentStroke = null;
                            _currentStrokeNotifier.value = null;
                          }
                        });
                      },
                      onPointerCancel: (event) {
                        setState(() {
                          _isDrawing = false;
                          if (_currentStroke != null &&
                              _currentStroke!.points.length > 0) {
                            _strokes.add(_currentStroke!);
                            _currentStroke = null;
                            _currentStrokeNotifier.value = null;
                          }
                        });
                      },
                      child: RepaintBoundary(
                        child: ValueListenableBuilder<_Stroke?>(
                          valueListenable: _currentStrokeNotifier,
                          builder: (context, currentStroke, child) {
                            return CustomPaint(
                              painter: DrawingPainter(
                                _strokes,
                                currentStroke,
                                _backgroundImage,
                              ),
                              size: Size(
                                constraints.maxWidth,
                                constraints.maxHeight,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Stroke {
  List<Offset> points;
  Color color;
  double width;

  _Stroke({required this.points, required this.color, required this.width});
}

class DrawingPainter extends CustomPainter {
  final List<_Stroke> strokes;
  final _Stroke? currentStroke;
  final ui.Image? backgroundImage;

  DrawingPainter(this.strokes, this.currentStroke, this.backgroundImage);

  @override
  void paint(Canvas canvas, Size size) {
    // Draw background image if editing
    if (backgroundImage != null) {
      // Calculate scaling to fit the image within the canvas
      final imageWidth = backgroundImage!.width.toDouble();
      final imageHeight = backgroundImage!.height.toDouble();
      final scaleX = size.width / imageWidth;
      final scaleY = size.height / imageHeight;
      final scale = scaleX < scaleY ? scaleX : scaleY;

      final scaledWidth = imageWidth * scale;
      final scaledHeight = imageHeight * scale;
      final offsetX = (size.width - scaledWidth) / 2;
      final offsetY = (size.height - scaledHeight) / 2;

      canvas.drawImageRect(
        backgroundImage!,
        Rect.fromLTWH(0, 0, imageWidth, imageHeight),
        Rect.fromLTWH(offsetX, offsetY, scaledWidth, scaledHeight),
        Paint(),
      );
    }

    // Draw all completed strokes
    for (final stroke in strokes) {
      if (stroke.points.length < 2) continue;

      final paint = Paint()
        ..color = stroke.color
        ..strokeWidth = stroke.width
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;

      final path = Path();
      path.moveTo(stroke.points[0].dx, stroke.points[0].dy);
      for (int i = 1; i < stroke.points.length; i++) {
        path.lineTo(stroke.points[i].dx, stroke.points[i].dy);
      }
      canvas.drawPath(path, paint);
    }

    // Draw current stroke being drawn
    if (currentStroke != null && currentStroke!.points.length >= 2) {
      final paint = Paint()
        ..color = currentStroke!.color
        ..strokeWidth = currentStroke!.width
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;

      final path = Path();
      path.moveTo(currentStroke!.points[0].dx, currentStroke!.points[0].dy);
      for (int i = 1; i < currentStroke!.points.length; i++) {
        path.lineTo(currentStroke!.points[i].dx, currentStroke!.points[i].dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(DrawingPainter oldDelegate) {
    // Always repaint - we want instant feedback
    // The RepaintBoundary will optimize this
    return true;
  }
}

class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashWidth;
  final double dashSpace;
  final double borderRadius;

  DashedBorderPainter({
    required this.color,
    this.strokeWidth = 1.5,
    this.dashWidth = 4.0,
    this.dashSpace = 3.0,
    this.borderRadius = 12.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final radius = borderRadius;

    // Draw dashed border by drawing small segments
    void drawDashedLine(Offset start, Offset end) {
      final path = Path();
      final distance = (end - start).distance;
      final direction = (end - start) / distance;
      double currentDistance = 0;

      while (currentDistance < distance) {
        final dashStart = start + direction * currentDistance;
        final dashEnd =
            start +
            direction * (currentDistance + dashWidth).clamp(0.0, distance);
        path.moveTo(dashStart.dx, dashStart.dy);
        path.lineTo(dashEnd.dx, dashEnd.dy);
        currentDistance += dashWidth + dashSpace;
      }
      canvas.drawPath(path, paint);
    }

    // Draw top edge
    drawDashedLine(Offset(radius, 0), Offset(size.width - radius, 0));
    // Draw right edge
    drawDashedLine(
      Offset(size.width, radius),
      Offset(size.width, size.height - radius),
    );
    // Draw bottom edge
    drawDashedLine(
      Offset(size.width - radius, size.height),
      Offset(radius, size.height),
    );
    // Draw left edge
    drawDashedLine(Offset(0, size.height - radius), Offset(0, radius));

    // Draw rounded corners (simplified - just draw small arcs)
    canvas.drawArc(
      Rect.fromLTWH(0, 0, radius * 2, radius * 2),
      math.pi,
      math.pi / 2,
      false,
      paint,
    );
    canvas.drawArc(
      Rect.fromLTWH(size.width - radius * 2, 0, radius * 2, radius * 2),
      -math.pi / 2,
      math.pi / 2,
      false,
      paint,
    );
    canvas.drawArc(
      Rect.fromLTWH(
        size.width - radius * 2,
        size.height - radius * 2,
        radius * 2,
        radius * 2,
      ),
      0,
      math.pi / 2,
      false,
      paint,
    );
    canvas.drawArc(
      Rect.fromLTWH(0, size.height - radius * 2, radius * 2, radius * 2),
      math.pi / 2,
      math.pi / 2,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await IosWidgetService.initialize();
  runApp(const MyApp());
}

class ColorWheel extends StatefulWidget {
  final double hue;
  final double saturation;
  final double value;
  final Function(double hue, double saturation, double value) onColorChanged;

  const ColorWheel({
    super.key,
    required this.hue,
    required this.saturation,
    required this.value,
    required this.onColorChanged,
  });

  @override
  State<ColorWheel> createState() => _ColorWheelState();
}

class _ColorWheelState extends State<ColorWheel> {
  late double _hue;
  late double _saturation;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _hue = widget.hue;
    _saturation = widget.saturation;
  }

  @override
  void didUpdateWidget(ColorWheel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.hue != widget.hue ||
        oldWidget.saturation != widget.saturation) {
      _hue = widget.hue;
      _saturation = widget.saturation;
    }
  }

  void _handlePanUpdate(DragUpdateDetails details) {
    final RenderBox box = context.findRenderObject() as RenderBox;
    final Offset localPosition = box.globalToLocal(details.globalPosition);
    final Size size = box.size;
    final Offset center = Offset(size.width / 2, size.height / 2);
    final Offset offset = localPosition - center;
    final double distance = offset.distance;
    final double radius = size.width / 2;

    if (distance <= radius) {
      setState(() {
        _saturation = (distance / radius).clamp(0.0, 1.0);
        _hue =
            (math.atan2(offset.dy, offset.dx) + math.pi) / (2 * math.pi) * 360;
        widget.onColorChanged(_hue, _saturation, widget.value);
      });
    }
  }

  void _handlePanStart(DragStartDetails details) {
    setState(() {
      _isDragging = true;
    });
    _handlePanUpdate(
      DragUpdateDetails(
        globalPosition: details.globalPosition,
        localPosition: details.localPosition,
      ),
    );
  }

  void _handlePanEnd(DragEndDetails details) {
    setState(() {
      _isDragging = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: _handlePanStart,
      onPanUpdate: _handlePanUpdate,
      onPanEnd: _handlePanEnd,
      onTapDown: (details) {
        final RenderBox box = context.findRenderObject() as RenderBox;
        final Offset localPosition = box.globalToLocal(details.globalPosition);
        final Size size = box.size;
        final Offset center = Offset(size.width / 2, size.height / 2);
        final Offset offset = localPosition - center;
        final double distance = offset.distance;
        final double radius = size.width / 2;

        if (distance <= radius) {
          setState(() {
            _saturation = (distance / radius).clamp(0.0, 1.0);
            _hue =
                (math.atan2(offset.dy, offset.dx) + math.pi) /
                (2 * math.pi) *
                360;
            widget.onColorChanged(_hue, _saturation, widget.value);
          });
        }
      },
      child: CustomPaint(
        painter: ColorWheelPainter(
          hue: _hue,
          saturation: _saturation,
          value: widget.value,
          isDragging: _isDragging,
        ),
        child: Container(),
      ),
    );
  }
}

class ColorWheelPainter extends CustomPainter {
  final double hue;
  final double saturation;
  final double value;
  final bool isDragging;

  ColorWheelPainter({
    required this.hue,
    required this.saturation,
    required this.value,
    required this.isDragging,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double radius = size.width / 2;
    final Offset center = Offset(size.width / 2, size.height / 2);

    // Draw color wheel using sectors - optimized version
    for (double angle = 0; angle < 360; angle += 3) {
      final double startRadian = angle * math.pi / 180;
      final double endRadian = (angle + 3) * math.pi / 180;
      final double h = angle;

      // Draw radial gradient for saturation - fewer iterations for performance
      for (double s = 0; s <= 1.0; s += 0.08) {
        final double startDistance = s * radius;
        final double endDistance = ((s + 0.08).clamp(0.0, 1.0)) * radius;

        if (startDistance >= endDistance) continue;

        final Path path = Path()
          ..moveTo(
            center.dx + startDistance * math.cos(startRadian),
            center.dy + startDistance * math.sin(startRadian),
          )
          ..lineTo(
            center.dx + endDistance * math.cos(startRadian),
            center.dy + endDistance * math.sin(startRadian),
          )
          ..lineTo(
            center.dx + endDistance * math.cos(endRadian),
            center.dy + endDistance * math.sin(endRadian),
          )
          ..lineTo(
            center.dx + startDistance * math.cos(endRadian),
            center.dy + startDistance * math.sin(endRadian),
          )
          ..close();

        final Color color = HSVColor.fromAHSV(1.0, h, s, value).toColor();
        final Paint paint = Paint()
          ..color = color
          ..style = PaintingStyle.fill;

        canvas.drawPath(path, paint);
      }
    }

    // Draw center white circle
    final Paint centerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 10, centerPaint);

    // Draw border around color wheel
    final Paint borderPaint = Paint()
      ..color = Colors.grey.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawCircle(center, radius, borderPaint);

    // Draw selection indicator
    final double indicatorDistance = saturation * radius;
    final double indicatorAngle = hue * math.pi / 180;
    final double indicatorX =
        center.dx + indicatorDistance * math.cos(indicatorAngle);
    final double indicatorY =
        center.dy + indicatorDistance * math.sin(indicatorAngle);

    // Outer white circle
    final Paint indicatorOuterPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;
    canvas.drawCircle(Offset(indicatorX, indicatorY), 14, indicatorOuterPaint);

    // Inner black circle
    final Paint indicatorInnerPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawCircle(Offset(indicatorX, indicatorY), 14, indicatorInnerPaint);

    // Center dot showing selected color
    final Paint dotPaint = Paint()
      ..color = HSVColor.fromAHSV(1.0, hue, saturation, value).toColor()
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(indicatorX, indicatorY), 6, dotPaint);
  }

  @override
  bool shouldRepaint(ColorWheelPainter oldDelegate) {
    return oldDelegate.hue != hue ||
        oldDelegate.saturation != saturation ||
        oldDelegate.value != value ||
        oldDelegate.isDragging != isDragging;
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Color _primaryColor = const Color(0xFF2196F3); // Default Material Blue

  @override
  void initState() {
    super.initState();
    _loadThemeColor();
  }

  Future<void> _loadThemeColor() async {
    final prefs = await SharedPreferences.getInstance();
    final colorValue = prefs.getInt('themeColor');
    if (colorValue != null) {
      setState(() {
        _primaryColor = Color(colorValue);
      });
    }
  }

  void _updateThemeColor(Color color) {
    setState(() {
      _primaryColor = color;
    });
    SharedPreferences.getInstance().then((prefs) {
      prefs.setInt('themeColor', color.value);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Light theme
    final lightColorScheme = ColorScheme.fromSeed(
      seedColor: _primaryColor,
      primary: _primaryColor,
      brightness: Brightness.light,
    );

    // Dark theme with adjusted colors
    final darkColorScheme = ColorScheme.fromSeed(
      seedColor: _primaryColor,
      primary: _primaryColor,
      brightness: Brightness.dark,
    );

    return MaterialApp(
      title: appName,
      theme: ThemeData(colorScheme: lightColorScheme, useMaterial3: true),
      darkTheme: ThemeData(colorScheme: darkColorScheme, useMaterial3: true),
      themeMode: ThemeMode.system,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', ''), // English
        Locale('es', ''), // Spanish
        Locale('fr', ''), // French
        Locale('de', ''), // German
        Locale('it', ''), // Italian
        Locale('pt', ''), // Portuguese
        Locale('nl', ''), // Dutch
        Locale('ru', ''), // Russian
        Locale('pl', ''), // Polish
        Locale('zh', 'CN'), // Chinese Simplified
        Locale('zh', 'TW'), // Chinese Traditional (Taiwan)
        Locale('zh', 'HK'), // Chinese Traditional (Hong Kong)
        Locale('ja', ''), // Japanese
        Locale('ko', ''), // Korean
        Locale('hi', ''), // Hindi
        Locale('th', ''), // Thai
        Locale('vi', ''), // Vietnamese
      ],
      home: MyHomePage(onThemeColorChanged: _updateThemeColor),
    );
  }
}

class DashedBorder extends StatelessWidget {
  final Widget child;
  final Color color;
  final double strokeWidth;
  final double borderRadius;

  const DashedBorder({
    super.key,
    required this.child,
    required this.color,
    this.strokeWidth = 1.5,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: DashedBorderPainter(
        color: color,
        strokeWidth: strokeWidth,
        dashWidth: 4.0,
        dashSpace: 3.0,
        borderRadius: borderRadius,
      ),
      child: child,
    );
  }
}

class Message {
  final String id;
  final String text;
  final DateTime timestamp;
  List<String> tags;
  final String? drawingPath; // Path to saved drawing image
  final String? imagePath; // Path to picked photo

  Message({
    required this.id,
    required this.text,
    required this.timestamp,
    List<String>? tags,
    this.drawingPath,
    this.imagePath,
  }) : tags = tags ?? [];

  bool get isDrawing => drawingPath != null && drawingPath!.isNotEmpty;
  bool get isImage => imagePath != null && imagePath!.isNotEmpty;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'timestamp': timestamp.toIso8601String(),
      'tags': tags,
      'drawingPath': drawingPath,
      'imagePath': imagePath,
    };
  }

  factory Message.fromJson(Map<String, dynamic> json) {
    // Handle both old format (single tag) and new format (multiple tags)
    List<String> tags = [];
    if (json['tags'] != null) {
      if (json['tags'] is List) {
        tags = (json['tags'] as List).map((e) => e.toString()).toList();
      }
    } else if (json['tag'] != null && json['tag'] is String) {
      // Backward compatibility: convert single tag to list
      tags = [json['tag'] as String];
    }
    return Message(
      id: json['id'] as String,
      text: json['text'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      tags: tags,
      drawingPath: json['drawingPath'] as String?,
      imagePath: json['imagePath'] as String?,
    );
  }
}

class MyHomePage extends StatefulWidget {
  final Function(Color) onThemeColorChanged;

  const MyHomePage({super.key, required this.onThemeColorChanged});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _ListItem {
  final bool isHeader;
  final String? headerText;
  final Message? message;

  _ListItem.header(this.headerText) : isHeader = true, message = null;

  _ListItem.message(this.message) : isHeader = false, headerText = null;
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ScrollController _filterScrollController = ScrollController();
  final List<Message> _messages = [];
  final List<String> _tags = [
    'All',
    'Work',
    'Personal',
    'Ideas',
    'Health',
    'Finance',
    'Other',
  ];
  String _selectedTag = 'All';
  bool _isTagExpanded = false;
  List<String> _selectedTagsForMessage = [];
  Map<String, int> _tagColors = {}; // Store tag colors: tag name -> color value
  List<_ListItem>? _cachedListItems;
  String? _animatingMessageId;
  bool _isFlashingAll = false;
  bool _isScrolled = false;
  double _scrollOffset = 0.0;
  bool _showTutorial = false;
  bool _isSearchExpanded = false;
  bool _isAtBottom = true;
  final FocusNode _messageFocusNode = FocusNode();
  bool _isMessageFieldFocused = false;

  @override
  void initState() {
    super.initState();
    _loadData();
    _messageFocusNode.addListener(() {
      if (mounted) {
        setState(() => _isMessageFieldFocused = _messageFocusNode.hasFocus);
      }
    });
    // Listen to scroll position to update filter shadow and message elevation
    _scrollController.addListener(() {
      if (_scrollController.hasClients) {
        final pixels = _scrollController.position.pixels;
        final maxScroll = _scrollController.position.maxScrollExtent;
        final isScrolled = pixels > 0;
        final scrollOffset = pixels;
        // Check if we're at the bottom (within 50 pixels of the bottom)
        final isAtBottom = pixels >= maxScroll - 50 || maxScroll <= 0;

        if (isScrolled != _isScrolled ||
            (scrollOffset - _scrollOffset).abs() > 1.0 ||
            isAtBottom != _isAtBottom) {
          setState(() {
            _isScrolled = isScrolled;
            _scrollOffset = scrollOffset;
            _isAtBottom = isAtBottom;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _messageFocusNode.dispose();
    super.dispose();
  }

  // Helper method to scroll to bottom with retry mechanism
  void _scrollToBottom({int retryCount = 0}) {
    if (!_scrollController.hasClients) return;
    
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    
    // If we're already at the bottom (within 10 pixels), we're done
    if ((maxScroll - currentScroll).abs() < 10) {
      if (mounted) {
        setState(() {
          _isAtBottom = true;
        });
      }
      return;
    }
    
    // Try to scroll to bottom
    if (maxScroll > 0) {
      _scrollController.jumpTo(maxScroll);
      
      // Check again after a short delay to see if we need to retry
      if (retryCount < 5) {
        Future.delayed(const Duration(milliseconds: 50), () {
          if (_scrollController.hasClients && mounted) {
            final newMaxScroll = _scrollController.position.maxScrollExtent;
            final newCurrentScroll = _scrollController.position.pixels;
            
            // If maxScrollExtent increased, we need to scroll more
            if (newMaxScroll > maxScroll || (newMaxScroll - newCurrentScroll).abs() > 10) {
              _scrollToBottom(retryCount: retryCount + 1);
            } else {
              if (mounted) {
                setState(() {
                  _isAtBottom = true;
                });
              }
            }
          }
        });
      } else {
        // After max retries, ensure we're at bottom
        if (_scrollController.hasClients) {
          _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
          if (mounted) {
            setState(() {
              _isAtBottom = true;
            });
          }
        }
      }
    } else {
      _scrollController.jumpTo(0);
      if (mounted) {
        setState(() {
          _isAtBottom = true;
        });
      }
    }
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();

    // Load messages
    final messagesJson = prefs.getString('messages');
    if (messagesJson != null) {
      final List<dynamic> messagesList = json.decode(messagesJson);
      setState(() {
        _messages.clear();
        _messages.addAll(
          messagesList.map(
            (json) => Message.fromJson(json as Map<String, dynamic>),
          ),
        );
        _updateCachedListItems();
      });
    }

    // Load tags
    final tagsJson = prefs.getString('tags');
    if (tagsJson != null) {
      final List<dynamic> tagsList = json.decode(tagsJson);
      setState(() {
        _tags.clear();
        _tags.addAll(tagsList.map((tag) => tag as String));
        // Ensure "All" is always first
        if (!_tags.contains('All')) {
          _tags.insert(0, 'All');
        } else if (_tags.first != 'All') {
          _tags.remove('All');
          _tags.insert(0, 'All');
        }
      });
    }

    // Load last selected tags for message
    final selectedTagsJson = prefs.getString('selectedTagsForMessage');
    if (selectedTagsJson != null) {
      final List<dynamic> selectedTagsList = json.decode(selectedTagsJson);
      setState(() {
        _selectedTagsForMessage.clear();
        _selectedTagsForMessage.addAll(
          selectedTagsList.map((tag) => tag as String),
        );
        // Remove any tags that no longer exist
        _selectedTagsForMessage.removeWhere((tag) => !_tags.contains(tag));
      });
    }

    // Load tag colors
    final tagColorsJson = prefs.getString('tagColors');
    if (tagColorsJson != null) {
      final Map<String, dynamic> colorsMap = json.decode(tagColorsJson);
      setState(() {
        _tagColors.clear();
        colorsMap.forEach((key, value) {
          if (_tags.contains(key)) {
            _tagColors[key] = value as int;
          }
        });
      });
    }

    // Check if this is the first run
    final isFirstRun = prefs.getBool('isFirstRun');
    if (isFirstRun == null || isFirstRun == true) {
      // Mark as not first run
      await prefs.setBool('isFirstRun', false);
      // Show tutorial after a short delay
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _showTutorial = true;
          });
        }
      });
    }

    // Scroll to bottom (latest messages) after data is loaded
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
        // Update button state after scrolling
        setState(() {
          _isAtBottom = true;
        });
      }
    });

    await _syncIosWidget();
  }

  Future<void> _syncIosWidget() async {
    await IosWidgetService.syncMessages(
      getText: (m) => (m as Message).text,
      getTimestamp: (m) => (m as Message).timestamp,
      getTags: (m) => (m as Message).tags,
      isDrawing: (m) => (m as Message).isDrawing,
      isImage: (m) => (m as Message).isImage,
      messages: _messages,
    );
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();

    // Save messages
    final messagesJson = json.encode(_messages.map((m) => m.toJson()).toList());
    await prefs.setString('messages', messagesJson);

    // Save tags
    final tagsJson = json.encode(_tags);
    await prefs.setString('tags', tagsJson);

    // Save selected tags for message
    final selectedTagsJson = json.encode(_selectedTagsForMessage);
    await prefs.setString('selectedTagsForMessage', selectedTagsJson);

    // Save tag colors
    final tagColorsJson = json.encode(_tagColors);
    await prefs.setString('tagColors', tagColorsJson);

    await _syncIosWidget();
  }

  void _showAddAttachmentOptions() {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.brush),
              title: Text(AppLocalizations.of(context)?.drawing ?? 'Drawing'),
              onTap: () {
                Navigator.pop(context);
                _openDrawingScreen();
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(AppLocalizations.of(context)?.photos ?? 'Photos'),
              onTap: () {
                Navigator.pop(context);
                _pickPhotoFromGallery();
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickPhotoFromGallery() async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 90,
      );
      if (picked == null || !mounted) return;
      final directory = await getApplicationDocumentsDirectory();
      final name = 'photo_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final destPath = '${directory.path}/$name';
      await File(picked.path).copy(destPath);
      if (!mounted) return;
      final newMessageId = DateTime.now().millisecondsSinceEpoch.toString();
      setState(() {
        _messages.add(
          Message(
            id: newMessageId,
            text: '',
            timestamp: DateTime.now(),
            tags: List.from(_selectedTagsForMessage),
            imagePath: destPath,
          ),
        );
        _isTagExpanded = false;
        _selectedTag = 'All';
        _animatingMessageId = newMessageId;
        _isFlashingAll = true;
        _updateCachedListItems();
      });
      _saveData();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(milliseconds: 150), () {
          _scrollToBottom();
        });
      });
    } on PlatformException catch (e) {
      if (mounted) {
        final msg = e.code == 'photo_access_denied' || e.code == 'PERMISSION_DENIED'
            ? (AppLocalizations.of(context)?.photoAccessDenied ?? 'Photo access denied. Please allow access in Settings.')
            : '${AppLocalizations.of(context)?.photoPickerFailed ?? 'Could not open photo picker'}: ${e.message ?? e.code}';
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${AppLocalizations.of(context)?.photoPickerFailed ?? 'Could not open photo picker'}: $e',
            ),
          ),
        );
      }
    }
  }

  void _openDrawingScreen() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => DrawingScreen(
          onDrawingSaved: (drawingPath) {
            final newMessageId = DateTime.now().millisecondsSinceEpoch
                .toString();
            setState(() {
              _messages.add(
                Message(
                  id: newMessageId,
                  text: '', // Empty text for drawing-only messages
                  timestamp: DateTime.now(),
                  tags: List.from(_selectedTagsForMessage),
                  drawingPath: drawingPath,
                ),
              );
              _isTagExpanded = false;
              _selectedTag = 'All'; // Reset filter to "All" after sending
              _animatingMessageId = newMessageId;
              _isFlashingAll = true;
              _updateCachedListItems();
            });
            _saveData();

            // Scroll to bottom after the drawing is added
            WidgetsBinding.instance.addPostFrameCallback((_) {
              // Add a delay to ensure the list is fully updated before scrolling
              Future.delayed(const Duration(milliseconds: 150), () {
                _scrollToBottom();
                if (_filterScrollController.hasClients) {
                  _filterScrollController.animateTo(
                    0,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                }
              });
            });

            // Clear flash after animation
            Future.delayed(const Duration(milliseconds: 600), () {
              if (mounted) {
                setState(() {
                  _isFlashingAll = false;
                });
              }
            });

            // Clear animation after it completes
            Future.delayed(const Duration(milliseconds: 500), () {
              if (mounted) {
                setState(() {
                  _animatingMessageId = null;
                });
              }
            });
          },
        ),
      ),
    );
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    // Hide keyboard
    FocusScope.of(context).unfocus();

    final newMessageId = DateTime.now().millisecondsSinceEpoch.toString();

    setState(() {
      _messages.add(
        Message(
          id: newMessageId,
          text: _messageController.text.trim(),
          timestamp: DateTime.now(),
          tags: List.from(_selectedTagsForMessage),
        ),
      );
      _messageController.clear();
      // Don't clear selected tags - keep them for next message
      _isTagExpanded = false;
      _selectedTag = 'All'; // Reset filter to "All" after sending
      _animatingMessageId = newMessageId; // Set message to animate
      _isFlashingAll = true; // Trigger flash animation
      _updateCachedListItems();
    });

    // Save data
    _saveData();

    // Scroll to bottom after the message is added and scroll filter to "All"
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Add a delay to ensure the list is fully updated before scrolling
      Future.delayed(const Duration(milliseconds: 150), () {
        _scrollToBottom();
        // Scroll filter tags to show "All" tag (position 0)
        if (_filterScrollController.hasClients) {
          _filterScrollController.animateTo(
            0,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      });
    });

    // Clear flash after animation
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) {
        setState(() {
          _isFlashingAll = false;
        });
      }
    });

    // Clear animation after it completes
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _animatingMessageId = null;
        });
      }
    });
  }

  void _updateMessageTags(String messageId, List<String> tags) {
    setState(() {
      final message = _messages.firstWhere((m) => m.id == messageId);
      final index = _messages.indexOf(message);
      _messages[index] = Message(
        id: message.id,
        text: message.text,
        timestamp: message.timestamp,
        tags: tags,
      );
      _updateCachedListItems();
    });
    _saveData();
  }

  Future<void> _deleteMessage(String messageId) async {
    // Find the message to delete its drawing file if it exists
    final messageToDelete = _messages.firstWhere(
      (m) => m.id == messageId,
      orElse: () => Message(id: '', text: '', timestamp: DateTime.now()),
    );

    // Delete drawing file if it exists
    if (messageToDelete.drawingPath != null &&
        messageToDelete.drawingPath!.isNotEmpty) {
      try {
        final file = File(messageToDelete.drawingPath!);
        if (await file.exists()) {
          await file.delete();
        }
      } catch (e) {
        // Ignore errors when deleting drawing file
      }
    }
    // Delete image file if it exists
    if (messageToDelete.imagePath != null &&
        messageToDelete.imagePath!.isNotEmpty) {
      try {
        final file = File(messageToDelete.imagePath!);
        if (await file.exists()) {
          await file.delete();
        }
      } catch (e) {
        // Ignore errors when deleting image file
      }
    }

    setState(() {
      _messages.removeWhere((m) => m.id == messageId);
      _updateCachedListItems();
    });
    _saveData();
  }

  void _deleteTag(String tag) {
    if (tag == 'All') return; // Cannot delete "All" tag

    setState(() {
      // Remove tag from tags list
      _tags.remove(tag);

      // Remove tag from all messages
      for (int i = 0; i < _messages.length; i++) {
        if (_messages[i].tags.contains(tag)) {
          final updatedTags = List<String>.from(_messages[i].tags);
          updatedTags.remove(tag);
          _messages[i] = Message(
            id: _messages[i].id,
            text: _messages[i].text,
            timestamp: _messages[i].timestamp,
            tags: updatedTags,
          );
        }
      }

      // If the deleted tag was selected, reset to "All"
      if (_selectedTag == tag) {
        _selectedTag = 'All';
      }

      // Remove from selected tags for new message if present
      _selectedTagsForMessage.remove(tag);

      _updateCachedListItems();
    });
    _saveData();
  }

  void _copyMessage(String messageText) {
    Clipboard.setData(ClipboardData(text: messageText));
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.messageCopiedToClipboard),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  String? _extractUrl(String text) {
    // Regex pattern to match URLs that start with https:// or http://
    final urlPattern = RegExp(
      r'(?:https?:\/\/)[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b(?:[-a-zA-Z0-9()@:%_\+.~#?&\/=]*)',
      caseSensitive: false,
    );
    final match = urlPattern.firstMatch(text);
    if (match != null) {
      return match.group(0)!;
    }
    return null;
  }

  /// Inserts or wraps with [left] and [right] in the message field (e.g. ** for bold, * for italic).
  void _insertFormatting(String left, String right) {
    final sel = _messageController.selection;
    final text = _messageController.text;
    if (sel.start < 0 || sel.end < 0) return;
    String newText;
    int newCursor;
    if (sel.start == sel.end) {
      newText = '${text.substring(0, sel.start)}$left$right${text.substring(sel.end)}';
      newCursor = sel.start + left.length;
    } else {
      final selected = text.substring(sel.start, sel.end);
      newText = '${text.substring(0, sel.start)}$left$selected$right${text.substring(sel.end)}';
      newCursor = sel.end + left.length + right.length;
    }
    _messageController.text = newText;
    _messageController.selection = TextSelection.collapsed(offset: newCursor);
  }

  /// Builds rich text for message display: **bold**, *italic*; URL styling is preserved.
  InlineSpan _buildMessageRichText(String text, BuildContext context) {
    final isUrl = _extractUrl(text) != null;
    final theme = Theme.of(context);
    final baseStyle = theme.textTheme.bodyMedium?.copyWith(
      color: isUrl ? theme.colorScheme.primary : null,
      decoration: isUrl ? TextDecoration.underline : null,
    );
    if (baseStyle == null) {
      return TextSpan(text: text, style: TextStyle(color: theme.colorScheme.onSurface));
    }
    final parts = text.split('**');
    final spans = <InlineSpan>[];
    for (var i = 0; i < parts.length; i++) {
      final isBold = i.isOdd;
      final subparts = parts[i].split('*');
      for (var j = 0; j < subparts.length; j++) {
        final isItalic = !isBold && j.isOdd;
        TextStyle? style;
        if (isBold && isItalic) {
          style = baseStyle.copyWith(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic);
        } else if (isBold) {
          style = baseStyle.copyWith(fontWeight: FontWeight.bold);
        } else if (isItalic) {
          style = baseStyle.copyWith(fontStyle: FontStyle.italic);
        }
        spans.add(TextSpan(text: subparts[j], style: style));
      }
    }
    if (spans.length == 1 && spans[0].style == null) {
      return TextSpan(text: text, style: baseStyle);
    }
    return TextSpan(style: baseStyle, children: spans);
  }

  Future<void> _openUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          final l10n = AppLocalizations.of(context)!;
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.couldNotOpenUrl(url))));
        }
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.errorOpeningLink(e.toString()))),
        );
      }
    }
  }

  void _showManageTagsDialog(Message message) {
    final selectedTags = List<String>.from(message.tags);
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(
            AppLocalizations.of(context)?.manageTags ?? 'Manage Tags',
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _tags.where((tag) => tag != 'All').map((tag) {
                final isSelected = selectedTags.contains(tag);
                return GestureDetector(
                  onTap: () {
                    setDialogState(() {
                      if (isSelected) {
                        selectedTags.remove(tag);
                      } else {
                        if (!selectedTags.contains(tag)) {
                          selectedTags.add(tag);
                        }
                      }
                    });
                  },
                  child: Builder(
                    builder: (context) {
                      // Get custom tag color if available
                      final tagColorValue = _tagColors[tag];
                      final tagColor = tagColorValue != null
                          ? Color(tagColorValue)
                          : null;
                      // Determine colors
                      final backgroundColor = tagColor != null
                          ? (isSelected
                                ? tagColor.withValues(alpha: 0.3)
                                : tagColor.withValues(alpha: 0.15))
                          : (isSelected
                          ? Theme.of(context).colorScheme.primaryContainer
                          : Theme.of(context)
                                .colorScheme
                                .surfaceContainerHighest
                                      .withValues(alpha: 0.5));
                      final borderColor = tagColor != null
                          ? (isSelected
                                ? tagColor.withValues(alpha: 0.6)
                                : tagColor.withValues(alpha: 0.3))
                          : (isSelected
                            ? Theme.of(
                                context,
                                  ).colorScheme.primary.withValues(alpha: 0.3)
                            : Theme.of(
                                context,
                                  ).colorScheme.outline.withValues(alpha: 0.2));
                      final textIconColor = tagColor != null && isSelected
                          ? tagColor
                          : (isSelected
                                ? Theme.of(
                                    context,
                                  ).colorScheme.onPrimaryContainer
                                : Theme.of(context).colorScheme.onSurface
                                      .withValues(alpha: 0.7));
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: borderColor, width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                            Icon(Icons.label, size: 14, color: textIconColor),
                        const SizedBox(width: 4),
                        Text(
                          tag,
                          style: TextStyle(
                            fontSize: 12,
                                color: textIconColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                      );
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(AppLocalizations.of(context)?.cancel ?? 'Cancel'),
            ),
            TextButton(
              onPressed: () {
                _updateMessageTags(message.id, selectedTags);
                Navigator.of(context).pop();
              },
              child: Text(AppLocalizations.of(context)?.save ?? 'Save'),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditMessageDialog(Message message) {
    // If it's a drawing message, open the drawing screen for editing
    if (message.isDrawing && message.drawingPath != null) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => DrawingScreen(
            existingDrawingPath: message.drawingPath,
            messageId: message.id,
            onDrawingSaved: (drawingPath) {
              final index = _messages.indexWhere((m) => m.id == message.id);
              if (index != -1) {
                // Update message outside setState first
                _messages[index] = Message(
                  id: message.id,
                  text: message.text,
                  timestamp:
                      DateTime.now(), // Update timestamp to force image reload
                  tags: List.from(message.tags),
                  drawingPath: drawingPath,
                  imagePath: message.imagePath,
                );

                // Now trigger rebuild
                setState(() {
                  // Clear cache to force ListView rebuild
                  _cachedListItems = null;
                  // Rebuild cache immediately
                  _updateCachedListItems();
                });

                _saveData();

                // Scroll to bottom after update
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  // Add a delay to ensure the list is fully updated before scrolling
                  Future.delayed(const Duration(milliseconds: 150), () {
                    _scrollToBottom();
                  });
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      AppLocalizations.of(context)?.messageUpdated ??
                          'Message updated',
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
          ),
        ),
      );
      return;
    }

    // Otherwise, show text edit dialog
    final TextEditingController editController = TextEditingController(
      text: message.text,
    );
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          AppLocalizations.of(context)?.editMessage ?? 'Edit Message',
        ),
        content: TextField(
          controller: editController,
          decoration: InputDecoration(
            hintText:
                AppLocalizations.of(context)?.editYourMessage ??
                'Edit your message...',
            border: OutlineInputBorder(),
          ),
          maxLines: null,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(AppLocalizations.of(context)?.cancel ?? 'Cancel'),
          ),
          TextButton(
            onPressed: () {
              final l10n = AppLocalizations.of(context)!;
              final editedText = editController.text.trim();
              if (editedText.isNotEmpty && editedText != message.text) {
                setState(() {
                  final index = _messages.indexWhere((m) => m.id == message.id);
                  if (index != -1) {
                    _messages[index] = Message(
                      id: message.id,
                      text: editedText,
                      timestamp: message.timestamp,
                      tags: List.from(message.tags),
                      drawingPath: message.drawingPath,
                      imagePath: message.imagePath,
                    );
                    _updateCachedListItems();
                  }
                });
                _saveData();
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.messageUpdated),
                    duration: const Duration(seconds: 2),
                  ),
                );
              } else if (editedText.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.messageCannotBeEmpty),
                    duration: const Duration(seconds: 2),
                  ),
                );
              } else {
                Navigator.of(context).pop();
              }
            },
            child: Text(AppLocalizations.of(context)?.save ?? 'Save'),
          ),
        ],
      ),
    );
  }

  void _showCreateTagDialog() {
    final TextEditingController tagController = TextEditingController();
    int? selectedColorValue;
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(
            AppLocalizations.of(context)?.createNewTag ?? 'Create New Tag',
          ),
          content: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: TextField(
          controller: tagController,
                  decoration: InputDecoration(
                    hintText:
                        AppLocalizations.of(context)?.enterTagName ??
                        'Enter tag name (max 15 characters)',
                    border: const OutlineInputBorder(),
          ),
          maxLength: 15,
          autofocus: true,
                ),
              ),
              const SizedBox(width: 8),
              Material(
                color: selectedColorValue != null
                    ? Color(selectedColorValue!).withValues(alpha: 0.1)
                    : Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
                child: InkWell(
                  onTap: () =>
                      _showTagColorPickerDialogForTag(null, (colorValue) {
                        setDialogState(() {
                          selectedColorValue = colorValue;
                        });
                      }),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: selectedColorValue != null
                            ? Color(selectedColorValue!)
                            : Theme.of(
                                context,
                              ).colorScheme.outline.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.palette_outlined,
                      size: 20,
                      color: selectedColorValue != null
                          ? Color(selectedColorValue!)
                          : Theme.of(
                              context,
                            ).colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                ),
              ),
            ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
              child: Text(AppLocalizations.of(context)?.cancel ?? 'Cancel'),
          ),
          TextButton(
            onPressed: () {
                final l10n = AppLocalizations.of(context)!;
              final newTag = tagController.text.trim();
              if (newTag.isNotEmpty && newTag.length <= 15) {
                // Check if we've reached the maximum number of tags (excluding "All")
                final tagsCount = _tags.where((tag) => tag != 'All').length;
                if (tagsCount >= 10) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.maximumTagsAllowed),
                        duration: const Duration(seconds: 2),
                    ),
                  );
                  Navigator.of(context).pop();
                  return;
                }

                setState(() {
                  if (!_tags.contains(newTag)) {
                    _tags.add(newTag);
                    if (!_selectedTagsForMessage.contains(newTag)) {
                      _selectedTagsForMessage.add(newTag);
                    }
                      // Set tag color if one was selected
                      if (selectedColorValue != null) {
                        _tagColors[newTag] = selectedColorValue!;
                      }
                  }
                });
                _saveData();
                Navigator.of(context).pop();
              }
            },
              child: Text(AppLocalizations.of(context)?.create ?? 'Create'),
          ),
        ],
        ),
      ),
    );
  }

  void _showTagColorPickerDialogForTag(
    String? tag,
    Function(int?) onColorSelected,
  ) {
    final colorOptions = [
      const Color(0xFF2196F3), // Blue
      const Color(0xFF4CAF50), // Green
      const Color(0xFF9C27B0), // Purple
      const Color(0xFFF44336), // Red
      const Color(0xFFFF9800), // Orange
      const Color(0xFF00BCD4), // Cyan
      const Color(0xFFFFD6CF), // Pink
      const Color(0xFF795548), // Brown
      const Color(0xFF607D8B), // Blue Grey
      const Color(0xFF009688), // Teal
      const Color(0xFFFFC107), // Amber
      const Color(0xFF3F51B5), // Indigo
      const Color(0xFFE91E63), // Pink
      const Color(0xFF9E9E9E), // Grey
      const Color(0xFF000000), // Black
      Colors.transparent, // Reset to default
    ];

    final textColor = Theme.of(context).colorScheme.onSurface;
    final currentColorValue = tag != null ? _tagColors[tag] : null;
    final currentColor = currentColorValue != null
        ? Color(currentColorValue)
        : null;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Row(
                children: [
                  Icon(Icons.palette, color: textColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      tag != null
                          ? '${AppLocalizations.of(context)?.changeTagColor ?? 'Change Tag Color'}: $tag'
                          : (AppLocalizations.of(context)?.changeTagColor ??
                                'Change Tag Color'),
                      style: TextStyle(color: textColor),
                    ),
                  ),
                ],
              ),
              content: SizedBox(
                width: double.maxFinite,
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: colorOptions.map((color) {
                    final isSelected =
                        currentColor != null &&
                        color != Colors.transparent &&
                        color.value == currentColorValue;
                    final isReset =
                        color == Colors.transparent && currentColor != null;
                    return GestureDetector(
                      onTap: () {
                        if (color == Colors.transparent) {
                          onColorSelected(null);
                        } else {
                          onColorSelected(color.value);
                        }
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: color == Colors.transparent
                              ? Theme.of(
                                  context,
                                ).colorScheme.surfaceContainerHighest
                              : color,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected || isReset
                                ? Theme.of(context).colorScheme.onSurface
                                : Colors.transparent,
                            width: isSelected || isReset ? 3 : 0,
                          ),
                          boxShadow: isSelected || isReset
                              ? [
                                  BoxShadow(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: 0.3),
                                    blurRadius: 4,
                                    spreadRadius: 1,
                                  ),
                                ]
                              : null,
                        ),
                        child: color == Colors.transparent
                            ? Icon(
                                Icons.refresh,
                                size: 20,
                                color: Theme.of(context).colorScheme.onSurface,
                              )
                            : null,
                      ),
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(foregroundColor: textColor),
                  child: Text(AppLocalizations.of(context)?.cancel ?? 'Cancel'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showTagColorPickerDialog() {
    // Only show dialog if a specific tag is selected (not "All")
    if (_selectedTag == 'All') return;
    _showTagColorPickerDialogForTag(_selectedTag, (colorValue) {
      setState(() {
        if (colorValue == null) {
          _tagColors.remove(_selectedTag);
        } else {
          _tagColors[_selectedTag] = colorValue;
        }
        _saveData();
      });
    });
  }

  void _scrollToTag(int tagIndex) {
    // Scroll to the selected tag in the filter section
    if (!_filterScrollController.hasClients) return;

    // Estimate tag width (padding + icon + text + spacing)
    // Average tag width is approximately 80-100 pixels
    const double estimatedTagWidth = 90.0;
    const double tagPadding = 4.0 * 2; // horizontal padding on both sides

    // Calculate scroll position
    final double scrollPosition =
        (tagIndex * (estimatedTagWidth + tagPadding)) -
        (MediaQuery.of(context).size.width / 2) +
        (estimatedTagWidth / 2);

    // Ensure scroll position is within bounds
    final double maxScroll = _filterScrollController.position.maxScrollExtent;
    final double clampedPosition = scrollPosition.clamp(0.0, maxScroll);

    _filterScrollController.animateTo(
      clampedPosition,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _showEditTagDialog(String oldTag) {
    if (oldTag == 'All') return; // Cannot edit "All" tag

    final TextEditingController tagController = TextEditingController(
      text: oldTag,
    );
    int? currentColorValue = _tagColors[oldTag];
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(AppLocalizations.of(context)?.editTag ?? 'Edit Tag'),
        contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextField(
              controller: tagController,
                      decoration: InputDecoration(
                        hintText:
                            AppLocalizations.of(context)?.enterTagName ??
                            'Enter tag name (max 15 characters)',
                        border: const OutlineInputBorder(),
                isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
              maxLength: 15,
              autofocus: true,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Material(
                    color: currentColorValue != null
                        ? Color(currentColorValue!).withValues(alpha: 0.1)
                        : Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                    child: InkWell(
                      onTap: () =>
                          _showTagColorPickerDialogForTag(oldTag, (colorValue) {
                            setDialogState(() {
                              currentColorValue = colorValue;
                            });
                            setState(() {
                              if (colorValue == null) {
                                _tagColors.remove(oldTag);
                              } else {
                                _tagColors[oldTag] = colorValue;
                              }
                              _saveData();
                            });
                          }),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: currentColorValue != null
                                ? Color(currentColorValue!)
                                : Theme.of(
                                    context,
                                  ).colorScheme.outline.withValues(alpha: 0.3),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.palette_outlined,
                          size: 20,
                          color: currentColorValue != null
                              ? Color(currentColorValue!)
                              : Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                      ),
                    ),
                  ),
                ],
            ),
            const SizedBox(height: 8),
            // Delete button aligned to right
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                        title: Text(
                          AppLocalizations.of(context)?.deleteTag ??
                              'Delete Tag',
                        ),
                      content: Text(
                          AppLocalizations.of(
                                context,
                              )?.deleteTagConfirmation(oldTag) ??
                        'Are you sure you want to delete "$oldTag"? This will remove the tag from all messages.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                            child: Text(
                              AppLocalizations.of(context)?.cancel ?? 'Cancel',
                            ),
                        ),
                        TextButton(
                          onPressed: () {
                              final l10n = AppLocalizations.of(context)!;
                            _deleteTag(oldTag);
                            Navigator.of(context).pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text(l10n.tagDeleted(oldTag)),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.red,
                          ),
                            child: Text(
                              AppLocalizations.of(context)?.delete ?? 'Delete',
                            ),
                        ),
                      ],
                    ),
                  );
                },
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                  child: Text(AppLocalizations.of(context)?.delete ?? 'Delete'),
              ),
            ),
          ],
        ),
        actionsPadding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
              child: Text(AppLocalizations.of(context)?.cancel ?? 'Cancel'),
          ),
          TextButton(
            onPressed: () {
              final newTag = tagController.text.trim();
              if (newTag.isNotEmpty &&
                  newTag.length <= 15 &&
                  newTag != oldTag) {
                setState(() {
                  final index = _tags.indexOf(oldTag);
                  if (index != -1) {
                    _tags[index] = newTag;
                    // Update all messages with the old tag
                    for (int i = 0; i < _messages.length; i++) {
                      if (_messages[i].tags.contains(oldTag)) {
                        final updatedTags = List<String>.from(
                          _messages[i].tags,
                        );
                        final tagIndex = updatedTags.indexOf(oldTag);
                        if (tagIndex != -1) {
                          updatedTags[tagIndex] = newTag;
                        }
                        _messages[i] = Message(
                          id: _messages[i].id,
                          text: _messages[i].text,
                          timestamp: _messages[i].timestamp,
                          tags: updatedTags,
                        );
                      }
                    }
                    // Update selected tag if it was the edited one
                    if (_selectedTag == oldTag) {
                      _selectedTag = newTag;
                    }
                    // Update selected tags for message
                    if (_selectedTagsForMessage.contains(oldTag)) {
                      _selectedTagsForMessage.remove(oldTag);
                      if (!_selectedTagsForMessage.contains(newTag)) {
                        _selectedTagsForMessage.add(newTag);
                      }
                    }
                  }
                });
                _saveData();
                Navigator.of(context).pop();
              }
            },
              child: Text(AppLocalizations.of(context)?.save ?? 'Save'),
          ),
        ],
        ),
      ),
    );
  }

  List<Message> get _filteredMessages {
    List<Message> filtered = _messages;

    // Filter by tag
    if (_selectedTag != 'All') {
      filtered = filtered.where((m) => m.tags.contains(_selectedTag)).toList();
    }

    // Filter by search query
    final searchQuery = _searchController.text.trim().toLowerCase();
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where((m) => m.text.toLowerCase().contains(searchQuery))
          .toList();
    }

    return filtered;
  }

  String _formatDate(DateTime date) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) {
      // Fallback if localization not available
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final messageDate = DateTime(date.year, date.month, date.day);

    if (messageDate == today) {
      return 'Today';
    } else if (messageDate == yesterday) {
      return 'Yesterday';
    } else {
        return DateFormat.yMMMMd().format(date);
      }
    }

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final messageDate = DateTime(date.year, date.month, date.day);

    if (messageDate == today) {
      return l10n.today;
    } else if (messageDate == yesterday) {
      return l10n.yesterday;
    } else {
      // Use locale-aware date formatting
      return DateFormat.yMMMMd(
        Localizations.localeOf(context).toString(),
      ).format(date);
    }
  }

  Map<String, List<Message>> _groupMessagesByDay(List<Message> messages) {
    final grouped = <String, List<Message>>{};
    for (final message in messages) {
      final dateKey = _formatDate(message.timestamp);
      grouped.putIfAbsent(dateKey, () => []).add(message);
    }
    // Sort messages within each day (oldest first, newest at bottom)
    for (final key in grouped.keys) {
      grouped[key]!.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    }
    return grouped;
  }

  List<_ListItem> _buildListItems() {
    final grouped = _groupMessagesByDay(_filteredMessages);
    // Sort dates: oldest first, newest at bottom (Today and Yesterday at bottom)
    final l10n = AppLocalizations.of(context);
    final todayLabel = l10n?.today ?? 'Today';
    final yesterdayLabel = l10n?.yesterday ?? 'Yesterday';

    final entries = grouped.entries.toList();
    entries.sort((a, b) {
      if (a.key == todayLabel) return 1;
      if (b.key == todayLabel) return -1;
      if (a.key == yesterdayLabel) {
        if (b.key == todayLabel) return -1;
        return 1;
      }
      if (b.key == yesterdayLabel) return -1;
      final dateA = a.value.first.timestamp;
      final dateB = b.value.first.timestamp;
      return dateA.compareTo(dateB);
    });

    final items = <_ListItem>[];
    for (final entry in entries) {
      items.add(_ListItem.header(entry.key));
      for (final message in entry.value) {
        items.add(_ListItem.message(message));
      }
    }
    return items;
  }

  void _updateCachedListItems() {
    _cachedListItems = _buildListItems();
  }

  double _calculateMessageElevation(int index) {
    if (!_scrollController.hasClients || _scrollOffset <= 0) return 1.0;

    // Get the cached list items to check if this is a header or message
    final items = _cachedListItems ?? _buildListItems();
    if (index >= items.length) return 1.0;

    // Skip headers - they don't need elevation adjustment
    if (items[index].isHeader) return 0.0;

    // Calculate the approximate position of this message in the list
    // Each message is roughly 60-80px tall, headers are ~40px
    double cumulativeHeight = 0.0;
    for (int i = 0; i < index; i++) {
      if (items[i].isHeader) {
        cumulativeHeight += 40.0; // Header height
      } else {
        cumulativeHeight += 70.0; // Message height
      }
    }

    final messageTopPosition = cumulativeHeight - _scrollOffset;

    // If message is near or above the filter row (within 120px), reduce elevation
    if (messageTopPosition < 120) {
      // Messages closer to top have lower elevation (appear to go under filter)
      final distanceFromTop = messageTopPosition.clamp(-20.0, 120.0);
      final normalizedDistance = (distanceFromTop + 20) / 140.0; // 0 to 1
      return (1.0 - normalizedDistance * 0.8).clamp(
        0.2,
        1.0,
      ); // Reduce from 1.0 to 0.2
    }

    return 1.0; // Normal elevation for messages further down
  }

  String _escapeCsvField(String field) {
    // If field contains comma, quote, or newline, wrap in quotes and escape quotes
    if (field.contains(',') ||
        field.contains('"') ||
        field.contains('\n') ||
        field.contains('\r')) {
      return '"${field.replaceAll('"', '""')}"';
    }
    return field;
  }

  // Read a media file as base64 for portable export ('' if missing/unreadable)
  Future<String> _encodeFileBase64(String? path) async {
    if (path == null || path.isEmpty) return '';
    try {
      final file = File(path);
      if (!await file.exists()) return '';
      return base64Encode(await file.readAsBytes());
    } catch (_) {
      return '';
    }
  }

  // Rehydrate base64 media into a local file on import; null on failure
  Future<String?> _decodeBase64ToFile(
    String b64,
    String prefix,
    String ext,
    String id,
  ) async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final path =
          '${dir.path}/${prefix}_${id}_${DateTime.now().microsecondsSinceEpoch}.$ext';
      await File(path).writeAsBytes(base64Decode(b64));
      return path;
    } catch (_) {
      return null;
    }
  }

  Future<void> _exportData() async {
    try {
      final timestamp = DateTime.now()
          .toIso8601String()
          .replaceAll(':', '-')
          .split('.')[0];
      final fileName = 'jotmsg_export_$timestamp.csv';

      // Build CSV content
      final csvBuffer = StringBuffer();

      // Write tags as a comment line
      csvBuffer.writeln(
        '#TAGS:${_tags.where((tag) => tag != 'All').join(',')}',
      );

      // Write header row
      csvBuffer.writeln('id,text,timestamp,tags,drawing,image');

      // Write message rows
      for (final message in _messages) {
        // Join tags with semicolon to avoid conflicts with CSV commas
        final tagsString = message.tags.join(';');
        // Embed media as base64 so drawings/photos survive across devices
        final drawingB64 = await _encodeFileBase64(message.drawingPath);
        final imageB64 = await _encodeFileBase64(message.imagePath);
        csvBuffer.writeln(
          '${_escapeCsvField(message.id)},'
          '${_escapeCsvField(message.text)},'
          '${_escapeCsvField(message.timestamp.toIso8601String())},'
          '${_escapeCsvField(tagsString)},'
          '${_escapeCsvField(drawingB64)},'
          '${_escapeCsvField(imageB64)}',
        );
      }

      final csvString = csvBuffer.toString();

      if (Platform.isAndroid || Platform.isIOS) {
        // For mobile, use share functionality
        final tempDir = await getTemporaryDirectory();
        final file = File('${tempDir.path}/$fileName');
        await file.writeAsString(csvString);
        await Share.shareXFiles([XFile(file.path)], text: '$appName Export');
      } else {
        // For desktop/web, save to downloads or documents
        String? outputPath;
        if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
          outputPath = await FilePicker.platform.saveFile(
            dialogTitle: 'Save $appName Export',
            fileName: fileName,
            type: FileType.custom,
            allowedExtensions: ['csv'],
          );
        }

        if (outputPath != null) {
          final file = File(outputPath);
          await file.writeAsString(csvString);
          if (mounted) {
            final l10n = AppLocalizations.of(context)!;
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(l10n.exportSuccess)));
          }
        }
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
            ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.exportFailed(e.toString()))),
            );
          }
        }
      }

  String _generateCsvData() {
    final csvBuffer = StringBuffer();

    // Write tags as a comment line
    csvBuffer.writeln('#TAGS:${_tags.where((tag) => tag != 'All').join(',')}');

    // Write header row
    csvBuffer.writeln('id,text,timestamp,tags');

    // Write message rows
    for (final message in _messages) {
      final tagsString = message.tags.join(';');
      csvBuffer.writeln(
        '${_escapeCsvField(message.id)},'
        '${_escapeCsvField(message.text)},'
        '${_escapeCsvField(message.timestamp.toIso8601String())},'
        '${_escapeCsvField(tagsString)}',
      );
    }

    return csvBuffer.toString();
  }

  Future<String?> _uploadToIpfs(String data) async {
    try {
      // Use a public IPFS gateway API (like Pinata, Infura, or public gateway)
      // For simplicity, we'll use a public HTTP gateway that accepts POST
      // Note: In production, you might want to use a dedicated IPFS service
      const ipfsGateway = 'https://ipfs.io/api/v0/add';

      final request = http.MultipartRequest('POST', Uri.parse(ipfsGateway));
      request.files.add(
        http.MultipartFile.fromString(
          'file',
          data,
          filename: 'jotmsg_export.csv',
        ),
      );

      final response = await request.send().timeout(
        const Duration(seconds: 30),
      );
      final responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(responseBody);
        final hash = jsonResponse['Hash'] as String?;
        if (hash != null) {
          return hash;
        }
      }

      // Fallback: Try alternative gateway
      return await _uploadToIpfsAlternative(data);
    } catch (e) {
      // Try alternative method
      return await _uploadToIpfsAlternative(data);
    }
  }

  Future<String?> _uploadToIpfsAlternative(String data) async {
    try {
      // Try alternative IPFS gateways
      // Option 1: Try Cloudflare IPFS gateway
      try {
        const cloudflareGateway = 'https://cloudflare-ipfs.com/api/v0/add';
        final request = http.MultipartRequest(
          'POST',
          Uri.parse(cloudflareGateway),
        );
        request.files.add(
          http.MultipartFile.fromString(
            'file',
            data,
            filename: 'jotmsg_export.csv',
          ),
        );

        final response = await request.send().timeout(
          const Duration(seconds: 30),
        );
        final responseBody = await response.stream.bytesToString();

        if (response.statusCode == 200) {
          final jsonResponse = json.decode(responseBody);
          final hash = jsonResponse['Hash'] as String?;
          if (hash != null) {
            return hash;
          }
        }
      } catch (e) {
        // Cloudflare gateway failed, try next
      }

      // Option 2: Try dweb.link gateway
      try {
        const dwebGateway = 'https://dweb.link/api/v0/add';
        final request = http.MultipartRequest('POST', Uri.parse(dwebGateway));
        request.files.add(
          http.MultipartFile.fromString(
            'file',
            data,
            filename: 'jotmsg_export.csv',
          ),
        );

        final response = await request.send().timeout(
          const Duration(seconds: 30),
        );
        final responseBody = await response.stream.bytesToString();

        if (response.statusCode == 200) {
          final jsonResponse = json.decode(responseBody);
          final hash = jsonResponse['Hash'] as String?;
          if (hash != null) {
            return hash;
          }
        }
      } catch (e) {
        // dweb.link gateway failed
      }

      // All gateways failed
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<void> _generateQrCode() async {
    if (_messages.isEmpty) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.noDataToShare)));
      }
      return;
    }

    // Show loading dialog
    if (!mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final csvData = _generateCsvData();

      // Always upload to IPFS - QR code will only contain the IPFS link (hash)
      final ipfsHash = await _uploadToIpfs(csvData);

      final l10n = AppLocalizations.of(context)!;
      if (ipfsHash == null) {
        // IPFS upload failed - show error
        Navigator.of(context).pop(); // Close loading
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                l10n.failedToGenerateQrCode(
                  'IPFS upload failed. Please check your internet connection and try again.',
                ),
              ),
            ),
          );
        }
        return;
      }

      // QR code contains only the IPFS link (small hash string)
      final qrData = 'ipfs://$ipfsHash';
      final displayText = l10n.ipfsHashDisplay(ipfsHash);

      Navigator.of(context).pop(); // Close loading

      if (!mounted) return;
      _showQrCodeDialog(qrData, displayText);
    } catch (e) {
      Navigator.of(context).pop(); // Close loading
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.failedToGenerateQrCode(e.toString()))),
        );
      }
    }
  }

  void _showQrCodeDialog(String qrData, String displayText) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.qr_code),
            const SizedBox(width: 8),
            Text(
              AppLocalizations.of(context)?.shareViaQrCode ??
                  'Share via QR Code',
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: QrImageView(
                  data: qrData,
                  version: QrVersions.auto,
                  size: 250,
                  backgroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                displayText,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(AppLocalizations.of(context)?.close ?? 'Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _scanQrCode() async {
    try {
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => _QRCodeScannerScreen(
            onQRCodeDetected: (qrData) {
              Navigator.of(context).pop();
              _processQrCodeData(qrData);
            },
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.failedToImportQrCodeData(e.toString()))),
        );
      }
    }
  }

  Future<void> _processQrCodeData(String qrData) async {
    try {
      String csvData = '';

      // Check if it's an IPFS link
      if (qrData.startsWith('ipfs://')) {
        final hash = qrData.substring(7);

        // Try multiple IPFS gateways
        final gateways = [
          'https://ipfs.io/ipfs/$hash',
          'https://cloudflare-ipfs.com/ipfs/$hash',
          'https://dweb.link/ipfs/$hash',
          'https://gateway.pinata.cloud/ipfs/$hash',
        ];

        bool success = false;
        for (final gatewayUrl in gateways) {
          try {
            final response = await http
                .get(Uri.parse(gatewayUrl))
                .timeout(const Duration(seconds: 10));

            if (response.statusCode == 200) {
              csvData = response.body;
              success = true;
              break;
            }
          } catch (e) {
            // Try next gateway
            continue;
          }
        }

        if (!success) {
          throw Exception(
            'Failed to fetch from IPFS network. Please check your internet connection.',
          );
        }
      } else {
        // Legacy support: Direct CSV data (for backward compatibility with old QR codes)
        csvData = qrData;
      }

      // Parse and import the CSV data
      if (csvData.isEmpty) {
        throw Exception('No data found in QR code');
      }
      await _importCsvData(csvData);
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.failedToImportQrCodeData(e.toString()))),
        );
      }
    }
  }

  Future<void> _importCsvData(String csvString) async {
        final lines = csvString
            .split('\n')
            .where((line) => line.trim().isNotEmpty)
            .toList();

        if (lines.isEmpty) {
          if (mounted) {
        final l10n = AppLocalizations.of(context)!;
            ScaffoldMessenger.of(
              context,
        ).showSnackBar(SnackBar(content: Text(l10n.csvFileEmpty)));
          }
          return;
        }

        // Show confirmation dialog
    final l10n = AppLocalizations.of(context)!;
        final confirm = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
        title: Text(l10n.importDataTitle),
        content: Text(l10n.importDataConfirmation),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.import),
              ),
            ],
          ),
        );

    if (confirm != true) return;

          final importedMessages = <Message>[];
          final importedTags = <String>['All'];
          var headerFound = false;

          for (final line in lines) {
            final trimmedLine = line.trim();
            if (trimmedLine.isEmpty) continue;

            if (trimmedLine.startsWith('#TAGS:')) {
        final tagsString = trimmedLine.substring(6);
              if (tagsString.isNotEmpty) {
                final tags = tagsString
                    .split(',')
                    .where((tag) => tag.trim().isNotEmpty)
                    .toList();
                importedTags.addAll(tags);
              }
              continue;
            }

            if (trimmedLine.toLowerCase().startsWith('id,text,timestamp,tag')) {
              headerFound = true;
              continue;
            }

            if (headerFound || !trimmedLine.startsWith('#')) {
              try {
                final fields = _parseCsvLine(trimmedLine);
                if (fields.length >= 3) {
                  final id = fields[0].trim();
                  final text = fields[1].trim();
                  final timestampStr = fields[2].trim();

                  List<String> tags = [];
                  if (fields.length > 3 && fields[3].trim().isNotEmpty) {
                    final tagsStr = fields[3].trim();
                    if (tagsStr.contains(';')) {
                      tags = tagsStr
                          .split(';')
                          .where((t) => t.trim().isNotEmpty)
                          .map((t) => t.trim())
                          .toList();
                    } else {
                      tags = [tagsStr];
                    }
                  }

                  if (id.isEmpty || timestampStr.isEmpty) continue;
                  final timestamp = DateTime.parse(timestampStr);

                  String? drawingPath;
                  String? imagePath;
                  if (fields.length > 4 && fields[4].trim().isNotEmpty) {
                    drawingPath = await _decodeBase64ToFile(
                      fields[4].trim(), 'drawing', 'png', id);
                  }
                  if (fields.length > 5 && fields[5].trim().isNotEmpty) {
                    imagePath = await _decodeBase64ToFile(
                      fields[5].trim(), 'photo', 'jpg', id);
                  }

                  // Keep media-only messages (empty caption) instead of dropping them
                  if (text.isNotEmpty ||
                      drawingPath != null ||
                      imagePath != null) {
                    importedMessages.add(
                      Message(
                        id: id,
                        text: text,
                        timestamp: timestamp,
                        tags: tags,
                        drawingPath: drawingPath,
                        imagePath: imagePath,
                      ),
                    );
                  }
                }
              } catch (e) {
                continue;
              }
            }
          }

          setState(() {
            _messages.clear();
            _messages.addAll(importedMessages);

            _tags.clear();
            final tagsToAdd = importedTags
                .where((tag) => tag != 'All')
                .take(10)
                .toList();
      _tags.add('All');
            _tags.addAll(tagsToAdd);

            _updateCachedListItems();
            _selectedTag = 'All';
            _selectedTagsForMessage.clear();
          });

          await _saveData();

          if (mounted) {
      final l10n = AppLocalizations.of(context)!;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
          content: Text(l10n.dataImportedSuccessfully(importedMessages.length)),
              ),
            );
          }
        }

  List<String> _parseCsvLine(String line) {
    final fields = <String>[];
    var currentField = StringBuffer();
    var inQuotes = false;

    for (var i = 0; i < line.length; i++) {
      final char = line[i];

      if (char == '"') {
        if (inQuotes && i + 1 < line.length && line[i + 1] == '"') {
          // Escaped quote
          currentField.write('"');
          i++; // Skip next quote
        } else {
          // Toggle quote state
          inQuotes = !inQuotes;
        }
      } else if (char == ',' && !inQuotes) {
        // Field separator
        fields.add(currentField.toString());
        currentField.clear();
      } else {
        currentField.write(char);
      }
    }

    // Add last field
    fields.add(currentField.toString());
    return fields;
  }

  Future<void> _importData() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv'],
      );

      if (result != null && result.files.single.path != null) {
        final file = File(result.files.single.path!);
        final csvString = await file.readAsString();
        await _importCsvData(csvString);
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.importFailed(e.toString()))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show tutorial dialog if needed
    if (_showTutorial) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showTutorialDialog();
      });
    }

    return Scaffold(
      floatingActionButton: _isAtBottom
          ? null
          : Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).padding.bottom + 80,
              ),
              child: FloatingActionButton(
                mini: true,
                onPressed: () {
                  if (_scrollController.hasClients) {
                    _scrollController.animateTo(
                      _scrollController.position.maxScrollExtent,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    );
                  }
                },
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: Icon(
                  Icons.keyboard_arrow_down,
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: _isSearchExpanded
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText:
                      AppLocalizations.of(context)?.searchMessagesHint ??
                      'Search messages...',
                  hintStyle: TextStyle(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                onChanged: (value) {
                  setState(() {
                    _updateCachedListItems();
                  });
                },
              )
            : const Text(appName),
        actions: [
          if (_isSearchExpanded)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                FocusScope.of(context).unfocus();
                setState(() {
                  _isSearchExpanded = false;
                  _searchController.clear();
                  _updateCachedListItems();
                });
              },
            )
          else
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                setState(() {
                  _isSearchExpanded = true;
                });
              },
            ),
          IconButton(
            icon: const Icon(Icons.palette),
            onPressed: () => _showColorPickerDialog(),
            tooltip:
                AppLocalizations.of(context)?.changeThemeColor ??
                'Change theme color',
            ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              if (value == 'export') {
                _exportData();
              } else if (value == 'import') {
                _importData();
              } else if (value == 'help') {
                _showTutorialDialog();
              }
            },
            itemBuilder: (context) {
              final l10n = AppLocalizations.of(context);
              return [
                PopupMenuItem(
                  value: 'help',
                  child: Row(
                    children: [
                      const Icon(Icons.help_outline),
                      const SizedBox(width: 8),
                      Text(l10n?.helpTutorial ?? 'Help & Tutorial'),
                    ],
                  ),
                ),
                const PopupMenuDivider(),
                PopupMenuItem(
                  value: 'export',
                  child: Row(
                    children: [
                      const Icon(Icons.upload_file),
                      const SizedBox(width: 8),
                      Text(l10n?.exportData ?? 'Export Data'),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'import',
                  child: Row(
                    children: [
                      const Icon(Icons.download),
                      const SizedBox(width: 8),
                      Text(l10n?.importData ?? 'Import Data'),
                    ],
                  ),
                ),
              ];
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              // Filter tags at the top
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              border: Border(
                bottom: BorderSide(
                  color: Theme.of(
                    context,
                  ).colorScheme.outline.withValues(alpha: 0.12),
                  width: 1,
                ),
              ),
            ),
            child: SingleChildScrollView(
              controller: _filterScrollController,
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _tags.asMap().entries.map((entry) {
                  final index = entry.key;
                  final tag = entry.value;
                  final isSelected = _selectedTag == tag;
                  final isFlashing = _isFlashingAll && tag == 'All';
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedTag = tag;
                          _updateCachedListItems();
                          // Scroll to selected tag
                          _scrollToTag(index);
                        });
                      },
                      onLongPress: () => _showEditTagDialog(tag),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                          begin: isFlashing ? 0.0 : 1.0,
                          end: 1.0,
                        ),
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeOut,
                        builder: (context, value, child) {
                          final flashOpacity = isFlashing ? (1.0 - value) : 0.0;
                          // Get custom tag color if available
                          final tagColorValue = _tagColors[tag];
                          final tagColor = tagColorValue != null
                              ? Color(tagColorValue)
                              : null;
                          // Determine background color
                          final backgroundColor = tagColor != null
                              ? (isSelected
                                    ? tagColor.withValues(alpha: 0.3)
                                    : tagColor.withValues(alpha: 0.15))
                              : Color.lerp(
                                isSelected
                                    ? Theme.of(
                                        context,
                                      ).colorScheme.primaryContainer
                                    : Theme.of(context)
                                          .colorScheme
                                          .surfaceContainerHighest
                                            .withValues(alpha: 0.5),
                                Theme.of(context).colorScheme.primary,
                                flashOpacity * 0.5, // Flash intensity
                                );
                          // Determine border color
                          final borderColor = tagColor != null
                              ? (isSelected
                                    ? tagColor.withValues(alpha: 0.6)
                                    : tagColor.withValues(alpha: 0.3))
                              : Color.lerp(
                                  isSelected
                                      ? Theme.of(context).colorScheme.primary
                                            .withValues(alpha: 0.3)
                                      : Theme.of(context).colorScheme.outline
                                            .withValues(alpha: 0.2),
                                  Theme.of(context).colorScheme.primary,
                                  flashOpacity,
                                );
                          // Determine text/icon color
                          final textIconColor = tagColor != null && isSelected
                              ? tagColor
                              : (isSelected
                                    ? Theme.of(
                                        context,
                                      ).colorScheme.onPrimaryContainer
                                    : Theme.of(context).colorScheme.onSurface
                                          .withValues(alpha: 0.7));
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: backgroundColor,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: borderColor!, width: 1),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.label,
                                  size: 14,
                                  color: textIconColor,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  tag,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: textIconColor,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          // Message list in the middle
          Expanded(
            child: _filteredMessages.isEmpty
                ? Center(
                    child: Text(
                      'No messages yet. Start typing!',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyLarge?.copyWith(color: Colors.grey[600]),
                    ),
                  )
                : (_cachedListItems ?? _buildListItems()).isEmpty
                ? const SizedBox.shrink()
                : ListView.builder(
                    key: ValueKey(
                      'messages_${_messages.length}_${_messages.map((m) => '${m.id}_${m.timestamp.millisecondsSinceEpoch}').join('_')}',
                    ),
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: (_cachedListItems ?? _buildListItems()).length,
                    cacheExtent: 500,
                    itemBuilder: (context, index) {
                      final item =
                          (_cachedListItems ?? _buildListItems())[index];

                      if (item.isHeader) {
                        return Padding(
                          padding: const EdgeInsets.only(
                            top: 16,
                            bottom: 8,
                            left: 4,
                            right: 4,
                          ),
                          child: Text(
                            item.headerText!,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.onSurface
                                      .withValues(alpha: 0.7),
                                ),
                          ),
                        );
                      }

                      final message = item.message!;
                      final isAnimating = _animatingMessageId == message.id;
                      return Dismissible(
                        key: Key(
                          '${message.id}_${message.timestamp.millisecondsSinceEpoch}_${message.drawingPath ?? ''}_${message.imagePath ?? ''}',
                        ),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.delete,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                        onDismissed: (direction) {
                          _deleteMessage(message.id);
                        },
                        child: TweenAnimationBuilder<double>(
                          tween: Tween<double>(
                            begin: isAnimating ? 0.0 : 1.0,
                            end: 1.0,
                          ),
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeIn,
                          builder: (context, value, child) {
                            return Opacity(
                              opacity: value,
                              child: Transform.scale(
                                scale:
                                    0.8 +
                                    (value * 0.2), // Scale from 0.8 to 1.0
                                child: Card(
                                  elevation: _calculateMessageElevation(index),
                                  margin: const EdgeInsets.only(bottom: 12),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ListTile(
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 8,
                                            ),
                                        title: message.isDrawing
                                            ? Container(
                                                constraints:
                                                    const BoxConstraints(
                                                      maxHeight: 300,
                                                    ),
                                                child: Image.file(
                                                  File(message.drawingPath!),
                                                  key: ValueKey(
                                                    '${message.id}_${message.drawingPath}_${message.timestamp.millisecondsSinceEpoch}',
                                                  ),
                                                  fit: BoxFit.contain,
                                                  cacheWidth: null,
                                                  cacheHeight: null,
                                                  errorBuilder:
                                                      (
                                                        context,
                                                        error,
                                                        stackTrace,
                                                      ) {
                                                        return Container(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                16,
                                                              ),
                                                          child: Text(
                                                            AppLocalizations.of(
                                                                  context,
                                                                )?.drawingNotFound ??
                                                                'Drawing not found',
                                                            style: TextStyle(
                                                              color: Theme.of(
                                                                context,
                                                              ).colorScheme.error,
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                ),
                                              )
                                            : message.isImage
                                                ? GestureDetector(
                                                    onTap: () =>
                                                        _showPhotoPreview(
                                                          context,
                                                          message.imagePath!,
                                                        ),
                                                    child: Container(
                                                      constraints:
                                                          const BoxConstraints(
                                                            maxHeight: 300,
                                                          ),
                                                      child: Image.file(
                                                        File(message.imagePath!),
                                                        key: ValueKey(
                                                          '${message.id}_${message.imagePath}_${message.timestamp.millisecondsSinceEpoch}',
                                                        ),
                                                        fit: BoxFit.contain,
                                                        errorBuilder:
                                                            (context, error, stackTrace) {
                                                              return Container(
                                                                padding: const EdgeInsets.all(16),
                                                                child: Text(
                                                                  'Image not found',
                                                                  style: TextStyle(
                                                                    color: Theme.of(context).colorScheme.error,
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                      ),
                                                    ),
                                                  )
                                                : GestureDetector(
                                          onLongPress: () {
                                            final url = _extractUrl(
                                              message.text,
                                            );
                                            if (url != null) {
                                              _openUrl(url);
                                            }
                                          },
                                          child: Text.rich(
                                            _buildMessageRichText(
                                              message.text,
                                              context,
                                            ),
                                          ),
                                        ),
                                        trailing: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: const Icon(
                                                Icons.copy,
                                                size: 16,
                                              ),
                                              onPressed: () =>
                                                  _copyMessage(message.text),
                                              tooltip:
                                                  AppLocalizations.of(
                                                    context,
                                                  )?.copyMessage ??
                                                  'Copy message',
                                              padding: EdgeInsets.zero,
                                              constraints: const BoxConstraints(
                                                minWidth: 24,
                                                minHeight: 24,
                                              ),
                                              iconSize: 16,
                                            ),
                                            PopupMenuButton<String>(
                                              icon: const Icon(
                                                Icons.more_vert,
                                                size: 16,
                                              ),
                                              onSelected: (value) {
                                                if (value == 'edit') {
                                                  _showEditMessageDialog(
                                                    message,
                                                  );
                                                } else if (value ==
                                                    'manage_tags') {
                                                  _showManageTagsDialog(
                                                    message,
                                                  );
                                                }
                                              },
                                              padding: EdgeInsets.zero,
                                              constraints: const BoxConstraints(
                                                minWidth: 24,
                                                minHeight: 24,
                                              ),
                                              iconSize: 16,
                                              itemBuilder: (context) => [
                                                if (!message.isImage) ...[
                                                  PopupMenuItem(
                                                    value: 'edit',
                                                    child: Row(
                                                      children: [
                                                        const Icon(
                                                          Icons.edit,
                                                          size: 20,
                                                        ),
                                                        const SizedBox(width: 8),
                                                        Text(
                                                          AppLocalizations.of(
                                                                context,
                                                              )?.edit ??
                                                              'Edit',
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const PopupMenuDivider(),
                                                ],
                                                PopupMenuItem(
                                                  value: 'manage_tags',
                                                  child: Row(
                                                    children: [
                                                      const Icon(
                                                        Icons.label,
                                                        size: 20,
                                                      ),
                                                      const SizedBox(width: 8),
                                                      Text(
                                                        AppLocalizations.of(
                                                              context,
                                                            )?.manageTags ??
                                                            'Manage Tags',
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      // Tags row below the message content
                                      if (message.tags.isNotEmpty)
                                        Padding(
                                          padding: const EdgeInsets.fromLTRB(
                                            16,
                                            0,
                                            16,
                                            8,
                                          ),
                                          child: Wrap(
                                            spacing: 6,
                                            runSpacing: 6,
                                            children: message.tags.map((tag) {
                                              // Get custom tag color if available
                                              final tagColorValue =
                                                  _tagColors[tag];
                                              final tagColor =
                                                  tagColorValue != null
                                                  ? Color(tagColorValue)
                                                  : null;
                                              final backgroundColor =
                                                  tagColor != null
                                                  ? tagColor.withValues(
                                                      alpha: 0.3,
                                                    )
                                                  : Theme.of(context)
                                                        .colorScheme
                                                        .primaryContainer;
                                              final borderColor =
                                                  tagColor != null
                                                  ? tagColor.withValues(
                                                      alpha: 0.6,
                                                    )
                                                  : Theme.of(context)
                                                        .colorScheme
                                                        .primary
                                                        .withValues(alpha: 0.3);
                                              final textIconColor =
                                                  tagColor != null
                                                  ? tagColor
                                                  : Theme.of(context)
                                                        .colorScheme
                                                        .onPrimaryContainer;
                                              // Make tag clickable when "All" is selected
                                              final isClickable =
                                                  _selectedTag == 'All';
                                              final tagWidget = Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 5,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: backgroundColor,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  border: Border.all(
                                                    color: borderColor,
                                                    width: 1,
                                                  ),
                                                ),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Icon(
                                                      Icons.label,
                                                      size: 12,
                                                      color: textIconColor,
                                                    ),
                                                    const SizedBox(width: 4),
                                                    Text(
                                                      tag,
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        color: textIconColor,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );

                                              if (isClickable) {
                                                return GestureDetector(
                                                  onTap: () {
                                                    setState(() {
                                                      _selectedTag = tag;
                                                      _updateCachedListItems();
                                                      // Scroll to selected tag in filter section
                                                      final tagIndex = _tags
                                                          .indexOf(tag);
                                                      if (tagIndex != -1) {
                                                        _scrollToTag(tagIndex);
                                                      }
                                                      // Scroll to top to show filtered results
                                                      if (_scrollController
                                                          .hasClients) {
                                                        _scrollController
                                                            .animateTo(
                                                              0,
                                                              duration:
                                                                  const Duration(
                                                                    milliseconds:
                                                                        300,
                                                                  ),
                                                              curve: Curves
                                                                  .easeOut,
                                                            );
                                                      }
                                                    });
                                                  },
                                                  child: tagWidget,
                                                );
                                              } else {
                                                return tagWidget;
                                              }
                                            }).toList(),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
          // Input area at the bottom
          SafeArea(
            top: false,
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Border line at top of tag/input row
                  Container(
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: Theme.of(
                            context,
                          ).colorScheme.outline.withValues(alpha: 0.12),
                          width: 1,
                        ),
                      ),
                    ),
                  ),
                  // Expandable tag selection row
                  if (_isTagExpanded)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(
                          context,
                        ).colorScheme.primaryContainer.withValues(alpha: 0.3),
                        border: Border(
                          top: BorderSide(
                            color: Theme.of(
                              context,
                            ).colorScheme.primary.withValues(alpha: 0.15),
                            width: 1,
                          ),
                          bottom: BorderSide(
                            color: Theme.of(
                              context,
                            ).colorScheme.primary.withValues(alpha: 0.15),
                            width: 1,
                          ),
                        ),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.label_outline,
                                size: 14,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                AppLocalizations.of(context)?.selectTags ??
                                'Select tags:',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      fontSize: 11,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              ..._tags
                                  .where((tag) => tag != 'All')
                                  .map(
                                    (tag) => GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          if (_selectedTagsForMessage.contains(
                                            tag,
                                          )) {
                                            _selectedTagsForMessage.remove(tag);
                                          } else {
                                            if (!_selectedTagsForMessage
                                                .contains(tag)) {
                                              _selectedTagsForMessage.add(tag);
                                            }
                                          }
                                          // Save selected tags immediately to persist selection
                                          _saveData();
                                        });
                                      },
                                      onLongPress: () =>
                                          _showEditTagDialog(tag),
                                      child: Builder(
                                        builder: (context) {
                                          final isSelected =
                                              _selectedTagsForMessage.contains(
                                                tag,
                                              );
                                          // Get custom tag color if available
                                          final tagColorValue = _tagColors[tag];
                                          final tagColor = tagColorValue != null
                                              ? Color(tagColorValue)
                                              : null;
                                          // Determine colors
                                          final backgroundColor =
                                              tagColor != null
                                              ? (isSelected
                                                    ? tagColor.withValues(
                                                        alpha: 0.3,
                                                      )
                                                    : tagColor.withValues(
                                                        alpha: 0.15,
                                                      ))
                                              : (isSelected
                                                    ? Theme.of(context)
                                                          .colorScheme
                                                          .primaryContainer
                                              : Theme.of(context)
                                                    .colorScheme
                                                    .surfaceContainerHighest
                                                          .withValues(
                                                            alpha: 0.5,
                                                          ));
                                          final borderColor = tagColor != null
                                              ? (isSelected
                                                    ? tagColor.withValues(
                                                        alpha: 0.6,
                                                      )
                                                    : tagColor.withValues(
                                                        alpha: 0.3,
                                                      ))
                                              : (isSelected
                                                ? Theme.of(context)
                                                      .colorScheme
                                                      .primary
                                                          .withValues(
                                                            alpha: 0.3,
                                                          )
                                                : Theme.of(context)
                                                      .colorScheme
                                                      .outline
                                                          .withValues(
                                                            alpha: 0.2,
                                                          ));
                                          final textIconColor =
                                              tagColor != null && isSelected
                                              ? tagColor
                                              : (isSelected
                                                    ? Theme.of(context)
                                                          .colorScheme
                                                          .onPrimaryContainer
                                                    : Theme.of(context)
                                                          .colorScheme
                                                          .onSurface
                                                          .withValues(
                                                            alpha: 0.7,
                                                          ));
                                          return Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 5,
                                            ),
                                            decoration: BoxDecoration(
                                              color: backgroundColor,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border: Border.all(
                                                color: borderColor,
                                            width: 1,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.label,
                                              size: 12,
                                                  color: textIconColor,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              tag,
                                              style: TextStyle(
                                                fontSize: 12,
                                                    color: textIconColor,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                              // Create new tag button (only show if under 10 tag limit)
                              if (_tags.where((tag) => tag != 'All').length <
                                  10)
                                GestureDetector(
                                  onTap: _showCreateTagDialog,
                                  child: DashedBorder(
                                    color: Theme.of(context).colorScheme.outline
                                        .withValues(alpha: 0.6),
                                    strokeWidth: 1.5,
                                    borderRadius: 12,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.transparent,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.label,
                                            size: 12,
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onSurface
                                                .withValues(alpha: 0.7),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            AppLocalizations.of(
                                                  context,
                                                )?.newTag ??
                                            'New Tag',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onSurface
                                                  .withValues(alpha: 0.7),
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 4),
                        ],
                      ),
                    ),
                  // Tag button
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    child: TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _isTagExpanded = !_isTagExpanded;
                        });
                      },
                      icon: Icon(
                        _isTagExpanded ? Icons.expand_more : Icons.expand_less,
                        size: 18,
                      ),
                      label: Text(
                        _isTagExpanded
                            ? (AppLocalizations.of(context)?.hideTags ??
                                  'Hide tags')
                            : (AppLocalizations.of(context)?.tagMessage ??
                                  'Tag message'),
                        style: const TextStyle(fontSize: 13),
                      ),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                  ),
                  // Input box and send button, with floating format toolbox
                  Padding(
                    padding: EdgeInsets.only(
                      left: 12,
                      right: 12,
                      top: 8,
                      bottom: MediaQuery.of(context).padding.bottom > 0
                          ? 4
                          : 8, // Less padding if safe area already provides space
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Row(
                          children: [
                            // Add button (drawing or photos)
                          Container(
                            decoration: BoxDecoration(
                              color: Theme.of(
                                context,
                              ).colorScheme.secondaryContainer,
                              shape: BoxShape.circle,
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: _showAddAttachmentOptions,
                                borderRadius: BorderRadius.circular(24),
                                child: Container(
                                  width: 48,
                                  height: 48,
                                  padding: const EdgeInsets.all(0),
                                  child: Icon(
                                    Icons.add,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSecondaryContainer,
                                    size: 28,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHighest
                                    .withValues(alpha: 0.5),
                                borderRadius: BorderRadius.circular(24),
                              ),
                              constraints: const BoxConstraints(minHeight: 48),
                              child: TextField(
                                controller: _messageController,
                                focusNode: _messageFocusNode,
                                decoration: InputDecoration(
                                  hintText:
                                      AppLocalizations.of(
                                      context,
                                      )?.typeYourMessage ??
                                      'Type your message...',
                                  hintStyle: TextStyle(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: 0.5),
                                  ),
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 14,
                                  ),
                                ),
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                ),
                                minLines: 1,
                                maxLines: 6,
                                textInputAction: TextInputAction.newline,
                                keyboardType: TextInputType.multiline,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primary.withValues(alpha: 0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: _sendMessage,
                                borderRadius: BorderRadius.circular(24),
                                child: Container(
                                  width: 48,
                                  height: 48,
                                  padding: const EdgeInsets.all(0),
                                  child: Icon(
                                    Icons.send_rounded,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onPrimary,
                                    size: 24,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
            ],
          ),
          // Vertical format toolbox on the right, centered; only when message field is focused
          if (_isMessageFieldFocused)
            Positioned(
              right: 8,
              top: 0,
              bottom: 0,
              child: Center(
                child: Material(
                  elevation: 4,
                  shadowColor: Colors.black26,
                  borderRadius: BorderRadius.circular(12),
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () => _insertFormatting('**', '**'),
                          icon: const Icon(Icons.format_bold, size: 22),
                          tooltip: AppLocalizations.of(context)?.formatBold ?? 'Bold',
                          style: IconButton.styleFrom(
                            padding: const EdgeInsets.all(8),
                            minimumSize: const Size(36, 36),
                          ),
                        ),
                        IconButton(
                          onPressed: () => _insertFormatting('*', '*'),
                          icon: const Icon(Icons.format_italic, size: 22),
                          tooltip: AppLocalizations.of(context)?.formatItalic ?? 'Italic',
                          style: IconButton.styleFrom(
                            padding: const EdgeInsets.all(8),
                            minimumSize: const Size(36, 36),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _showPhotoPreview(BuildContext context, String imagePath) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (context) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black54,
            iconTheme: const IconThemeData(color: Colors.white),
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.of(context).pop(),
              tooltip: 'Close',
            ),
          ),
          body: Center(
            child: InteractiveViewer(
              minScale: 0.5,
              maxScale: 4.0,
              child: Image.file(
                File(imagePath),
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    AppLocalizations.of(context)?.drawingNotFound ?? 'Image not found',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showColorPickerDialog() {
    final colorOptions = [
      const Color(0xFF2196F3), // Blue
      const Color(0xFF4CAF50), // Green
      const Color(0xFF9C27B0), // Purple
      const Color(0xFFF44336), // Red
      const Color(0xFFFF9800), // Orange
      const Color(0xFF00BCD4), // Cyan
      const Color(0xFFFFD6CF), // Pink
      const Color(0xFF795548), // Brown
      const Color(0xFF607D8B), // Blue Grey
      const Color(0xFF009688), // Teal
      const Color(0xFFFFC107), // Amber
      const Color(0xFF3F51B5), // Indigo
    ];

    final currentColor = Theme.of(context).colorScheme.primary;
    final textColor = Theme.of(context).colorScheme.onSurface;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(Icons.palette, color: textColor),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context)?.chooseThemeColor ??
                    'Choose Theme Color',
                style: TextStyle(color: textColor),
              ),
            ],
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: colorOptions.map((color) {
                    final isSelected = color.value == currentColor.value;
                    return GestureDetector(
                      onTap: () {
                        widget.onThemeColorChanged(color);
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected
                                ? Theme.of(context).colorScheme.onSurface
                                : Colors.transparent,
                            width: isSelected ? 3 : 0,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: color.withValues(alpha: 0.5),
                                    blurRadius: 8,
                                    spreadRadius: 2,
                                  ),
                                ]
                              : null,
                        ),
                        child: isSelected
                            ? Icon(Icons.check, color: Colors.white, size: 24)
                            : null,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                    _showCustomColorPickerDialog();
                  },
                  icon: Icon(Icons.colorize, color: textColor),
                  label: Text(
                    'Custom Color',
                    style: TextStyle(color: textColor),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: textColor,
                    side: BorderSide(color: textColor),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              style: TextButton.styleFrom(foregroundColor: textColor),
              child: Text(AppLocalizations.of(context)?.cancel ?? 'Cancel'),
            ),
          ],
        );
      },
    );
  }

  void _showCustomColorPickerDialog() {
    final currentColor = Theme.of(context).colorScheme.primary;
    final textColor = Theme.of(context).colorScheme.onSurface;
    final hsv = HSVColor.fromColor(currentColor);
    double hue = hsv.hue;
    double saturation = hsv.saturation;
    double value = hsv.value;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            final selectedColor = HSVColor.fromAHSV(
              1.0,
              hue,
              saturation,
              value,
            ).toColor();

            return AlertDialog(
              title: Row(
                children: [
                  Icon(Icons.colorize, color: textColor),
                  const SizedBox(width: 8),
                  Text(
                    AppLocalizations.of(context)?.customColor ?? 'Custom Color',
                    style: TextStyle(color: textColor),
                  ),
                ],
              ),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Color preview
                    Container(
                      width: double.infinity,
                      height: 80,
                      decoration: BoxDecoration(
                        color: selectedColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Theme.of(context).colorScheme.outline,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '#${selectedColor.value.toRadixString(16).substring(2).toUpperCase()}',
                          style: TextStyle(
                            color: _getContrastColor(selectedColor),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Color wheel
                    SizedBox(
                      width: 250,
                      height: 250,
                      child: ColorWheel(
                        hue: hue,
                        saturation: saturation,
                        value: value,
                        onColorChanged: (h, s, v) {
                          setState(() {
                            hue = h;
                            saturation = s;
                            value = v;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Brightness slider
                    Row(
                      children: [
                        SizedBox(
                          width: 80,
                          child: Text(
                            AppLocalizations.of(context)?.brightness ??
                                'Brightness:',
                            style: TextStyle(fontSize: 14, color: textColor),
                          ),
                        ),
                        Expanded(
                          child: Slider(
                            value: value,
                            min: 0,
                            max: 1,
                            divisions: 100,
                            onChanged: (newValue) {
                              setState(() {
                                value = newValue;
                              });
                            },
                            activeColor: textColor,
                          ),
                        ),
                        SizedBox(
                          width: 50,
                          child: Text(
                            '${(value * 100).round()}%',
                            style: TextStyle(fontSize: 14, color: textColor),
                            textAlign: TextAlign.right,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(foregroundColor: textColor),
                  child: Text(AppLocalizations.of(context)?.cancel ?? 'Cancel'),
                ),
                TextButton(
                  onPressed: () {
                    widget.onThemeColorChanged(selectedColor);
                    Navigator.of(context).pop();
                  },
                  style: TextButton.styleFrom(foregroundColor: textColor),
                  child: Text(AppLocalizations.of(context)?.apply ?? 'Apply'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Color _getContrastColor(Color color) {
    // Calculate relative luminance
    final luminance =
        (0.299 * color.red + 0.587 * color.green + 0.114 * color.blue) / 255;
    return luminance > 0.5 ? Colors.black : Colors.white;
  }

  void _showTutorialDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500, maxHeight: 600),
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.school,
                      color: Theme.of(context).colorScheme.primary,
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        AppLocalizations.of(context)?.welcomeToApp(appName) ??
                        'Welcome to $appName!',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Builder(
                          builder: (context) {
                            final l10n = AppLocalizations.of(context)!;
                            return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTutorialItem(
                          context,
                          Icons.edit,
                                  l10n.createMessages,
                                  l10n.createMessagesDescription,
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.label,
                                  l10n.tagMessages,
                                  l10n.tagMessagesDescription,
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.filter_list,
                                  l10n.filterByTags,
                                  l10n.filterByTagsDescription,
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.search,
                                  l10n.searchMessages,
                                  l10n.searchMessagesDescription,
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.add_circle_outline,
                                  l10n.createNewTags,
                                  l10n.createNewTagsDescription,
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.edit_note,
                                  l10n.editTags,
                                  l10n.editTagsDescription,
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.swipe_left,
                                  l10n.deleteMessages,
                                  l10n.deleteMessagesDescription,
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.content_copy,
                                  l10n.copyMessages,
                                  l10n.copyMessagesDescription,
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.link,
                                  l10n.openLinks,
                                  l10n.openLinksDescription,
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.upload_file,
                                  l10n.exportImport,
                                  l10n.exportImportDescription,
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.label_outline,
                                  l10n.manageMessageTags,
                                  l10n.manageMessageTagsDescription,
                        ),
                      ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      setState(() {
                        _showTutorial = false;
                      });
                      Navigator.of(context).pop();
                    },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                    child: Text(
                      AppLocalizations.of(context)?.gotIt ?? 'Got it!',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTutorialItem(
    BuildContext context,
    IconData icon,
    String title,
    String description,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(
              context,
            ).colorScheme.primaryContainer.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            size: 20,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.7),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _QRCodeScannerScreen extends StatefulWidget {
  final Function(String) onQRCodeDetected;

  const _QRCodeScannerScreen({required this.onQRCodeDetected});

  @override
  State<_QRCodeScannerScreen> createState() => _QRCodeScannerScreenState();
}

class _QRCodeScannerScreenState extends State<_QRCodeScannerScreen> {
  late final MobileScannerController _controller;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _controller = MobileScannerController(
      detectionSpeed: DetectionSpeed.noDuplicates,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)?.scanQrCode ?? 'Scan QR Code'),
      ),
      body: MobileScanner(
        controller: _controller,
        onDetect: (capture) async {
          // Prevent multiple simultaneous processing
          if (_isProcessing) return;

          try {
            final List<Barcode> barcodes = capture.barcodes;
            if (barcodes.isNotEmpty) {
              final barcode = barcodes.first;
              if (barcode.rawValue != null && barcode.rawValue!.isNotEmpty) {
                _isProcessing = true;

                // Stop the scanner before processing
                await _controller.stop();

                // Process the QR code
                if (mounted) {
                  widget.onQRCodeDetected(barcode.rawValue!);
                }
              }
            }
          } catch (e) {
            _isProcessing = false;
            // Handle detection error
            if (mounted) {
              final l10n = AppLocalizations.of(context)!;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.failedToImportQrCodeData(e.toString())),
                ),
              );
            }
          }
        },
        errorBuilder: (context, error, child) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  error.errorDetails?.message ??
                      (AppLocalizations.of(context)?.cameraError ??
                          'Camera error'),
                  style: Theme.of(context).textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  AppLocalizations.of(context)?.pleaseGrantCameraPermission ??
                      'Please grant camera permission in Settings',
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(AppLocalizations.of(context)?.close ?? 'Close'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
