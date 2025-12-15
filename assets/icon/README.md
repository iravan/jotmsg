# App Icon

## Quick Start

### Option 1: Create Placeholder Icon (Requires ImageMagick)

```bash
./assets/icon/create_icon.sh
```

This will create a simple placeholder icon that you can use for testing.

### Option 2: Use Your Own Icon

Create `assets/icon/app_icon.png` (1024x1024 pixels) with your custom design.

## Icon Requirements

To generate app icons for all platforms, you need:

1. **app_icon.png** - Main app icon (1024x1024 pixels required)
   - Should be a square image
   - PNG format with transparency support
   - Minimum size: 1024x1024 pixels

2. **app_icon_foreground.png** (Optional) - Foreground icon for Android adaptive icon
   - Only needed if you want a custom foreground for Android adaptive icons
   - If not provided, the main icon will be used
   - PNG format with transparency
   - Recommended size: 1024x1024 pixels

## Design Suggestions

For JotMsg, consider using:
- A notebook/journal icon
- A label/tag icon (matching the app's tag functionality)
- A combination of note and tag elements
- Color scheme matching the app theme (deep purple/blue)

## Generating Icons

Once you have created the icon file, run:

```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

This will automatically generate all required icon sizes for:
- Android (including adaptive icons)
- iOS
- Web
- Windows
- macOS
- Linux

## Troubleshooting

If you get an error that the icon file doesn't exist:
1. Make sure `assets/icon/app_icon.png` exists
2. Check that the file is at least 1024x1024 pixels
3. Verify the file is a valid PNG image

