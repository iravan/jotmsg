// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return 'Benvenuto in $appName!';
  }

  @override
  String get createMessages => 'Crea Messaggi';

  @override
  String get createMessagesDescription =>
      'Digita il tuo messaggio nella casella di input in basso e tocca il pulsante di invio per salvarlo.';

  @override
  String get tagMessages => 'Etichetta Messaggi';

  @override
  String get tagMessagesDescription =>
      'Tocca \"Etichetta messaggio\" sopra la casella di input per assegnare etichette ai tuoi messaggi. Puoi selezionare più etichette per messaggio.';

  @override
  String get filterByTags => 'Filtra per Etichette';

  @override
  String get filterByTagsDescription =>
      'Tocca qualsiasi etichetta in alto per filtrare i messaggi. Tocca \"Tutti\" per vedere tutti i messaggi.';

  @override
  String get searchMessages => 'Cerca Messaggi';

  @override
  String get searchMessagesDescription =>
      'Tocca l\'icona di ricerca nell\'angolo in alto a destra per cercare nei tuoi messaggi. La ricerca funziona anche con i filtri delle etichette.';

  @override
  String get createNewTags => 'Crea Nuove Etichette';

  @override
  String get createNewTagsDescription =>
      'Nell\'area di selezione delle etichette, tocca \"Nuova Etichetta\" per creare etichette personalizzate (massimo 15 caratteri, fino a 10 etichette).';

  @override
  String get editTags => 'Modifica Etichette';

  @override
  String get editTagsDescription =>
      'Tieni premuta qualsiasi etichetta nella riga dei filtri o nell\'area di selezione delle etichette per modificarla o eliminarla.';

  @override
  String get deleteMessages => 'Elimina Messaggi';

  @override
  String get deleteMessagesDescription =>
      'Scorri verso sinistra su un messaggio per eliminarlo. Tocca Annulla nel banner per ripristinarlo.';

  @override
  String get copyMessages => 'Copia Messaggi';

  @override
  String get copyMessagesDescription =>
      'Tocca l\'icona di copia su qualsiasi messaggio per copiare il suo testo negli appunti.';

  @override
  String get openLinks => 'Apri Link';

  @override
  String get openLinksDescription =>
      'Tieni premuto qualsiasi messaggio contenente un link (https:// o http://) per aprirlo nel tuo browser.';

  @override
  String get exportImport => 'Esporta e Importa';

  @override
  String get exportImportDescription =>
      'Usa il menu (⋮) nell\'angolo in alto a destra per esportare i tuoi dati come CSV o importare da un file CSV.';

  @override
  String get manageMessageTags => 'Gestisci Etichette Messaggi';

  @override
  String get manageMessageTagsDescription =>
      'Tocca l\'icona \"altre opzioni\" (⋮) su qualsiasi messaggio per aggiungere o rimuovere etichette.';

  @override
  String get gotIt => 'Capito!';

  @override
  String get searchMessagesHint => 'Cerca messaggi...';

  @override
  String get helpTutorial => 'Aiuto e Tutorial';

  @override
  String get exportData => 'Esporta Dati';

  @override
  String get importData => 'Importa Dati';

  @override
  String get noMessagesYet => 'Nessun messaggio ancora. Inizia a digitare!';

  @override
  String get noMatchingMessages => 'Nessun messaggio corrispondente';

  @override
  String get messageDeleted => 'Messaggio eliminato';

  @override
  String get undo => 'Annulla';

  @override
  String get selectTags => 'Seleziona etichette:';

  @override
  String get newTag => 'Nuova Etichetta';

  @override
  String get tagMessage => 'Etichetta messaggio';

  @override
  String get hideTags => 'Nascondi etichette';

  @override
  String get typeYourMessage => 'Digita il tuo messaggio...';

  @override
  String get manageTags => 'Gestisci Etichette';

  @override
  String get edit => 'Modifica';

  @override
  String get cancel => 'Annulla';

  @override
  String get save => 'Salva';

  @override
  String get delete => 'Elimina';

  @override
  String get editMessage => 'Modifica Messaggio';

  @override
  String get editYourMessage => 'Modifica il tuo messaggio...';

  @override
  String get messageUpdated => 'Messaggio aggiornato';

  @override
  String get messageCannotBeEmpty => 'Il messaggio non può essere vuoto';

  @override
  String get createNewTag => 'Crea Nuova Etichetta';

  @override
  String get enterTagName =>
      'Inserisci il nome dell\'etichetta (massimo 15 caratteri)';

  @override
  String get maximumTagsAllowed => 'Massimo di 10 etichette consentite';

  @override
  String get create => 'Crea';

  @override
  String get editTag => 'Modifica Etichetta';

  @override
  String get deleteTag => 'Elimina Etichetta';

  @override
  String deleteTagConfirmation(String tag) {
    return 'Sei sicuro di voler eliminare \"$tag\"? Questo rimuoverà l\'etichetta da tutti i messaggi.';
  }

  @override
  String tagDeleted(String tag) {
    return 'Etichetta \"$tag\" eliminata';
  }

  @override
  String get messageCopiedToClipboard => 'Messaggio copiato negli appunti';

  @override
  String couldNotOpenUrl(String url) {
    return 'Impossibile aprire $url';
  }

  @override
  String errorOpeningLink(String error) {
    return 'Errore nell\'apertura del link: $error';
  }

  @override
  String get today => 'Oggi';

  @override
  String get yesterday => 'Ieri';

  @override
  String get exportSuccess => 'Dati esportati con successo!';

  @override
  String exportFailed(String error) {
    return 'Esportazione fallita: $error';
  }

  @override
  String saveAppExport(String appName) {
    return 'Salva Esportazione $appName';
  }

  @override
  String get csvFileEmpty => 'Il file CSV è vuoto';

  @override
  String get importDataTitle => 'Importa Dati';

  @override
  String get importDataConfirmation =>
      'Questo sostituirà tutti i messaggi e le etichette attuali. Sei sicuro di voler continuare?';

  @override
  String get import => 'Importa';

  @override
  String get onlyFirstTagsImported =>
      'Solo le prime 10 etichette importate (limite massimo)';

  @override
  String dataImportedSuccessfully(int count) {
    return 'Dati importati con successo! ($count messaggi)';
  }

  @override
  String importFailed(String error) {
    return 'Importazione fallita: $error';
  }

  @override
  String get all => 'Tutti';

  @override
  String get work => 'Lavoro';

  @override
  String get personal => 'Personale';

  @override
  String get ideas => 'Idee';

  @override
  String get health => 'Salute';

  @override
  String get finance => 'Finanze';

  @override
  String get other => 'Altro';

  @override
  String get shareViaQrCode => 'Condividi tramite QR Code';

  @override
  String get scanQrCode => 'Scansiona QR Code';

  @override
  String get close => 'Chiudi';

  @override
  String get chooseThemeColor => 'Scegli Colore Tema';

  @override
  String get customColor => 'Colore Personalizzato';

  @override
  String get apply => 'Applica';

  @override
  String get brightness => 'Luminosità:';

  @override
  String get noDataToShare => 'Nessun dato da condividere';

  @override
  String failedToGenerateQrCode(String error) {
    return 'Generazione QR Code fallita: $error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return 'Importazione dati QR Code fallita: $error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'Hash IPFS: $hash\n\nScansiona il QR Code per importare i dati';
  }

  @override
  String get scanQrCodeToImport => 'Scansiona il QR Code per importare i dati';

  @override
  String get dataTooLargeForQrCode =>
      'Dati troppo grandi per il QR Code. Si prega di utilizzare esporta/importa invece.';

  @override
  String get shareViaQrCodeDescription =>
      'Condividi i tuoi dati tramite un link IPFS codificato nel QR Code. Altri possono scansionare il QR Code per importare i tuoi dati dalla rete IPFS.';

  @override
  String get scanQrCodeDescription =>
      'Scansiona un QR Code contenente un link IPFS per importare dati dalla rete IPFS.';

  @override
  String get changeThemeColor => 'Cambia colore tema';

  @override
  String get changeTagColor => 'Cambia colore tag';

  @override
  String get copyMessage => 'Copia messaggio';

  @override
  String get cameraError => 'Errore fotocamera';

  @override
  String get pleaseGrantCameraPermission =>
      'Si prega di concedere l\'autorizzazione della fotocamera nelle Impostazioni';

  @override
  String get drawing => 'Disegno';

  @override
  String get drawingEmpty => 'Il disegno è vuoto';

  @override
  String get drawingNotFound => 'Disegno non trovato';

  @override
  String get clear => 'Cancella';

  @override
  String get formatBold => 'Grassetto';

  @override
  String get formatItalic => 'Corsivo';

  @override
  String get photos => 'Foto';

  @override
  String get photoAccessDenied =>
      'Accesso alle foto negato. Consenti nelle Impostazioni.';

  @override
  String get photoPickerFailed => 'Impossibile aprire il selettore foto';

  @override
  String get changeAppIcon => 'Cambia icona app';

  @override
  String get chooseAppIcon => 'Scegli icona app';

  @override
  String get chooseAppIconHint =>
      'Seleziona quale icona usare per l\'app nella schermata Home.';

  @override
  String get appIconDefaultDesc => 'Icona JotMsg originale';

  @override
  String get appIconAlternateDesc => 'Icona in stile alternativo';

  @override
  String get appIconAlternate2 => 'Alternativa 2';

  @override
  String get appIconAlternate2Desc => 'Seconda icona alternativa';

  @override
  String get appIconChangeNotSupported =>
      'Il cambio icona non è supportato su questo dispositivo.';

  @override
  String get appIconDefault => 'Predefinita';

  @override
  String get appIconAlternate => 'Alternativa';

  @override
  String get appIconChanged => 'Icona app modificata.';
}
