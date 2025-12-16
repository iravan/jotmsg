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

###### Prerequisites

1. **Apple Developer Account**
   - You need an active Apple Developer Program membership ($99/year)
   - Sign up at [developer.apple.com](https://developer.apple.com/programs/)

2. **Xcode**
   - Install Xcode from the Mac App Store
   - Open Xcode and accept the license agreement
   - Install additional components when prompted

3. **Certificates and Profiles**
   - Xcode can automatically manage signing, but you may need to:
     - Add your Apple ID in Xcode → Settings → Accounts
     - Create an App ID in [App Store Connect](https://appstoreconnect.apple.com)
     - Ensure your device is registered (for testing)

###### Building for App Store

1. **Update Version and Build Number**
   - Edit `pubspec.yaml`:
     ```yaml
     version: 1.0.0+1  # Format: version+buildNumber
     ```
   - Or specify during build:
     ```bash
     flutter build ios --release --build-name=1.0.0 --build-number=1
     ```

2. **Build iOS Release:**
   ```bash
   flutter build ios --release
   ```
   This creates the iOS build files in `ios/` directory.

3. **Open in Xcode:**
   ```bash
   open ios/Runner.xcworkspace
   ```
   ⚠️ **Important**: Always open `.xcworkspace`, not `.xcodeproj`

4. **Configure Signing & Capabilities:**
   - In Xcode, select the **Runner** project in the navigator
   - Select the **Runner** target
   - Go to **Signing & Capabilities** tab
   - Select your **Team** (your Apple Developer account)
   - Xcode will automatically create/select provisioning profiles
   - Ensure **"Automatically manage signing"** is checked

5. **Configure App Information:**
   - In **General** tab:
     - **Display Name**: Your app name (e.g., "JotMsg")
     - **Bundle Identifier**: Must match your App Store Connect app ID
     - **Version**: Should match `pubspec.yaml` version
     - **Build**: Should match build number
   - In **Info** tab, verify:
     - **Bundle display name**
     - **Bundle identifier**
     - **Minimum iOS version** (recommended: iOS 12.0 or higher)

6. **Create Archive:**
   - In Xcode menu: **Product → Destination → Any iOS Device** (or Generic iOS Device)
   - **Product → Archive**
   - Wait for the archive to complete (may take several minutes)
   - The **Organizer** window will open automatically

7. **Upload to App Store Connect:**
   - In the Organizer window, select your archive
   - Click **Distribute App**
   - Choose **App Store Connect**
   - Click **Next**
   - Select **Upload** (not Export)
   - Click **Next**
   - Review the app information
   - Click **Upload**
   - Wait for the upload to complete (may take 10-30 minutes)

8. **Find Your Build in App Store Connect:**
   - Go to [App Store Connect](https://appstoreconnect.apple.com)
   - Navigate to **My Apps** → Select your app
   - **Processing Time**: Builds typically take **10-60 minutes** to process after upload
   - **Where to Look**:
     - **TestFlight** tab → **iOS Builds** section (for TestFlight testing)
     - **App Store** tab → **App Store** section → **Build** dropdown (for App Store submission)
   - **Build Status**:
     - **Processing**: Build is still being processed (wait longer)
     - **Invalid**: Build failed processing (check email for details)
     - **Ready to Submit**: Build is ready to use
   
9. **If Build Doesn't Appear:**
   
   **Check Processing Status:**
   - Wait at least 30-60 minutes after upload
   - Check your email for notifications from Apple
   - In App Store Connect, go to **Activity** tab to see processing status
   
   **Common Issues:**
   
   a. **Build Still Processing:**
      - Status shows "Processing" in TestFlight or Activity tab
      - Solution: Wait longer (can take up to 2 hours in rare cases)
      - You'll receive an email when processing completes
   
   b. **Build Failed/Invalid:**
      - Check **Activity** tab for error messages
      - Check your email for detailed error information
      - Common causes:
        - Missing required app icons
        - Missing privacy descriptions (if using sensitive APIs)
        - Code signing issues
        - Invalid bundle identifier
        - Minimum iOS version too low
   
   c. **Version/Build Number Mismatch:**
      - Ensure the version in `pubspec.yaml` matches what you uploaded
      - In App Store Connect: **App Information** → Check version number
      - Build number must be unique and incrementing
      - Solution: Update version in `pubspec.yaml` and rebuild:
        ```bash
        # Update version in pubspec.yaml (e.g., 1.0.0+2)
        flutter build ios --release --build-name=1.0.0 --build-number=2
        # Then archive and upload again
        ```
   
   d. **Wrong App Selected:**
      - Verify you're looking at the correct app in App Store Connect
      - Check bundle identifier matches your app
   
   e. **Build Not Associated with Version:**
      - In App Store Connect, go to **App Store** tab
      - Click **+ Version or Platform** if no version exists
      - Create a new version and select your build from the dropdown
   
   f. **TestFlight vs App Store:**
      - TestFlight builds appear in **TestFlight** tab
      - App Store builds appear in **App Store** tab → **Build** dropdown
      - Make sure you're checking the correct tab

10. **Submit for Review (Once Build Appears):**
    - Once build shows as "Ready to Submit" or appears in the build dropdown:
      - Fill in app information (description, screenshots, keywords, etc.)
      - Select the build version from dropdown
      - Answer App Review questions
      - Add any required compliance information
      - Click **Submit for Review**

###### Alternative: Using Command Line (Fastlane)

If you have Fastlane set up, you can automate the process:

```bash
# Install Fastlane (if not already installed)
sudo gem install fastlane

# Navigate to ios directory
cd ios

# Initialize Fastlane (first time only)
fastlane init

# Build and upload
fastlane beta  # or fastlane release
```

###### Troubleshooting iOS Builds

1. **Code Signing Errors:**
   ```bash
   # Clean build
   flutter clean
   cd ios
   pod deintegrate
   pod install
   cd ..
   flutter pub get
   ```

2. **Pod Installation Issues:**
   ```bash
   cd ios
   pod repo update
   pod install
   cd ..
   ```

3. **Build Errors:**
   - Ensure you're using `.xcworkspace`, not `.xcodeproj`
   - Check that all dependencies are compatible with your iOS deployment target
   - Verify your Xcode version is up to date

4. **Upload Failures:**
   - Check your internet connection
   - Verify your Apple ID has the correct permissions
   - Ensure your app's bundle ID matches App Store Connect
   - Check that your certificates haven't expired

5. **Archive Not Appearing:**
   - Ensure you selected "Any iOS Device" as the destination
   - Check that the build succeeded without errors
   - Try Product → Clean Build Folder (Shift+Cmd+K) and rebuild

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
