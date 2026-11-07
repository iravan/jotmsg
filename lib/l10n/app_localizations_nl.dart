// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return 'Welkom bij $appName!';
  }

  @override
  String get createMessages => 'Berichten Maken';

  @override
  String get createMessagesDescription =>
      'Typ uw bericht in het invoervak onderaan en tik op de verzendknop om het op te slaan.';

  @override
  String get tagMessages => 'Berichten Taggen';

  @override
  String get tagMessagesDescription =>
      'Tik op \"Bericht taggen\" boven het invoervak om tags aan uw berichten toe te wijzen. U kunt meerdere tags per bericht selecteren.';

  @override
  String get filterByTags => 'Filteren op Tags';

  @override
  String get filterByTagsDescription =>
      'Tik op een tag bovenaan om berichten te filteren. Tik op \"Alles\" om alle berichten te zien.';

  @override
  String get searchMessages => 'Berichten Zoeken';

  @override
  String get searchMessagesDescription =>
      'Tik op het zoekpictogram in de rechterbovenhoek om door uw berichten te zoeken. Zoeken werkt ook met tagfilters.';

  @override
  String get createNewTags => 'Nieuwe Tags Maken';

  @override
  String get createNewTagsDescription =>
      'Tik in het tagselectiegebied op \"Nieuwe Tag\" om aangepaste tags te maken (maximaal 15 tekens, tot 10 tags).';

  @override
  String get editTags => 'Tags Bewerken';

  @override
  String get editTagsDescription =>
      'Houd een tag in de filterrij of het tagselectiegebied ingedrukt om deze te bewerken of te verwijderen.';

  @override
  String get deleteMessages => 'Berichten Verwijderen';

  @override
  String get deleteMessagesDescription =>
      'Veeg naar links op een bericht om het te verwijderen. Tik op Ongedaan maken in de snackbar om het te herstellen.';

  @override
  String get copyMessages => 'Berichten Kopiëren';

  @override
  String get copyMessagesDescription =>
      'Tik op het kopieerpictogram op een bericht om de tekst naar het klembord te kopiëren.';

  @override
  String get openLinks => 'Links Openen';

  @override
  String get openLinksDescription =>
      'Houd een bericht met een link (https:// of http://) ingedrukt om het in uw browser te openen.';

  @override
  String get exportImport => 'Exporteren en Importeren';

  @override
  String get exportImportDescription =>
      'Gebruik het menu (⋮) in de rechterbovenhoek om uw gegevens als CSV te exporteren of uit een CSV-bestand te importeren.';

  @override
  String get manageMessageTags => 'Berichttags Beheren';

  @override
  String get manageMessageTagsDescription =>
      'Tik op het pictogram \"meer opties\" (⋮) op een bericht om tags toe te voegen of te verwijderen.';

  @override
  String get gotIt => 'Begrepen!';

  @override
  String get searchMessagesHint => 'Berichten zoeken...';

  @override
  String get helpTutorial => 'Help en Tutorial';

  @override
  String get exportData => 'Gegevens Exporteren';

  @override
  String get importData => 'Gegevens Importeren';

  @override
  String get noMessagesYet => 'Nog geen berichten. Begin met typen!';

  @override
  String get noMatchingMessages => 'Geen overeenkomende berichten';

  @override
  String get messageDeleted => 'Bericht verwijderd';

  @override
  String get undo => 'Ongedaan maken';

  @override
  String get selectTags => 'Tags selecteren:';

  @override
  String get newTag => 'Nieuwe Tag';

  @override
  String get tagMessage => 'Bericht taggen';

  @override
  String get hideTags => 'Tags verbergen';

  @override
  String get typeYourMessage => 'Typ uw bericht...';

  @override
  String get manageTags => 'Tags Beheren';

  @override
  String get edit => 'Bewerken';

  @override
  String get cancel => 'Annuleren';

  @override
  String get save => 'Opslaan';

  @override
  String get delete => 'Verwijderen';

  @override
  String get editMessage => 'Bericht Bewerken';

  @override
  String get editYourMessage => 'Bewerk uw bericht...';

  @override
  String get messageUpdated => 'Bericht bijgewerkt';

  @override
  String get messageCannotBeEmpty => 'Het bericht mag niet leeg zijn';

  @override
  String get createNewTag => 'Nieuwe Tag Maken';

  @override
  String get enterTagName => 'Voer tagnaam in (maximaal 15 tekens)';

  @override
  String get maximumTagsAllowed => 'Maximaal 10 tags toegestaan';

  @override
  String get create => 'Maken';

  @override
  String get editTag => 'Tag Bewerken';

  @override
  String get deleteTag => 'Tag Verwijderen';

  @override
  String deleteTagConfirmation(String tag) {
    return 'Weet u zeker dat u \"$tag\" wilt verwijderen? Dit verwijdert de tag van alle berichten.';
  }

  @override
  String tagDeleted(String tag) {
    return 'Tag \"$tag\" verwijderd';
  }

  @override
  String get messageCopiedToClipboard => 'Bericht gekopieerd naar klembord';

  @override
  String couldNotOpenUrl(String url) {
    return 'Kon $url niet openen';
  }

  @override
  String errorOpeningLink(String error) {
    return 'Fout bij openen van link: $error';
  }

  @override
  String get today => 'Vandaag';

  @override
  String get yesterday => 'Gisteren';

  @override
  String get exportSuccess => 'Gegevens succesvol geëxporteerd!';

  @override
  String exportFailed(String error) {
    return 'Exporteren mislukt: $error';
  }

  @override
  String saveAppExport(String appName) {
    return '$appName Export Opslaan';
  }

  @override
  String get csvFileEmpty => 'CSV-bestand is leeg';

  @override
  String get importDataTitle => 'Gegevens Importeren';

  @override
  String get importDataConfirmation =>
      'Dit vervangt alle huidige berichten en tags. Weet u zeker dat u wilt doorgaan?';

  @override
  String get import => 'Importeren';

  @override
  String get onlyFirstTagsImported =>
      'Alleen eerste 10 tags geïmporteerd (maximale limiet)';

  @override
  String dataImportedSuccessfully(int count) {
    return 'Gegevens succesvol geïmporteerd! ($count berichten)';
  }

  @override
  String importFailed(String error) {
    return 'Importeren mislukt: $error';
  }

  @override
  String get all => 'Alles';

  @override
  String get work => 'Werk';

  @override
  String get personal => 'Persoonlijk';

  @override
  String get ideas => 'Ideeën';

  @override
  String get health => 'Gezondheid';

  @override
  String get finance => 'Financiën';

  @override
  String get other => 'Anders';

  @override
  String get shareViaQrCode => 'Delen via QR-code';

  @override
  String get scanQrCode => 'QR-code scannen';

  @override
  String get close => 'Sluiten';

  @override
  String get chooseThemeColor => 'Themakleur kiezen';

  @override
  String get customColor => 'Aangepaste kleur';

  @override
  String get apply => 'Toepassen';

  @override
  String get brightness => 'Helderheid:';

  @override
  String get noDataToShare => 'Geen gegevens om te delen';

  @override
  String failedToGenerateQrCode(String error) {
    return 'QR-code genereren mislukt: $error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return 'QR-code gegevens importeren mislukt: $error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'IPFS-hash: $hash\n\nScan QR-code om gegevens te importeren';
  }

  @override
  String get scanQrCodeToImport => 'Scan QR-code om gegevens te importeren';

  @override
  String get dataTooLargeForQrCode =>
      'Gegevens te groot voor QR-code. Gebruik in plaats daarvan exporteren/importeren.';

  @override
  String get shareViaQrCodeDescription =>
      'Deel uw gegevens via een IPFS-link gecodeerd in QR-code. Anderen kunnen de QR-code scannen om uw gegevens uit het IPFS-netwerk te importeren.';

  @override
  String get scanQrCodeDescription =>
      'Scan een QR-code met een IPFS-link om gegevens uit het IPFS-netwerk te importeren.';

  @override
  String get changeThemeColor => 'Themakleur wijzigen';

  @override
  String get changeTagColor => 'Tagkleur wijzigen';

  @override
  String get copyMessage => 'Bericht kopiëren';

  @override
  String get cameraError => 'Camerafout';

  @override
  String get pleaseGrantCameraPermission =>
      'Verleen alstublieft cameratoegang in Instellingen';

  @override
  String get drawing => 'Tekening';

  @override
  String get drawingEmpty => 'Tekening is leeg';

  @override
  String get drawingNotFound => 'Tekening niet gevonden';

  @override
  String get clear => 'Wissen';

  @override
  String get formatBold => 'Vet';

  @override
  String get formatItalic => 'Cursief';

  @override
  String get photos => 'Foto\'s';

  @override
  String get photoAccessDenied =>
      'Toegang tot foto\'s geweigerd. Sta toe in Instellingen.';

  @override
  String get photoPickerFailed => 'Fotokiezer kon niet worden geopend';

  @override
  String get changeAppIcon => 'App-pictogram wijzigen';

  @override
  String get chooseAppIcon => 'App-pictogram kiezen';

  @override
  String get chooseAppIconHint =>
      'Kies welk pictogram op je startscherm wordt getoond.';

  @override
  String get appIconDefaultDesc => 'Origineel JotMsg-pictogram';

  @override
  String get appIconAlternateDesc => 'Alternatief stijl pictogram';

  @override
  String get appIconAlternate2 => 'Alternatief 2';

  @override
  String get appIconAlternate2Desc => 'Tweede alternatief pictogram';

  @override
  String get appIconChangeNotSupported =>
      'Het wijzigen van het app-pictogram wordt op dit apparaat niet ondersteund.';

  @override
  String get appIconDefault => 'Standaard';

  @override
  String get appIconAlternate => 'Alternatief';

  @override
  String get appIconChanged => 'App-pictogram gewijzigd.';
}
