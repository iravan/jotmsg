// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return 'Witaj w $appName!';
  }

  @override
  String get createMessages => 'Utwórz Wiadomości';

  @override
  String get createMessagesDescription =>
      'Wpisz swoją wiadomość w polu wprowadzania na dole i naciśnij przycisk wysyłania, aby ją zapisać.';

  @override
  String get tagMessages => 'Oznacz Wiadomości';

  @override
  String get tagMessagesDescription =>
      'Naciśnij \"Oznacz wiadomość\" nad polem wprowadzania, aby przypisać tagi do swoich wiadomości. Możesz wybrać wiele tagów na wiadomość.';

  @override
  String get filterByTags => 'Filtruj według Tagów';

  @override
  String get filterByTagsDescription =>
      'Naciśnij dowolny tag u góry, aby filtrować wiadomości. Naciśnij \"Wszystkie\", aby zobaczyć wszystkie wiadomości.';

  @override
  String get searchMessages => 'Szukaj Wiadomości';

  @override
  String get searchMessagesDescription =>
      'Naciśnij ikonę wyszukiwania w prawym górnym rogu, aby przeszukiwać swoje wiadomości. Wyszukiwanie działa również z filtrami tagów.';

  @override
  String get createNewTags => 'Utwórz Nowe Tagi';

  @override
  String get createNewTagsDescription =>
      'W obszarze wyboru tagów naciśnij \"Nowy Tag\", aby utworzyć niestandardowe tagi (maksymalnie 15 znaków, do 10 tagów).';

  @override
  String get editTags => 'Edytuj Tagi';

  @override
  String get editTagsDescription =>
      'Przytrzymaj dowolny tag w rzędzie filtrów lub obszarze wyboru tagów, aby go edytować lub usunąć.';

  @override
  String get deleteMessages => 'Usuń Wiadomości';

  @override
  String get deleteMessagesDescription =>
      'Przesuń wiadomość w lewo, aby ją usunąć. Dotknij Cofnij na pasku, aby ją przywrócić.';

  @override
  String get copyMessages => 'Kopiuj Wiadomości';

  @override
  String get copyMessagesDescription =>
      'Naciśnij ikonę kopiowania na dowolnej wiadomości, aby skopiować jej tekst do schowka.';

  @override
  String get openLinks => 'Otwórz Linki';

  @override
  String get openLinksDescription =>
      'Przytrzymaj dowolną wiadomość zawierającą link (https:// lub http://), aby otworzyć ją w przeglądarce.';

  @override
  String get exportImport => 'Eksportuj i Importuj';

  @override
  String get exportImportDescription =>
      'Użyj menu (⋮) w prawym górnym rogu, aby wyeksportować swoje dane jako CSV lub zaimportować z pliku CSV.';

  @override
  String get manageMessageTags => 'Zarządzaj Tagami Wiadomości';

  @override
  String get manageMessageTagsDescription =>
      'Naciśnij ikonę \"więcej opcji\" (⋮) na dowolnej wiadomości, aby dodać lub usunąć tagi.';

  @override
  String get gotIt => 'Rozumiem!';

  @override
  String get searchMessagesHint => 'Szukaj wiadomości...';

  @override
  String get helpTutorial => 'Pomoc i Samouczek';

  @override
  String get exportData => 'Eksportuj Dane';

  @override
  String get importData => 'Importuj Dane';

  @override
  String get noMessagesYet => 'Brak wiadomości. Zacznij pisać!';

  @override
  String get noMatchingMessages => 'Brak pasujących wiadomości';

  @override
  String get messageDeleted => 'Wiadomość usunięta';

  @override
  String get undo => 'Cofnij';

  @override
  String get selectTags => 'Wybierz tagi:';

  @override
  String get newTag => 'Nowy Tag';

  @override
  String get tagMessage => 'Oznacz wiadomość';

  @override
  String get hideTags => 'Ukryj tagi';

  @override
  String get typeYourMessage => 'Wpisz swoją wiadomość...';

  @override
  String get manageTags => 'Zarządzaj Tagami';

  @override
  String get edit => 'Edytuj';

  @override
  String get cancel => 'Anuluj';

  @override
  String get save => 'Zapisz';

  @override
  String get delete => 'Usuń';

  @override
  String get editMessage => 'Edytuj Wiadomość';

  @override
  String get editYourMessage => 'Edytuj swoją wiadomość...';

  @override
  String get messageUpdated => 'Wiadomość zaktualizowana';

  @override
  String get messageCannotBeEmpty => 'Wiadomość nie może być pusta';

  @override
  String get createNewTag => 'Utwórz Nowy Tag';

  @override
  String get enterTagName => 'Wprowadź nazwę tagu (maksymalnie 15 znaków)';

  @override
  String get maximumTagsAllowed => 'Maksymalnie 10 tagów dozwolonych';

  @override
  String get create => 'Utwórz';

  @override
  String get editTag => 'Edytuj Tag';

  @override
  String get deleteTag => 'Usuń Tag';

  @override
  String deleteTagConfirmation(String tag) {
    return 'Czy na pewno chcesz usunąć \"$tag\"? Spowoduje to usunięcie tagu ze wszystkich wiadomości.';
  }

  @override
  String tagDeleted(String tag) {
    return 'Tag \"$tag\" usunięty';
  }

  @override
  String get messageCopiedToClipboard => 'Wiadomość skopiowana do schowka';

  @override
  String couldNotOpenUrl(String url) {
    return 'Nie można otworzyć $url';
  }

  @override
  String errorOpeningLink(String error) {
    return 'Błąd podczas otwierania linku: $error';
  }

  @override
  String get today => 'Dzisiaj';

  @override
  String get yesterday => 'Wczoraj';

  @override
  String get exportSuccess => 'Dane pomyślnie wyeksportowane!';

  @override
  String exportFailed(String error) {
    return 'Eksport nie powiódł się: $error';
  }

  @override
  String saveAppExport(String appName) {
    return 'Zapisz Eksport $appName';
  }

  @override
  String get csvFileEmpty => 'Plik CSV jest pusty';

  @override
  String get importDataTitle => 'Importuj Dane';

  @override
  String get importDataConfirmation =>
      'Spowoduje to zastąpienie wszystkich bieżących wiadomości i tagów. Czy na pewno chcesz kontynuować?';

  @override
  String get import => 'Importuj';

  @override
  String get onlyFirstTagsImported =>
      'Zaimportowano tylko pierwsze 10 tagów (maksymalny limit)';

  @override
  String dataImportedSuccessfully(int count) {
    return 'Dane pomyślnie zaimportowane! ($count wiadomości)';
  }

  @override
  String importFailed(String error) {
    return 'Import nie powiódł się: $error';
  }

  @override
  String get all => 'Wszystkie';

  @override
  String get work => 'Praca';

  @override
  String get personal => 'Osobiste';

  @override
  String get ideas => 'Pomysły';

  @override
  String get health => 'Zdrowie';

  @override
  String get finance => 'Finanse';

  @override
  String get other => 'Inne';

  @override
  String get shareViaQrCode => 'Udostępnij przez kod QR';

  @override
  String get scanQrCode => 'Skanuj kod QR';

  @override
  String get close => 'Zamknij';

  @override
  String get chooseThemeColor => 'Wybierz kolor motywu';

  @override
  String get customColor => 'Niestandardowy kolor';

  @override
  String get apply => 'Zastosuj';

  @override
  String get brightness => 'Jasność:';

  @override
  String get noDataToShare => 'Brak danych do udostępnienia';

  @override
  String failedToGenerateQrCode(String error) {
    return 'Nie udało się wygenerować kodu QR: $error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return 'Nie udało się zaimportować danych kodu QR: $error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'Hash IPFS: $hash\n\nSkanuj kod QR, aby zaimportować dane';
  }

  @override
  String get scanQrCodeToImport => 'Skanuj kod QR, aby zaimportować dane';

  @override
  String get dataTooLargeForQrCode =>
      'Dane zbyt duże dla kodu QR. Proszę użyć eksportu/importu zamiast tego.';

  @override
  String get shareViaQrCodeDescription =>
      'Udostępnij swoje dane poprzez link IPFS zakodowany w kodzie QR. Inni mogą zeskanować kod QR, aby zaimportować Twoje dane z sieci IPFS.';

  @override
  String get scanQrCodeDescription =>
      'Zeskanuj kod QR zawierający link IPFS, aby zaimportować dane z sieci IPFS.';

  @override
  String get changeThemeColor => 'Zmień kolor motywu';

  @override
  String get changeTagColor => 'Zmień kolor tagu';

  @override
  String get copyMessage => 'Kopiuj wiadomość';

  @override
  String get cameraError => 'Błąd kamery';

  @override
  String get pleaseGrantCameraPermission =>
      'Proszę przyznać uprawnienia do kamery w Ustawieniach';

  @override
  String get drawing => 'Rysunek';

  @override
  String get drawingEmpty => 'Rysunek jest pusty';

  @override
  String get drawingNotFound => 'Nie znaleziono rysunku';

  @override
  String get clear => 'Wyczyść';

  @override
  String get formatBold => 'Pogrubienie';

  @override
  String get formatItalic => 'Kursywa';

  @override
  String get photos => 'Zdjęcia';

  @override
  String get photoAccessDenied =>
      'Odmowa dostępu do zdjęć. Zezwól w Ustawieniach.';

  @override
  String get photoPickerFailed => 'Nie można otworzyć wyboru zdjęć';

  @override
  String get changeAppIcon => 'Zmień ikonę aplikacji';

  @override
  String get chooseAppIcon => 'Wybierz ikonę aplikacji';

  @override
  String get chooseAppIconHint =>
      'Wybierz ikonę wyświetlaną na ekranie głównym.';

  @override
  String get appIconDefaultDesc => 'Oryginalna ikona JotMsg';

  @override
  String get appIconAlternateDesc => 'Ikona w stylu alternatywnym';

  @override
  String get appIconAlternate2 => 'Alternatywna 2';

  @override
  String get appIconAlternate2Desc => 'Druga ikona alternatywna';

  @override
  String get appIconChangeNotSupported =>
      'Zmiana ikony nie jest obsługiwana na tym urządzeniu.';

  @override
  String get appIconDefault => 'Domyślna';

  @override
  String get appIconAlternate => 'Alternatywna';

  @override
  String get appIconChanged => 'Ikonę aplikacji zmieniono.';
}
