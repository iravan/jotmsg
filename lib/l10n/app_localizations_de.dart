// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return 'Willkommen bei $appName!';
  }

  @override
  String get createMessages => 'Nachrichten erstellen';

  @override
  String get createMessagesDescription =>
      'Geben Sie Ihre Nachricht in das Eingabefeld unten ein und tippen Sie auf die Senden-Schaltfläche, um sie zu speichern.';

  @override
  String get tagMessages => 'Nachrichten markieren';

  @override
  String get tagMessagesDescription =>
      'Tippen Sie auf \"Nachricht markieren\" über dem Eingabefeld, um Ihren Nachrichten Tags zuzuweisen. Sie können mehrere Tags pro Nachricht auswählen.';

  @override
  String get filterByTags => 'Nach Tags filtern';

  @override
  String get filterByTagsDescription =>
      'Tippen Sie auf ein Tag oben, um Nachrichten zu filtern. Tippen Sie auf \"Alle\", um alle Nachrichten anzuzeigen.';

  @override
  String get searchMessages => 'Nachrichten suchen';

  @override
  String get searchMessagesDescription =>
      'Tippen Sie auf das Suchsymbol in der oberen rechten Ecke, um in Ihren Nachrichten zu suchen. Die Suche funktioniert auch mit Tag-Filtern.';

  @override
  String get createNewTags => 'Neue Tags erstellen';

  @override
  String get createNewTagsDescription =>
      'Tippen Sie im Tag-Auswahlbereich auf \"Neues Tag\", um benutzerdefinierte Tags zu erstellen (max. 15 Zeichen, bis zu 10 Tags).';

  @override
  String get editTags => 'Tags bearbeiten';

  @override
  String get editTagsDescription =>
      'Halten Sie ein Tag in der Filterzeile oder im Tag-Auswahlbereich gedrückt, um es zu bearbeiten oder zu löschen.';

  @override
  String get deleteMessages => 'Nachrichten löschen';

  @override
  String get deleteMessagesDescription =>
      'Wischen Sie auf einer Nachricht nach links, um sie zu löschen. Tippen Sie in der Snackbar auf Rückgängig, um sie wiederherzustellen.';

  @override
  String get copyMessages => 'Nachrichten kopieren';

  @override
  String get copyMessagesDescription =>
      'Tippen Sie auf das Kopiersymbol auf einer Nachricht, um ihren Text in die Zwischenablage zu kopieren.';

  @override
  String get openLinks => 'Links öffnen';

  @override
  String get openLinksDescription =>
      'Halten Sie eine Nachricht mit einem Link (https:// oder http://) gedrückt, um ihn in Ihrem Browser zu öffnen.';

  @override
  String get exportImport => 'Exportieren und Importieren';

  @override
  String get exportImportDescription =>
      'Verwenden Sie das Menü (⋮) in der oberen rechten Ecke, um Ihre Daten als CSV zu exportieren oder aus einer CSV-Datei zu importieren.';

  @override
  String get manageMessageTags => 'Nachrichten-Tags verwalten';

  @override
  String get manageMessageTagsDescription =>
      'Tippen Sie auf das Symbol \"Weitere Optionen\" (⋮) auf einer Nachricht, um Tags hinzuzufügen oder zu entfernen.';

  @override
  String get gotIt => 'Verstanden!';

  @override
  String get searchMessagesHint => 'Nachrichten suchen...';

  @override
  String get helpTutorial => 'Hilfe & Tutorial';

  @override
  String get exportData => 'Daten exportieren';

  @override
  String get importData => 'Daten importieren';

  @override
  String get noMessagesYet =>
      'Noch keine Nachrichten. Beginnen Sie mit dem Tippen!';

  @override
  String get noMatchingMessages => 'Keine passenden Nachrichten';

  @override
  String get messageDeleted => 'Nachricht gelöscht';

  @override
  String get undo => 'Rückgängig';

  @override
  String get selectTags => 'Tags auswählen:';

  @override
  String get newTag => 'Neues Tag';

  @override
  String get tagMessage => 'Nachricht markieren';

  @override
  String get hideTags => 'Tags ausblenden';

  @override
  String get typeYourMessage => 'Geben Sie Ihre Nachricht ein...';

  @override
  String get manageTags => 'Tags verwalten';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get delete => 'Löschen';

  @override
  String get editMessage => 'Nachricht bearbeiten';

  @override
  String get editYourMessage => 'Bearbeiten Sie Ihre Nachricht...';

  @override
  String get messageUpdated => 'Nachricht aktualisiert';

  @override
  String get messageCannotBeEmpty => 'Die Nachricht darf nicht leer sein';

  @override
  String get createNewTag => 'Neues Tag erstellen';

  @override
  String get enterTagName => 'Tag-Name eingeben (max. 15 Zeichen)';

  @override
  String get maximumTagsAllowed => 'Maximal 10 Tags erlaubt';

  @override
  String get create => 'Erstellen';

  @override
  String get editTag => 'Tag bearbeiten';

  @override
  String get deleteTag => 'Tag löschen';

  @override
  String deleteTagConfirmation(String tag) {
    return 'Möchten Sie \"$tag\" wirklich löschen? Dies entfernt das Tag von allen Nachrichten.';
  }

  @override
  String tagDeleted(String tag) {
    return 'Tag \"$tag\" gelöscht';
  }

  @override
  String get messageCopiedToClipboard =>
      'Nachricht in die Zwischenablage kopiert';

  @override
  String couldNotOpenUrl(String url) {
    return 'Konnte $url nicht öffnen';
  }

  @override
  String errorOpeningLink(String error) {
    return 'Fehler beim Öffnen des Links: $error';
  }

  @override
  String get today => 'Heute';

  @override
  String get yesterday => 'Gestern';

  @override
  String get exportSuccess => 'Daten erfolgreich exportiert!';

  @override
  String exportFailed(String error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String saveAppExport(String appName) {
    return '$appName Export speichern';
  }

  @override
  String get csvFileEmpty => 'CSV-Datei ist leer';

  @override
  String get importDataTitle => 'Daten importieren';

  @override
  String get importDataConfirmation =>
      'Dies ersetzt alle aktuellen Nachrichten und Tags. Möchten Sie fortfahren?';

  @override
  String get import => 'Importieren';

  @override
  String get onlyFirstTagsImported =>
      'Nur die ersten 10 Tags importiert (maximales Limit)';

  @override
  String dataImportedSuccessfully(int count) {
    return 'Daten erfolgreich importiert! ($count Nachrichten)';
  }

  @override
  String importFailed(String error) {
    return 'Import fehlgeschlagen: $error';
  }

  @override
  String get all => 'Alle';

  @override
  String get work => 'Arbeit';

  @override
  String get personal => 'Persönlich';

  @override
  String get ideas => 'Ideen';

  @override
  String get health => 'Gesundheit';

  @override
  String get finance => 'Finanzen';

  @override
  String get other => 'Sonstiges';

  @override
  String get shareViaQrCode => 'Via QR-Code teilen';

  @override
  String get scanQrCode => 'QR-Code scannen';

  @override
  String get close => 'Schließen';

  @override
  String get chooseThemeColor => 'Theme-Farbe wählen';

  @override
  String get customColor => 'Benutzerdefinierte Farbe';

  @override
  String get apply => 'Anwenden';

  @override
  String get brightness => 'Helligkeit:';

  @override
  String get noDataToShare => 'Keine Daten zum Teilen';

  @override
  String failedToGenerateQrCode(String error) {
    return 'QR-Code-Generierung fehlgeschlagen: $error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return 'QR-Code-Datenimport fehlgeschlagen: $error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'IPFS-Hash: $hash\n\nQR-Code scannen, um Daten zu importieren';
  }

  @override
  String get scanQrCodeToImport => 'QR-Code scannen, um Daten zu importieren';

  @override
  String get dataTooLargeForQrCode =>
      'Daten zu groß für QR-Code. Bitte verwenden Sie stattdessen Export/Import.';

  @override
  String get shareViaQrCodeDescription =>
      'Teilen Sie Ihre Daten über einen IPFS-Link, der im QR-Code codiert ist. Andere können den QR-Code scannen, um Ihre Daten aus dem IPFS-Netzwerk zu importieren.';

  @override
  String get scanQrCodeDescription =>
      'Scannen Sie einen QR-Code mit einem IPFS-Link, um Daten aus dem IPFS-Netzwerk zu importieren.';

  @override
  String get changeThemeColor => 'Theme-Farbe ändern';

  @override
  String get changeTagColor => 'Tag-Farbe ändern';

  @override
  String get copyMessage => 'Nachricht kopieren';

  @override
  String get cameraError => 'Kamera-Fehler';

  @override
  String get pleaseGrantCameraPermission =>
      'Bitte gewähren Sie die Kamera-Berechtigung in den Einstellungen';

  @override
  String get drawing => 'Zeichnung';

  @override
  String get drawingEmpty => 'Zeichnung ist leer';

  @override
  String get drawingNotFound => 'Zeichnung nicht gefunden';

  @override
  String get clear => 'Löschen';

  @override
  String get formatBold => 'Fett';

  @override
  String get formatItalic => 'Kursiv';

  @override
  String get photos => 'Fotos';

  @override
  String get photoAccessDenied =>
      'Zugriff auf Fotos verweigert. Bitte in Einstellungen erlauben.';

  @override
  String get photoPickerFailed => 'Foto-Auswahl konnte nicht geöffnet werden';

  @override
  String get changeAppIcon => 'App-Symbol ändern';

  @override
  String get chooseAppIcon => 'App-Symbol wählen';

  @override
  String get chooseAppIconHint =>
      'Wählen Sie, welches Symbol auf dem Startbildschirm angezeigt werden soll.';

  @override
  String get appIconDefaultDesc => 'Originales JotMsg-Symbol';

  @override
  String get appIconAlternateDesc => 'Alternatives Symbol';

  @override
  String get appIconAlternate2 => 'Alternativ 2';

  @override
  String get appIconAlternate2Desc => 'Zweites alternatives Symbol';

  @override
  String get appIconChangeNotSupported =>
      'App-Symbol ändern wird auf diesem Gerät nicht unterstützt.';

  @override
  String get appIconDefault => 'Standard';

  @override
  String get appIconAlternate => 'Alternativ';

  @override
  String get appIconChanged => 'App-Symbol geändert.';
}
