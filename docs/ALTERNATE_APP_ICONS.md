# How to Add Another Alternative App Icon (iOS)

The app supports switching the home-screen icon. **Icons live in your Flutter project under `assets/icon/`** and are copied into the iOS app bundle automatically when you build.

## Can I use flutter_launcher_icons for alternate icons?

**No.** `flutter_launcher_icons` only generates the **primary** launcher icon. It has no support for alternate app icons and always writes to the main App Icon set. Use it for your main app icon; for alternates, use one of the options below.

## 1. Create the icon images

Add **two PNG files** for each alternate icon into **`assets/icon/`** (no transparency; use a solid background):

| File name        | Size    | Use        |
|------------------|---------|------------|
| `MyIcon@2x.png`  | 120×120 | iPhone @2x |
| `MyIcon@3x.png`  | 180×180 | iPhone @3x |

- Replace `MyIcon` with your icon’s **internal name** (e.g. `Alternate`, `Alternate2`, `Dark`, `Blue`). Use only letters/numbers, no spaces.
- You can export these from your design tool or **generate from one 1024×1024 source** (see below).

**Examples already used by the app:**

- **Default** – uses the main App Icon from Xcode.
- **Alternate** – add `Alternate@2x.png` and `Alternate@3x.png` to `assets/icon/`.
- **Alternate 2** – add `Alternate2@2x.png` and `Alternate2@3x.png` to `assets/icon/`.

The Xcode build has a **“Copy Alternate Icons from assets/icon”** script phase that copies these files from `assets/icon/` into the app bundle. No need to add them in Xcode manually.

### Generate @2x and @3x from one 1024×1024 image

Put a single source image in `assets/icon/`, e.g. **Alternate.png** (1024×1024). Then generate the two required sizes:

**Option A – ImageMagick (if installed):**
```bash
cd assets/icon
convert Alternate.png -resize 120x120 Alternate@2x.png
convert Alternate.png -resize 180x180 Alternate@3x.png
```

**Option B – Script in the project:** Run from the **project root**:
```bash
./assets/icon/generate_alternate_icons.sh Alternate
```
(This script expects `assets/icon/Alternate.png` and creates `Alternate@2x.png` and `Alternate@3x.png`. Create the script once – see below.)

**Option C – Any image editor:** Export 120×120 as `MyIcon@2x.png` and 180×180 as `MyIcon@3x.png`.

## 2. Register the icon in Info.plist (for new icon names)

In `ios/Runner/Info.plist`, inside `CFBundleIcons` → `CFBundleAlternateIcons`, add a new entry (same structure as `Alternate`):

```xml
<key>MyIcon</key>
<dict>
    <key>CFBundleIconFiles</key>
    <array>
        <string>MyIcon</string>
    </array>
    <key>UIPrerenderedIcon</key>
    <false/>
</dict>
```

Use the **same** name as the file prefix (e.g. `MyIcon` for `MyIcon@2x.png` / `MyIcon@3x.png`).

**If you add a new icon name** (e.g. `MyIcon`), add it to the Xcode Run Script so it gets copied. In `ios/Runner.xcodeproj/project.pbxproj`, find the shell script **“Copy Alternate Icons from assets/icon”** and add your files to the `for f in ...` list, e.g. `"$ICON_SRC"/MyIcon@2x.png` `"$ICON_SRC"/MyIcon@3x.png`.

## 3. Add the option in the Flutter app

In `lib/main.dart`, find `_showAppIconPickerDialog()` and add another `ListTile` (after the existing “Alternate” one), for example:

```dart
const Divider(height: 1),
ListTile(
  leading: const Icon(Icons.star, size: 28),
  title: const Text('My icon'),  // or use l10n
  subtitle: const Text('Description'),
  onTap: () async {
    Navigator.pop(context);
    try {
      await FlutterDynamicIcon.setAlternateIconName('MyIcon');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n?.appIconChanged ?? 'App icon changed.')),
        );
      }
    } on PlatformException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message ?? 'Failed to change icon')),
        );
      }
    }
  },
),
```

Use the **same** string in `setAlternateIconName('MyIcon')` as the key in Info.plist and the file prefix.

## 4. Rebuild and test

```bash
flutter clean
flutter pub get
flutter run
```

Open the app → tap the **grid (apps)** icon in the app bar → choose your new icon. The home-screen icon should change (you may need to go to the home screen to see it).

## Summary checklist

- [ ] Create `MyIcon@2x.png` (120×120) and `MyIcon@3x.png` (180×180)
- [ ] Put both in **`assets/icon/`** (they are copied into the app bundle during build)
- [ ] For a **new** icon name: add a `MyIcon` entry under `CFBundleAlternateIcons` in `Info.plist`, add the copy step for `MyIcon@2x`/`@3x` in the Xcode script, and add a `ListTile` in `_showAppIconPickerDialog()` that calls `setAlternateIconName('MyIcon')`
- [ ] Rebuild (`flutter run` or Xcode) and test on a device or simulator

**Note:** Dynamic app icons are supported on **iOS 10.3+**. On Android, alternate icons are not supported by the current implementation.
