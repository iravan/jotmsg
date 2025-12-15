# JotNotes

A Flutter note-taking application with tag-based organization, message filtering, and data export/import functionality.

## Features

- Create and manage notes with multiple tags
- Filter messages by tags
- Export and import data via CSV
- Persistent local storage
- Tag management (create, edit, delete)
- Message editing and copying
- URL detection and opening
- Smooth scrolling with large message lists
- Message grouping by day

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
