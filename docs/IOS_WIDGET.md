# iOS Home Screen Widget

JotMsg includes a WidgetKit extension that shows your latest notes on the iOS home screen.

## What it shows

- **Small**: Latest note preview and total count
- **Medium / Large**: Up to 3–5 recent notes with time and tags
- Tapping the widget opens the app (`jotmsg://open`)

Data is synced whenever notes are saved in the app, via the App Group `group.com.codestopapp.jotmsg`.

## One-time Xcode / Apple Developer setup

1. Open `ios/Runner.xcworkspace` in Xcode.
2. Select the **Runner** target → **Signing & Capabilities** → confirm **App Groups** includes `group.com.codestopapp.jotmsg`.
3. Select the **JotMsgWidgetExtension** target → same App Group.
4. In [Apple Developer](https://developer.apple.com/account/resources/identifiers/list), enable **App Groups** on both:
   - `com.codestopapp.jotmsg`
   - `com.codestopapp.jotmsg.JotMsgWidget`
   Create the group `group.com.codestopapp.jotmsg` if it does not exist.
5. Build and run on a device (widgets do not appear in the simulator widget gallery reliably on all Xcode versions).

## Add the widget on your iPhone

Long-press the home screen → **Edit Home Screen** → **+** → search **JotMsg** → choose a size → **Add Widget**.

## Build from CLI

```bash
flutter build ios --release
```

Then archive in Xcode as usual; the widget extension is embedded automatically.
