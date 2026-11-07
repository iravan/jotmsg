import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('vi'),
    Locale('zh'),
    Locale('zh', 'CN'),
    Locale('zh', 'HK'),
    Locale('zh', 'TW'),
  ];

  /// The application name
  ///
  /// In en, this message translates to:
  /// **'JotMsg'**
  String get appName;

  /// Welcome message in tutorial
  ///
  /// In en, this message translates to:
  /// **'Welcome to {appName}!'**
  String welcomeToApp(String appName);

  /// Tutorial item title for creating messages
  ///
  /// In en, this message translates to:
  /// **'Create Messages'**
  String get createMessages;

  /// Tutorial description for creating messages
  ///
  /// In en, this message translates to:
  /// **'Type your message in the input box at the bottom and tap the send button to save it.'**
  String get createMessagesDescription;

  /// Tutorial item title for tagging messages
  ///
  /// In en, this message translates to:
  /// **'Tag Messages'**
  String get tagMessages;

  /// Tutorial description for tagging messages
  ///
  /// In en, this message translates to:
  /// **'Tap \"Tag message\" above the input box to assign tags to your messages. You can select multiple tags per message.'**
  String get tagMessagesDescription;

  /// Tutorial item title for filtering by tags
  ///
  /// In en, this message translates to:
  /// **'Filter by Tags'**
  String get filterByTags;

  /// Tutorial description for filtering by tags
  ///
  /// In en, this message translates to:
  /// **'Tap any tag at the top to filter messages. Tap \"All\" to see all messages.'**
  String get filterByTagsDescription;

  /// Tutorial item title for searching messages
  ///
  /// In en, this message translates to:
  /// **'Search Messages'**
  String get searchMessages;

  /// Tutorial description for searching messages
  ///
  /// In en, this message translates to:
  /// **'Tap the search icon in the top-right corner to search through your messages. Search works with tag filters too.'**
  String get searchMessagesDescription;

  /// Tutorial item title for creating new tags
  ///
  /// In en, this message translates to:
  /// **'Create New Tags'**
  String get createNewTags;

  /// Tutorial description for creating new tags
  ///
  /// In en, this message translates to:
  /// **'In the tag selection area, tap \"New Tag\" to create custom tags (max 15 characters, up to 10 tags).'**
  String get createNewTagsDescription;

  /// Tutorial item title for editing tags
  ///
  /// In en, this message translates to:
  /// **'Edit Tags'**
  String get editTags;

  /// Tutorial description for editing tags
  ///
  /// In en, this message translates to:
  /// **'Long-press any tag in the filter row or tag selection area to edit or delete it.'**
  String get editTagsDescription;

  /// Tutorial item title for deleting messages
  ///
  /// In en, this message translates to:
  /// **'Delete Messages'**
  String get deleteMessages;

  /// Tutorial description for deleting messages
  ///
  /// In en, this message translates to:
  /// **'Swipe left on any message to delete it. Tap Undo in the snackbar to restore it.'**
  String get deleteMessagesDescription;

  /// Tutorial item title for copying messages
  ///
  /// In en, this message translates to:
  /// **'Copy Messages'**
  String get copyMessages;

  /// Tutorial description for copying messages
  ///
  /// In en, this message translates to:
  /// **'Tap the copy icon on any message to copy its text to the clipboard.'**
  String get copyMessagesDescription;

  /// Tutorial item title for opening links
  ///
  /// In en, this message translates to:
  /// **'Open Links'**
  String get openLinks;

  /// Tutorial description for opening links
  ///
  /// In en, this message translates to:
  /// **'Long-press any message containing a link (https:// or http://) to open it in your browser.'**
  String get openLinksDescription;

  /// Tutorial item title for export and import
  ///
  /// In en, this message translates to:
  /// **'Export & Import'**
  String get exportImport;

  /// Tutorial description for export and import
  ///
  /// In en, this message translates to:
  /// **'Use the menu (⋮) in the top-right corner to export your data as CSV file or import from a CSV file.'**
  String get exportImportDescription;

  /// Tutorial item title for managing message tags
  ///
  /// In en, this message translates to:
  /// **'Manage Message Tags'**
  String get manageMessageTags;

  /// Tutorial description for managing message tags
  ///
  /// In en, this message translates to:
  /// **'Tap the \"more options\" icon (⋮) on any message to add or remove tags from it.'**
  String get manageMessageTagsDescription;

  /// Button text to dismiss tutorial
  ///
  /// In en, this message translates to:
  /// **'Got it!'**
  String get gotIt;

  /// Hint text for search input field
  ///
  /// In en, this message translates to:
  /// **'Search messages...'**
  String get searchMessagesHint;

  /// Menu item for help and tutorial
  ///
  /// In en, this message translates to:
  /// **'Help & Tutorial'**
  String get helpTutorial;

  /// Menu item for exporting data
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get exportData;

  /// Menu item for importing data
  ///
  /// In en, this message translates to:
  /// **'Import Data'**
  String get importData;

  /// Empty state message when there are no messages
  ///
  /// In en, this message translates to:
  /// **'No messages yet. Start typing!'**
  String get noMessagesYet;

  /// Empty state when filters or search return no results
  ///
  /// In en, this message translates to:
  /// **'No matching messages'**
  String get noMatchingMessages;

  /// SnackBar after deleting a message
  ///
  /// In en, this message translates to:
  /// **'Message deleted'**
  String get messageDeleted;

  /// Undo action label
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// Label for tag selection area
  ///
  /// In en, this message translates to:
  /// **'Select tags:'**
  String get selectTags;

  /// Button text to create a new tag
  ///
  /// In en, this message translates to:
  /// **'New Tag'**
  String get newTag;

  /// Button text to expand tag selection
  ///
  /// In en, this message translates to:
  /// **'Tag message'**
  String get tagMessage;

  /// Button text to collapse tag selection
  ///
  /// In en, this message translates to:
  /// **'Hide tags'**
  String get hideTags;

  /// Hint text for message input field
  ///
  /// In en, this message translates to:
  /// **'Type your message...'**
  String get typeYourMessage;

  /// Dialog title for managing tags on a message
  ///
  /// In en, this message translates to:
  /// **'Manage Tags'**
  String get manageTags;

  /// Button text to edit a message
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Button text to cancel an action
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Button text to save changes
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Button text to delete something
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Dialog title for editing a message
  ///
  /// In en, this message translates to:
  /// **'Edit Message'**
  String get editMessage;

  /// Hint text for editing message input
  ///
  /// In en, this message translates to:
  /// **'Edit your message...'**
  String get editYourMessage;

  /// Success message when message is updated
  ///
  /// In en, this message translates to:
  /// **'Message updated'**
  String get messageUpdated;

  /// Error message when trying to save empty message
  ///
  /// In en, this message translates to:
  /// **'Message cannot be empty'**
  String get messageCannotBeEmpty;

  /// Dialog title for creating a new tag
  ///
  /// In en, this message translates to:
  /// **'Create New Tag'**
  String get createNewTag;

  /// Hint text for tag name input
  ///
  /// In en, this message translates to:
  /// **'Enter tag name (max 15 characters)'**
  String get enterTagName;

  /// Error message when trying to create more than 10 tags
  ///
  /// In en, this message translates to:
  /// **'Maximum of 10 tags allowed'**
  String get maximumTagsAllowed;

  /// Button text to create something
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// Dialog title for editing a tag
  ///
  /// In en, this message translates to:
  /// **'Edit Tag'**
  String get editTag;

  /// Dialog title for deleting a tag
  ///
  /// In en, this message translates to:
  /// **'Delete Tag'**
  String get deleteTag;

  /// Confirmation message when deleting a tag
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{tag}\"? This will remove the tag from all messages.'**
  String deleteTagConfirmation(String tag);

  /// Success message when tag is deleted
  ///
  /// In en, this message translates to:
  /// **'Tag \"{tag}\" deleted'**
  String tagDeleted(String tag);

  /// Success message when message is copied
  ///
  /// In en, this message translates to:
  /// **'Message copied to clipboard'**
  String get messageCopiedToClipboard;

  /// Error message when URL cannot be opened
  ///
  /// In en, this message translates to:
  /// **'Could not open {url}'**
  String couldNotOpenUrl(String url);

  /// Error message when opening link fails
  ///
  /// In en, this message translates to:
  /// **'Error opening link: {error}'**
  String errorOpeningLink(String error);

  /// Label for today's date
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// Label for yesterday's date
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// Success message when data is exported
  ///
  /// In en, this message translates to:
  /// **'Data exported successfully!'**
  String get exportSuccess;

  /// Error message when export fails
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String exportFailed(String error);

  /// Dialog title for saving export file
  ///
  /// In en, this message translates to:
  /// **'Save {appName} Export'**
  String saveAppExport(String appName);

  /// Error message when CSV file is empty
  ///
  /// In en, this message translates to:
  /// **'CSV file is empty'**
  String get csvFileEmpty;

  /// Dialog title for importing data
  ///
  /// In en, this message translates to:
  /// **'Import Data'**
  String get importDataTitle;

  /// Confirmation message before importing data
  ///
  /// In en, this message translates to:
  /// **'This will replace all current messages and tags. Are you sure you want to continue?'**
  String get importDataConfirmation;

  /// Button text to import data
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get import;

  /// Warning message when more than 10 tags are imported
  ///
  /// In en, this message translates to:
  /// **'Only first 10 tags imported (maximum limit)'**
  String get onlyFirstTagsImported;

  /// Success message when data is imported
  ///
  /// In en, this message translates to:
  /// **'Data imported successfully! ({count} messages)'**
  String dataImportedSuccessfully(int count);

  /// Error message when import fails
  ///
  /// In en, this message translates to:
  /// **'Import failed: {error}'**
  String importFailed(String error);

  /// Tag name for showing all messages
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// Default tag name
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get work;

  /// Default tag name
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get personal;

  /// Default tag name
  ///
  /// In en, this message translates to:
  /// **'Ideas'**
  String get ideas;

  /// Default tag name
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get health;

  /// Default tag name
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get finance;

  /// Default tag name
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// Menu item for sharing IPFS link via QR code
  ///
  /// In en, this message translates to:
  /// **'Share via QR Code'**
  String get shareViaQrCode;

  /// Menu item for scanning QR code to import data from IPFS network
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get scanQrCode;

  /// Button text to close a dialog
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Dialog title for choosing theme color
  ///
  /// In en, this message translates to:
  /// **'Choose Theme Color'**
  String get chooseThemeColor;

  /// Button text for custom color picker
  ///
  /// In en, this message translates to:
  /// **'Custom Color'**
  String get customColor;

  /// Button text to apply changes
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// Label for brightness slider
  ///
  /// In en, this message translates to:
  /// **'Brightness:'**
  String get brightness;

  /// Error message when trying to share empty data
  ///
  /// In en, this message translates to:
  /// **'No data to share'**
  String get noDataToShare;

  /// Error message when QR code generation fails
  ///
  /// In en, this message translates to:
  /// **'Failed to generate QR code: {error}'**
  String failedToGenerateQrCode(String error);

  /// Error message when QR code import fails
  ///
  /// In en, this message translates to:
  /// **'Failed to import QR code data: {error}'**
  String failedToImportQrCodeData(String error);

  /// Display text showing IPFS hash in QR code dialog
  ///
  /// In en, this message translates to:
  /// **'IPFS Hash: {hash}\n\nScan this QR code to import data from IPFS network'**
  String ipfsHashDisplay(String hash);

  /// Instruction text for QR code scanning from IPFS
  ///
  /// In en, this message translates to:
  /// **'Scan QR code to import data from IPFS network'**
  String get scanQrCodeToImport;

  /// Error message when data is too large for QR code (deprecated - now always uses IPFS)
  ///
  /// In en, this message translates to:
  /// **'Data too large for QR code. Please use export/import instead.'**
  String get dataTooLargeForQrCode;

  /// Description for QR code sharing feature in tutorial
  ///
  /// In en, this message translates to:
  /// **'Share your data via IPFS link encoded in QR code. Others can scan the QR code to import your data from the IPFS network.'**
  String get shareViaQrCodeDescription;

  /// Description for QR code scanning feature in tutorial
  ///
  /// In en, this message translates to:
  /// **'Scan a QR code containing an IPFS link to import data from the IPFS network.'**
  String get scanQrCodeDescription;

  /// Tooltip for theme color button
  ///
  /// In en, this message translates to:
  /// **'Change theme color'**
  String get changeThemeColor;

  /// Button text for changing tag color
  ///
  /// In en, this message translates to:
  /// **'Change Tag Color'**
  String get changeTagColor;

  /// Tooltip for copy message button
  ///
  /// In en, this message translates to:
  /// **'Copy message'**
  String get copyMessage;

  /// Error message when camera fails
  ///
  /// In en, this message translates to:
  /// **'Camera error'**
  String get cameraError;

  /// Message asking user to grant camera permission
  ///
  /// In en, this message translates to:
  /// **'Please grant camera permission in Settings'**
  String get pleaseGrantCameraPermission;

  /// Title for drawing screen
  ///
  /// In en, this message translates to:
  /// **'Drawing'**
  String get drawing;

  /// Message when trying to save empty drawing
  ///
  /// In en, this message translates to:
  /// **'Drawing is empty'**
  String get drawingEmpty;

  /// Error message when drawing file cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'Drawing not found'**
  String get drawingNotFound;

  /// Button to clear drawing
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// Rich editor button tooltip for bold
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get formatBold;

  /// Rich editor button tooltip for italic
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get formatItalic;

  /// Option to pick photos from gallery
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get photos;

  /// Message when user denies or revoked photo library permission
  ///
  /// In en, this message translates to:
  /// **'Photo access denied. Please allow access in Settings.'**
  String get photoAccessDenied;

  /// Message when photo picker fails to open
  ///
  /// In en, this message translates to:
  /// **'Could not open photo picker'**
  String get photoPickerFailed;

  /// Tooltip and title for app icon change
  ///
  /// In en, this message translates to:
  /// **'Change app icon'**
  String get changeAppIcon;

  /// Dialog title to select which app icon to use
  ///
  /// In en, this message translates to:
  /// **'Choose app icon'**
  String get chooseAppIcon;

  /// Hint text in choose app icon dialog
  ///
  /// In en, this message translates to:
  /// **'Select which icon to use for the app on your home screen.'**
  String get chooseAppIconHint;

  /// Description for default app icon option
  ///
  /// In en, this message translates to:
  /// **'Original JotMsg icon'**
  String get appIconDefaultDesc;

  /// Description for alternate app icon option
  ///
  /// In en, this message translates to:
  /// **'Alternate style icon'**
  String get appIconAlternateDesc;

  /// Second alternate app icon option
  ///
  /// In en, this message translates to:
  /// **'Alternate 2'**
  String get appIconAlternate2;

  /// Description for second alternate app icon
  ///
  /// In en, this message translates to:
  /// **'Second alternate icon'**
  String get appIconAlternate2Desc;

  /// Message when device does not support alternate icons
  ///
  /// In en, this message translates to:
  /// **'App icon change is not supported on this device.'**
  String get appIconChangeNotSupported;

  /// Default app icon option
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get appIconDefault;

  /// Alternate app icon option
  ///
  /// In en, this message translates to:
  /// **'Alternate'**
  String get appIconAlternate;

  /// Snackbar when icon was changed
  ///
  /// In en, this message translates to:
  /// **'App icon changed.'**
  String get appIconChanged;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'it',
    'ja',
    'ko',
    'nl',
    'pl',
    'pt',
    'ru',
    'th',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'CN':
            return AppLocalizationsZhCn();
          case 'HK':
            return AppLocalizationsZhHk();
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
