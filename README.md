# JotMsg

A Flutter note-taking application with tag-based organization, message filtering, and data export/import functionality.

## Features

### Core Functionality

- **Create Messages**: Type your message in the input box at the bottom and tap the send button to save it. Messages are automatically saved and persist when you reopen the app.

- **Tag Messages**: Tap "Tag message" above the input box to assign tags to your messages. You can select multiple tags per message to organize your notes effectively.

- **Filter by Tags**: Tap any tag at the top filter row to filter messages by that tag. Tap "All" to see all messages. The filter automatically resets to "All" after sending a new message.

- **Message Grouping**: Messages are automatically grouped by day ("Today", "Yesterday", or specific dates) for easy navigation.

- **Persistent Storage**: All messages and tags are saved locally and automatically restored when you reopen the app.

### Tag Management

- **Create New Tags**: In the tag selection area, tap "New Tag" to create custom tags (max 15 characters, up to 10 custom tags total).

- **Edit Tags**: Long-press any tag in the filter row or tag selection area to edit or delete it. The "All" tag cannot be edited or deleted.

- **Manage Message Tags**: Tap the "more options" icon (⋮) on any message to add or remove tags from existing messages.

- **Tag Persistence**: Selected tags for new messages are preserved, so you can quickly tag multiple messages with the same tags.

### Message Actions

- **Delete Messages**: Swipe left on any message to reveal the delete button and remove unwanted messages.

- **Copy Messages**: Tap the copy icon on any message to copy its text to the clipboard.

- **Open Links**: Long-press any message containing a link (starting with `https://` or `http://`) to open it in your browser.

### Data Management

- **Export Data**: Use the menu (⋮) in the top-right corner to export all your messages and tags as a CSV file for backup or transfer.

- **Import Data**: Import messages and tags from a CSV file to restore or merge data from backups.

### User Experience

- **Smooth Scrolling**: Optimized for handling 1000+ messages without lag. Messages are efficiently cached and rendered for smooth scrolling performance.

- **Auto-scroll**: When the app starts or after sending a message, the view automatically scrolls to the latest message at the bottom.

- **Message Animation**: New messages appear with a smooth ease-in animation for visual feedback.

- **First-run Tutorial**: A comprehensive tutorial appears on first launch to guide you through all features.

- **Theme Support**: Supports both light and dark themes that automatically match your system preferences.

- **Compact UI**: Clean, modern interface with compact action buttons and comfortable input positioning.

## Build Procedure

### Prerequisites

1. **Install Flutter**
   - Download Flutter SDK from [https://flutter.dev/docs/get-started/install](https://flutter.dev/docs/get-started/install)
   - Ensure Flutter is added to your PATH
   - Verify installation:
     ```bash
     flutter doctor
     ```

2. **Install Dependencies**
   - Install required dependencies:
     ```bash
     flutter pub get
     ```

### Building the Application

#### For Development (Debug Build)

1. **Run on connected device/emulator:**
   ```bash
   flutter run
   ```

2. **Check available devices:**
   ```bash
   flutter devices
   ```

#### For Production (Release Build)

##### Android

1. **Build APK:**
   ```bash
   flutter build apk --release
   ```
   The APK will be located at: `build/app/outputs/flutter-apk/app-release.apk`

2. **Build App Bundle (for Google Play Store):**
   ```bash
   flutter build appbundle --release
   ```
   The AAB will be located at: `build/app/outputs/bundle/release/app-release.aab`

##### iOS

1. **Build iOS app:**
   ```bash
   flutter build ios --release
   ```
   Note: iOS builds require Xcode and a Mac. Open the generated Xcode project:
   ```bash
   open ios/Runner.xcworkspace
   ```
   Then build and archive from Xcode.

##### Web

1. **Build for web:**
   ```bash
   flutter build web --release
   ```
   The web build will be in: `build/web/`

##### Desktop (macOS/Windows/Linux)

1. **Build for macOS:**
   ```bash
   flutter build macos --release
   ```

2. **Build for Windows:**
   ```bash
   flutter build windows --release
   ```

3. **Build for Linux:**
   ```bash
   flutter build linux --release
   ```

### App Icon Setup

1. **Create icon files:**
   - Create `assets/icon/app_icon.png` (1024x1024 pixels)
   - Create `assets/icon/app_icon_foreground.png` (1024x1024 pixels) for Android adaptive icon
   - See `assets/icon/README.md` for detailed requirements

2. **Generate icons:**
   ```bash
   flutter pub get
   flutter pub run flutter_launcher_icons
   ```
   This will generate all required icon sizes for all platforms.

3. **Verify iOS icons:**
   - Icons are generated in `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
   - If icons don't appear in Xcode or the app, try:
     ```bash
     flutter clean
     cd ios && pod install && cd ..
     flutter run
     ```
   - Or open Xcode and clean build folder: Product → Clean Build Folder (Shift+Cmd+K)

### Dependencies

The project uses the following key dependencies:
- `shared_preferences` - Local data persistence
- `path_provider` - File system access
- `file_picker` - File selection for import
- `share_plus` - File sharing for export
- `url_launcher` - Opening URLs in browser

### Troubleshooting

1. **Clean build:**
   ```bash
   flutter clean
   flutter pub get
   ```

2. **Check for issues:**
   ```bash
   flutter doctor -v
   ```

3. **Update dependencies:**
   ```bash
   flutter pub upgrade
   ```

## Getting Started

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
