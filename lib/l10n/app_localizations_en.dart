// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return 'Welcome to $appName!';
  }

  @override
  String get createMessages => 'Create Messages';

  @override
  String get createMessagesDescription =>
      'Type your message in the input box at the bottom and tap the send button to save it.';

  @override
  String get tagMessages => 'Tag Messages';

  @override
  String get tagMessagesDescription =>
      'Tap \"Tag message\" above the input box to assign tags to your messages. You can select multiple tags per message.';

  @override
  String get filterByTags => 'Filter by Tags';

  @override
  String get filterByTagsDescription =>
      'Tap any tag at the top to filter messages. Tap \"All\" to see all messages.';

  @override
  String get searchMessages => 'Search Messages';

  @override
  String get searchMessagesDescription =>
      'Tap the search icon in the top-right corner to search through your messages. Search works with tag filters too.';

  @override
  String get createNewTags => 'Create New Tags';

  @override
  String get createNewTagsDescription =>
      'In the tag selection area, tap \"New Tag\" to create custom tags (max 15 characters, up to 10 tags).';

  @override
  String get editTags => 'Edit Tags';

  @override
  String get editTagsDescription =>
      'Long-press any tag in the filter row or tag selection area to edit or delete it.';

  @override
  String get deleteMessages => 'Delete Messages';

  @override
  String get deleteMessagesDescription =>
      'Swipe left on any message to delete it. Tap Undo in the snackbar to restore it.';

  @override
  String get copyMessages => 'Copy Messages';

  @override
  String get copyMessagesDescription =>
      'Tap the copy icon on any message to copy its text to the clipboard.';

  @override
  String get openLinks => 'Open Links';

  @override
  String get openLinksDescription =>
      'Long-press any message containing a link (https:// or http://) to open it in your browser.';

  @override
  String get exportImport => 'Export & Import';

  @override
  String get exportImportDescription =>
      'Use the menu (⋮) in the top-right corner to export your data as CSV file or import from a CSV file.';

  @override
  String get manageMessageTags => 'Manage Message Tags';

  @override
  String get manageMessageTagsDescription =>
      'Tap the \"more options\" icon (⋮) on any message to add or remove tags from it.';

  @override
  String get gotIt => 'Got it!';

  @override
  String get searchMessagesHint => 'Search messages...';

  @override
  String get helpTutorial => 'Help & Tutorial';

  @override
  String get exportData => 'Export Data';

  @override
  String get importData => 'Import Data';

  @override
  String get noMessagesYet => 'No messages yet. Start typing!';

  @override
  String get noMatchingMessages => 'No matching messages';

  @override
  String get messageDeleted => 'Message deleted';

  @override
  String get undo => 'Undo';

  @override
  String get selectTags => 'Select tags:';

  @override
  String get newTag => 'New Tag';

  @override
  String get tagMessage => 'Tag message';

  @override
  String get hideTags => 'Hide tags';

  @override
  String get typeYourMessage => 'Type your message...';

  @override
  String get manageTags => 'Manage Tags';

  @override
  String get edit => 'Edit';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get editMessage => 'Edit Message';

  @override
  String get editYourMessage => 'Edit your message...';

  @override
  String get messageUpdated => 'Message updated';

  @override
  String get messageCannotBeEmpty => 'Message cannot be empty';

  @override
  String get createNewTag => 'Create New Tag';

  @override
  String get enterTagName => 'Enter tag name (max 15 characters)';

  @override
  String get maximumTagsAllowed => 'Maximum of 10 tags allowed';

  @override
  String get create => 'Create';

  @override
  String get editTag => 'Edit Tag';

  @override
  String get deleteTag => 'Delete Tag';

  @override
  String deleteTagConfirmation(String tag) {
    return 'Are you sure you want to delete \"$tag\"? This will remove the tag from all messages.';
  }

  @override
  String tagDeleted(String tag) {
    return 'Tag \"$tag\" deleted';
  }

  @override
  String get messageCopiedToClipboard => 'Message copied to clipboard';

  @override
  String couldNotOpenUrl(String url) {
    return 'Could not open $url';
  }

  @override
  String errorOpeningLink(String error) {
    return 'Error opening link: $error';
  }

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get exportSuccess => 'Data exported successfully!';

  @override
  String exportFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String saveAppExport(String appName) {
    return 'Save $appName Export';
  }

  @override
  String get csvFileEmpty => 'CSV file is empty';

  @override
  String get importDataTitle => 'Import Data';

  @override
  String get importDataConfirmation =>
      'This will replace all current messages and tags. Are you sure you want to continue?';

  @override
  String get import => 'Import';

  @override
  String get onlyFirstTagsImported =>
      'Only first 10 tags imported (maximum limit)';

  @override
  String dataImportedSuccessfully(int count) {
    return 'Data imported successfully! ($count messages)';
  }

  @override
  String importFailed(String error) {
    return 'Import failed: $error';
  }

  @override
  String get all => 'All';

  @override
  String get work => 'Work';

  @override
  String get personal => 'Personal';

  @override
  String get ideas => 'Ideas';

  @override
  String get health => 'Health';

  @override
  String get finance => 'Finance';

  @override
  String get other => 'Other';

  @override
  String get shareViaQrCode => 'Share via QR Code';

  @override
  String get scanQrCode => 'Scan QR Code';

  @override
  String get close => 'Close';

  @override
  String get chooseThemeColor => 'Choose Theme Color';

  @override
  String get customColor => 'Custom Color';

  @override
  String get apply => 'Apply';

  @override
  String get brightness => 'Brightness:';

  @override
  String get noDataToShare => 'No data to share';

  @override
  String failedToGenerateQrCode(String error) {
    return 'Failed to generate QR code: $error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return 'Failed to import QR code data: $error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'IPFS Hash: $hash\n\nScan this QR code to import data from IPFS network';
  }

  @override
  String get scanQrCodeToImport =>
      'Scan QR code to import data from IPFS network';

  @override
  String get dataTooLargeForQrCode =>
      'Data too large for QR code. Please use export/import instead.';

  @override
  String get shareViaQrCodeDescription =>
      'Share your data via IPFS link encoded in QR code. Others can scan the QR code to import your data from the IPFS network.';

  @override
  String get scanQrCodeDescription =>
      'Scan a QR code containing an IPFS link to import data from the IPFS network.';

  @override
  String get changeThemeColor => 'Change theme color';

  @override
  String get changeTagColor => 'Change Tag Color';

  @override
  String get copyMessage => 'Copy message';

  @override
  String get cameraError => 'Camera error';

  @override
  String get pleaseGrantCameraPermission =>
      'Please grant camera permission in Settings';

  @override
  String get drawing => 'Drawing';

  @override
  String get drawingEmpty => 'Drawing is empty';

  @override
  String get drawingNotFound => 'Drawing not found';

  @override
  String get clear => 'Clear';

  @override
  String get formatBold => 'Bold';

  @override
  String get formatItalic => 'Italic';

  @override
  String get photos => 'Photos';

  @override
  String get photoAccessDenied =>
      'Photo access denied. Please allow access in Settings.';

  @override
  String get photoPickerFailed => 'Could not open photo picker';

  @override
  String get changeAppIcon => 'Change app icon';

  @override
  String get chooseAppIcon => 'Choose app icon';

  @override
  String get chooseAppIconHint =>
      'Select which icon to use for the app on your home screen.';

  @override
  String get appIconDefaultDesc => 'Original JotMsg icon';

  @override
  String get appIconAlternateDesc => 'Alternate style icon';

  @override
  String get appIconAlternate2 => 'Alternate 2';

  @override
  String get appIconAlternate2Desc => 'Second alternate icon';

  @override
  String get appIconChangeNotSupported =>
      'App icon change is not supported on this device.';

  @override
  String get appIconDefault => 'Default';

  @override
  String get appIconAlternate => 'Alternate';

  @override
  String get appIconChanged => 'App icon changed.';
}
