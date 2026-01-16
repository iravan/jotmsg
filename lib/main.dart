import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path_provider/path_provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:jotmsg/l10n/app_localizations.dart';

// App constants - will be replaced with localization
const String appName = 'JotMsg';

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

void main() {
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

  Message({
    required this.id,
    required this.text,
    required this.timestamp,
    List<String>? tags,
  }) : tags = tags ?? [];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'timestamp': timestamp.toIso8601String(),
      'tags': tags,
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
  List<_ListItem>? _cachedListItems;
  String? _animatingMessageId;
  bool _isFlashingAll = false;
  bool _isScrolled = false;
  double _scrollOffset = 0.0;
  bool _showTutorial = false;
  bool _isSearchExpanded = false;

  @override
  void initState() {
    super.initState();
    _loadData();
    // Listen to scroll position to update filter shadow and message elevation
    _scrollController.addListener(() {
      if (_scrollController.hasClients) {
        final pixels = _scrollController.position.pixels;
        final isScrolled = pixels > 0;
        final scrollOffset = pixels;

        if (isScrolled != _isScrolled ||
            (scrollOffset - _scrollOffset).abs() > 1.0) {
          setState(() {
            _isScrolled = isScrolled;
            _scrollOffset = scrollOffset;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    _filterScrollController.dispose();
    super.dispose();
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
      }
    });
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
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
      // Scroll filter tags to show "All" tag (position 0)
      if (_filterScrollController.hasClients) {
        _filterScrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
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

  void _deleteMessage(String messageId) {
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

  Future<void> _openUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Could not open $url')));
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error opening link: $e')));
      }
    }
  }

  void _showManageTagsDialog(Message message) {
    final selectedTags = List<String>.from(message.tags);
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Manage Tags'),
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
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primaryContainer
                          : Theme.of(context)
                                .colorScheme
                                .surfaceContainerHighest
                                .withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: 0.3)
                            : Theme.of(
                                context,
                              ).colorScheme.outline.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.label,
                          size: 14,
                          color: isSelected
                              ? Theme.of(context).colorScheme.onPrimaryContainer
                              : Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          tag,
                          style: TextStyle(
                            fontSize: 12,
                            color: isSelected
                                ? Theme.of(
                                    context,
                                  ).colorScheme.onPrimaryContainer
                                : Theme.of(context).colorScheme.onSurface
                                      .withValues(alpha: 0.7),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                _updateMessageTags(message.id, selectedTags);
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditMessageDialog(Message message) {
    final TextEditingController editController = TextEditingController(
      text: message.text,
    );
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Message'),
        content: TextField(
          controller: editController,
          decoration: const InputDecoration(
            hintText: 'Edit your message...',
            border: OutlineInputBorder(),
          ),
          maxLines: null,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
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
                    );
                    _updateCachedListItems();
                  }
                });
                _saveData();
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Message updated'),
                    duration: Duration(seconds: 2),
                  ),
                );
              } else if (editedText.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Message cannot be empty'),
                    duration: Duration(seconds: 2),
                  ),
                );
              } else {
                Navigator.of(context).pop();
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showCreateTagDialog() {
    final TextEditingController tagController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Create New Tag'),
        content: TextField(
          controller: tagController,
          decoration: const InputDecoration(
            hintText: 'Enter tag name (max 15 characters)',
            border: OutlineInputBorder(),
          ),
          maxLength: 15,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final newTag = tagController.text.trim();
              if (newTag.isNotEmpty && newTag.length <= 15) {
                // Check if we've reached the maximum number of tags (excluding "All")
                final tagsCount = _tags.where((tag) => tag != 'All').length;
                if (tagsCount >= 10) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Maximum of 10 tags allowed'),
                      duration: Duration(seconds: 2),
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
                  }
                });
                _saveData();
                Navigator.of(context).pop();
              }
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  void _showEditTagDialog(String oldTag) {
    if (oldTag == 'All') return; // Cannot edit "All" tag

    final TextEditingController tagController = TextEditingController(
      text: oldTag,
    );
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Tag'),
        contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: tagController,
              decoration: const InputDecoration(
                hintText: 'Enter tag name (max 15 characters)',
                border: OutlineInputBorder(),
                isDense: true,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
              maxLength: 15,
              autofocus: true,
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
                      title: const Text('Delete Tag'),
                      content: Text(
                        'Are you sure you want to delete "$oldTag"? This will remove the tag from all messages.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            _deleteTag(oldTag);
                            Navigator.of(context).pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Tag "$oldTag" deleted'),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.red,
                          ),
                          child: const Text('Delete'),
                        ),
                      ],
                    ),
                  );
                },
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                child: const Text('Delete'),
              ),
            ),
          ],
        ),
        actionsPadding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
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
            child: const Text('Save'),
          ),
        ],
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
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final messageDate = DateTime(date.year, date.month, date.day);

    if (messageDate == today) {
      return 'Today';
    } else if (messageDate == yesterday) {
      return 'Yesterday';
    } else {
      // Format as "Month Day, Year" or "Day Month Year" depending on locale
      final months = [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December',
      ];
      return '${months[date.month - 1]} ${date.day}, ${date.year}';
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
    final entries = grouped.entries.toList();
    entries.sort((a, b) {
      if (a.key == 'Today') return 1;
      if (b.key == 'Today') return -1;
      if (a.key == 'Yesterday') {
        if (b.key == 'Today') return -1;
        return 1;
      }
      if (b.key == 'Yesterday') return -1;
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
      csvBuffer.writeln('id,text,timestamp,tags');

      // Write message rows
      for (final message in _messages) {
        // Join tags with semicolon to avoid conflicts with CSV commas
        final tagsString = message.tags.join(';');
        csvBuffer.writeln(
          '${_escapeCsvField(message.id)},'
          '${_escapeCsvField(message.text)},'
          '${_escapeCsvField(message.timestamp.toIso8601String())},'
          '${_escapeCsvField(tagsString)}',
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
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Data exported successfully!')),
            );
          }
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Export failed: $e')));
      }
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
        final lines = csvString
            .split('\n')
            .where((line) => line.trim().isNotEmpty)
            .toList();

        if (lines.isEmpty) {
          if (mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('CSV file is empty')));
          }
          return;
        }

        // Show confirmation dialog
        final confirm = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Import Data'),
            content: Text(
              'This will replace all current messages and tags. '
              'Are you sure you want to continue?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Import'),
              ),
            ],
          ),
        );

        if (confirm == true) {
          final importedMessages = <Message>[];
          final importedTags = <String>['All'];
          var headerFound = false;

          for (final line in lines) {
            final trimmedLine = line.trim();

            // Skip empty lines
            if (trimmedLine.isEmpty) continue;

            // Check for tags line
            if (trimmedLine.startsWith('#TAGS:')) {
              final tagsString = trimmedLine.substring(6); // Remove '#TAGS:'
              if (tagsString.isNotEmpty) {
                final tags = tagsString
                    .split(',')
                    .where((tag) => tag.trim().isNotEmpty)
                    .toList();
                importedTags.addAll(tags);
              }
              continue;
            }

            // Check for header row (support both old 'tag' and new 'tags' format)
            if (trimmedLine.toLowerCase() == 'id,text,timestamp,tag' ||
                trimmedLine.toLowerCase() == 'id,text,timestamp,tags') {
              headerFound = true;
              continue;
            }

            // Parse data rows
            if (headerFound || !trimmedLine.startsWith('#')) {
              try {
                final fields = _parseCsvLine(trimmedLine);
                if (fields.length >= 3) {
                  final id = fields[0].trim();
                  final text = fields[1].trim();
                  final timestampStr = fields[2].trim();

                  // Parse tags (semicolon-separated) or single tag (backward compatibility)
                  List<String> tags = [];
                  if (fields.length > 3 && fields[3].trim().isNotEmpty) {
                    final tagsStr = fields[3].trim();
                    // Check if it contains semicolon (new format) or not (old format)
                    if (tagsStr.contains(';')) {
                      tags = tagsStr
                          .split(';')
                          .where((t) => t.trim().isNotEmpty)
                          .map((t) => t.trim())
                          .toList();
                    } else {
                      // Backward compatibility: single tag
                      tags = [tagsStr];
                    }
                  }

                  if (id.isNotEmpty &&
                      text.isNotEmpty &&
                      timestampStr.isNotEmpty) {
                    final timestamp = DateTime.parse(timestampStr);
                    importedMessages.add(
                      Message(
                        id: id,
                        text: text,
                        timestamp: timestamp,
                        tags: tags,
                      ),
                    );
                  }
                }
              } catch (e) {
                // Skip invalid rows
                continue;
              }
            }
          }

          setState(() {
            _messages.clear();
            _messages.addAll(importedMessages);

            _tags.clear();
            // Limit to maximum 10 tags (excluding "All")
            final tagsToAdd = importedTags
                .where((tag) => tag != 'All')
                .take(10)
                .toList();
            _tags.add('All'); // Always add "All" first
            _tags.addAll(tagsToAdd);

            // Show warning if some tags were excluded
            if (importedTags.where((tag) => tag != 'All').length > 10) {
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Only first 10 tags imported (maximum limit)',
                    ),
                    duration: Duration(seconds: 3),
                  ),
                );
              }
            }

            _updateCachedListItems();
            _selectedTag = 'All';
            _selectedTagsForMessage.clear();
          });

          // Save imported data
          await _saveData();

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Data imported successfully! (${importedMessages.length} messages)',
                ),
              ),
            );
          }
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Import failed: $e')));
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
            : const SizedBox.shrink(),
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
            tooltip: 'Change theme color',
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
      body: Column(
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
                children: _tags.map((tag) {
                  final isSelected = _selectedTag == tag;
                  final isFlashing = _isFlashingAll && tag == 'All';
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedTag = tag;
                          _updateCachedListItems();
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
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Color.lerp(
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
                              ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Color.lerp(
                                  isSelected
                                      ? Theme.of(context).colorScheme.primary
                                            .withValues(alpha: 0.3)
                                      : Theme.of(context).colorScheme.outline
                                            .withValues(alpha: 0.2),
                                  Theme.of(context).colorScheme.primary,
                                  flashOpacity,
                                )!,
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.label,
                                  size: 14,
                                  color: isSelected
                                      ? Theme.of(
                                          context,
                                        ).colorScheme.onPrimaryContainer
                                      : Theme.of(context).colorScheme.onSurface
                                            .withValues(alpha: 0.7),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  tag,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isSelected
                                        ? Theme.of(
                                            context,
                                          ).colorScheme.onPrimaryContainer
                                        : Theme.of(context)
                                              .colorScheme
                                              .onSurface
                                              .withValues(alpha: 0.7),
                                    fontWeight: FontWeight.w500,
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
                        key: Key(message.id),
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
                                        title: GestureDetector(
                                          onLongPress: () {
                                            final url = _extractUrl(
                                              message.text,
                                            );
                                            if (url != null) {
                                              _openUrl(url);
                                            }
                                          },
                                          child: Text(
                                            message.text,
                                            style: TextStyle(
                                              color:
                                                  _extractUrl(message.text) !=
                                                      null
                                                  ? Theme.of(
                                                      context,
                                                    ).colorScheme.primary
                                                  : null,
                                              decoration:
                                                  _extractUrl(message.text) !=
                                                      null
                                                  ? TextDecoration.underline
                                                  : null,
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
                                              tooltip: 'Copy message',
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
                                                const PopupMenuItem(
                                                  value: 'edit',
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Icons.edit,
                                                        size: 20,
                                                      ),
                                                      SizedBox(width: 8),
                                                      Text('Edit'),
                                                    ],
                                                  ),
                                                ),
                                                const PopupMenuDivider(),
                                                const PopupMenuItem(
                                                  value: 'manage_tags',
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Icons.label,
                                                        size: 20,
                                                      ),
                                                      SizedBox(width: 8),
                                                      Text('Manage Tags'),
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
                                              return Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 5,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .primaryContainer,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  border: Border.all(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .primary
                                                        .withValues(alpha: 0.3),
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
                                                      color: Theme.of(context)
                                                          .colorScheme
                                                          .onPrimaryContainer,
                                                    ),
                                                    const SizedBox(width: 4),
                                                    Text(
                                                      tag,
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        color: Theme.of(context)
                                                            .colorScheme
                                                            .onPrimaryContainer,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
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
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        decoration: BoxDecoration(
                                          color:
                                              _selectedTagsForMessage.contains(
                                                tag,
                                              )
                                              ? Theme.of(
                                                  context,
                                                ).colorScheme.primaryContainer
                                              : Theme.of(context)
                                                    .colorScheme
                                                    .surfaceContainerHighest
                                                    .withValues(alpha: 0.5),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color:
                                                _selectedTagsForMessage
                                                    .contains(tag)
                                                ? Theme.of(context)
                                                      .colorScheme
                                                      .primary
                                                      .withValues(alpha: 0.3)
                                                : Theme.of(context)
                                                      .colorScheme
                                                      .outline
                                                      .withValues(alpha: 0.2),
                                            width: 1,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.label,
                                              size: 12,
                                              color:
                                                  _selectedTagsForMessage
                                                      .contains(tag)
                                                  ? Theme.of(context)
                                                        .colorScheme
                                                        .onPrimaryContainer
                                                  : Theme.of(context)
                                                        .colorScheme
                                                        .onSurface
                                                        .withValues(alpha: 0.7),
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              tag,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color:
                                                    _selectedTagsForMessage
                                                        .contains(tag)
                                                    ? Theme.of(context)
                                                          .colorScheme
                                                          .onPrimaryContainer
                                                    : Theme.of(context)
                                                          .colorScheme
                                                          .onSurface
                                                          .withValues(
                                                            alpha: 0.7,
                                                          ),
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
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
                        _isTagExpanded ? 'Hide tags' : 'Tag message',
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
                  // Input box and send button
                  Padding(
                    padding: EdgeInsets.only(
                      left: 12,
                      right: 12,
                      top: 8,
                      bottom: MediaQuery.of(context).padding.bottom > 0
                          ? 4
                          : 8, // Less padding if safe area already provides space
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                      ),
                      child: Row(
                        children: [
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
                                decoration: InputDecoration(
                                  hintText: 'Type your message...',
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
                                maxLines: null,
                                textInputAction: TextInputAction.send,
                                onSubmitted: (_) => _sendMessage(),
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
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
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
              Text('Choose Theme Color', style: TextStyle(color: textColor)),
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
              child: const Text('Cancel'),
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
                  Text('Custom Color', style: TextStyle(color: textColor)),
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
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () {
                    widget.onThemeColorChanged(selectedColor);
                    Navigator.of(context).pop();
                  },
                  style: TextButton.styleFrom(foregroundColor: textColor),
                  child: const Text('Apply'),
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
                        _buildTutorialItem(
                          context,
                          Icons.edit,
                          'Create Messages',
                          'Type your message in the input box at the bottom and tap the send button to save it.',
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.label,
                          'Tag Messages',
                          'Tap "Tag message" above the input box to assign tags to your messages. You can select multiple tags per message.',
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.filter_list,
                          'Filter by Tags',
                          'Tap any tag at the top to filter messages. Tap "All" to see all messages.',
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.search,
                          'Search Messages',
                          'Tap the search icon in the top-right corner to search through your messages. Search works with tag filters too.',
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.add_circle_outline,
                          'Create New Tags',
                          'In the tag selection area, tap "New Tag" to create custom tags (max 15 characters, up to 10 tags).',
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.edit_note,
                          'Edit Tags',
                          'Long-press any tag in the filter row or tag selection area to edit or delete it.',
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.swipe_left,
                          'Delete Messages',
                          'Swipe left on any message to reveal the delete button.',
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.content_copy,
                          'Copy Messages',
                          'Tap the copy icon on any message to copy its text to the clipboard.',
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.link,
                          'Open Links',
                          'Long-press any message containing a link (https:// or http://) to open it in your browser.',
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.upload_file,
                          'Export & Import',
                          'Use the menu (⋮) in the top-right corner to export your data as CSV or import from a CSV file.',
                        ),
                        const SizedBox(height: 16),
                        _buildTutorialItem(
                          context,
                          Icons.label_outline,
                          'Manage Message Tags',
                          'Tap the "more options" icon (⋮) on any message to add or remove tags from it.',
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
                      'Got it!',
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
