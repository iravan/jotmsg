# Internationalization (i18n) and Localization (l10n)

This project uses Flutter's built-in internationalization and localization system.

## Structure

- **`l10n/`**: Directory containing ARB (Application Resource Bundle) files
  - `app_en.arb`: English translations (template file)
  - Add more ARB files for other languages (e.g., `app_es.arb` for Spanish, `app_fr.arb` for French)

- **`l10n.yaml`**: Configuration file for localization generation

- **Generated files**: Flutter automatically generates localization code in `.dart_tool/flutter_gen/gen_l10n/`

## Adding a New Language

1. Create a new ARB file in `l10n/` directory:
   - Example: `l10n/app_es.arb` for Spanish
   - Copy the structure from `app_en.arb`
   - Translate all the string values

2. Add the locale to `lib/main.dart`:
   ```dart
   supportedLocales: const [
     Locale('en', ''), // English
     Locale('es', ''), // Spanish
     // Add more locales here
   ],
   ```

3. Run code generation:
   ```bash
   flutter gen-l10n
   ```

## Using Localized Strings

In your code, access localized strings using:

```dart
final l10n = AppLocalizations.of(context);
if (l10n != null) {
  Text(l10n.welcomeToApp(appName))
}
```

Or with null safety fallback:

```dart
Text(AppLocalizations.of(context)?.welcomeToApp(appName) ?? 'Welcome to JotMsg!')
```

## ARB File Format

ARB files use JSON format with special metadata:

```json
{
  "key": "Translated text",
  "@key": {
    "description": "Description of what this string is for",
    "placeholders": {
      "variableName": {
        "type": "String" // or "int", etc.
      }
    }
  }
}
```

## Current Status

- ✅ English (en) - Complete
- ⏳ Other languages - To be added

## Notes

- Tag names (like "All", "Work", "Personal") are stored as-is in SharedPreferences for data consistency
- UI strings are fully localized
- The app name constant (`appName`) can be localized by updating the ARB file

