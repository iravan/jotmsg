// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return 'Bienvenue dans $appName !';
  }

  @override
  String get createMessages => 'Créer des Messages';

  @override
  String get createMessagesDescription =>
      'Tapez votre message dans la zone de saisie en bas et appuyez sur le bouton d\'envoi pour l\'enregistrer.';

  @override
  String get tagMessages => 'Étiqueter les Messages';

  @override
  String get tagMessagesDescription =>
      'Appuyez sur \"Étiqueter le message\" au-dessus de la zone de saisie pour attribuer des étiquettes à vos messages. Vous pouvez sélectionner plusieurs étiquettes par message.';

  @override
  String get filterByTags => 'Filtrer par Étiquettes';

  @override
  String get filterByTagsDescription =>
      'Appuyez sur n\'importe quelle étiquette en haut pour filtrer les messages. Appuyez sur \"Tous\" pour voir tous les messages.';

  @override
  String get searchMessages => 'Rechercher des Messages';

  @override
  String get searchMessagesDescription =>
      'Appuyez sur l\'icône de recherche dans le coin supérieur droit pour rechercher dans vos messages. La recherche fonctionne également avec les filtres d\'étiquettes.';

  @override
  String get createNewTags => 'Créer de Nouvelles Étiquettes';

  @override
  String get createNewTagsDescription =>
      'Dans la zone de sélection d\'étiquettes, appuyez sur \"Nouvelle Étiquette\" pour créer des étiquettes personnalisées (maximum 15 caractères, jusqu\'à 10 étiquettes).';

  @override
  String get editTags => 'Modifier les Étiquettes';

  @override
  String get editTagsDescription =>
      'Maintenez appuyée n\'importe quelle étiquette dans la ligne de filtres ou la zone de sélection d\'étiquettes pour la modifier ou la supprimer.';

  @override
  String get deleteMessages => 'Supprimer des Messages';

  @override
  String get deleteMessagesDescription =>
      'Balayez vers la gauche sur un message pour le supprimer. Appuyez sur Annuler dans la bannière pour le restaurer.';

  @override
  String get copyMessages => 'Copier des Messages';

  @override
  String get copyMessagesDescription =>
      'Appuyez sur l\'icône de copie sur n\'importe quel message pour copier son texte dans le presse-papiers.';

  @override
  String get openLinks => 'Ouvrir les Liens';

  @override
  String get openLinksDescription =>
      'Maintenez appuyé n\'importe quel message contenant un lien (https:// ou http://) pour l\'ouvrir dans votre navigateur.';

  @override
  String get exportImport => 'Exporter et Importer';

  @override
  String get exportImportDescription =>
      'Utilisez le menu (⋮) dans le coin supérieur droit pour exporter vos données en CSV ou importer depuis un fichier CSV.';

  @override
  String get manageMessageTags => 'Gérer les Étiquettes de Messages';

  @override
  String get manageMessageTagsDescription =>
      'Appuyez sur l\'icône \"plus d\'options\" (⋮) sur n\'importe quel message pour ajouter ou supprimer des étiquettes.';

  @override
  String get gotIt => 'Compris !';

  @override
  String get searchMessagesHint => 'Rechercher des messages...';

  @override
  String get helpTutorial => 'Aide et Tutoriel';

  @override
  String get exportData => 'Exporter les Données';

  @override
  String get importData => 'Importer les Données';

  @override
  String get noMessagesYet =>
      'Aucun message pour le moment. Commencez à taper !';

  @override
  String get noMatchingMessages => 'Aucun message correspondant';

  @override
  String get messageDeleted => 'Message supprimé';

  @override
  String get undo => 'Annuler';

  @override
  String get selectTags => 'Sélectionner les étiquettes :';

  @override
  String get newTag => 'Nouvelle Étiquette';

  @override
  String get tagMessage => 'Étiqueter le message';

  @override
  String get hideTags => 'Masquer les étiquettes';

  @override
  String get typeYourMessage => 'Tapez votre message...';

  @override
  String get manageTags => 'Gérer les Étiquettes';

  @override
  String get edit => 'Modifier';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get editMessage => 'Modifier le Message';

  @override
  String get editYourMessage => 'Modifiez votre message...';

  @override
  String get messageUpdated => 'Message mis à jour';

  @override
  String get messageCannotBeEmpty => 'Le message ne peut pas être vide';

  @override
  String get createNewTag => 'Créer une Nouvelle Étiquette';

  @override
  String get enterTagName =>
      'Entrez le nom de l\'étiquette (maximum 15 caractères)';

  @override
  String get maximumTagsAllowed => 'Maximum de 10 étiquettes autorisées';

  @override
  String get create => 'Créer';

  @override
  String get editTag => 'Modifier l\'Étiquette';

  @override
  String get deleteTag => 'Supprimer l\'Étiquette';

  @override
  String deleteTagConfirmation(String tag) {
    return 'Êtes-vous sûr de vouloir supprimer \"$tag\" ? Cela supprimera l\'étiquette de tous les messages.';
  }

  @override
  String tagDeleted(String tag) {
    return 'Étiquette \"$tag\" supprimée';
  }

  @override
  String get messageCopiedToClipboard => 'Message copié dans le presse-papiers';

  @override
  String couldNotOpenUrl(String url) {
    return 'Impossible d\'ouvrir $url';
  }

  @override
  String errorOpeningLink(String error) {
    return 'Erreur lors de l\'ouverture du lien : $error';
  }

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get yesterday => 'Hier';

  @override
  String get exportSuccess => 'Données exportées avec succès !';

  @override
  String exportFailed(String error) {
    return 'Échec de l\'exportation : $error';
  }

  @override
  String saveAppExport(String appName) {
    return 'Enregistrer l\'Exportation de $appName';
  }

  @override
  String get csvFileEmpty => 'Le fichier CSV est vide';

  @override
  String get importDataTitle => 'Importer les Données';

  @override
  String get importDataConfirmation =>
      'Cela remplacera tous les messages et étiquettes actuels. Êtes-vous sûr de vouloir continuer ?';

  @override
  String get import => 'Importer';

  @override
  String get onlyFirstTagsImported =>
      'Seules les 10 premières étiquettes importées (limite maximale)';

  @override
  String dataImportedSuccessfully(int count) {
    return 'Données importées avec succès ! ($count messages)';
  }

  @override
  String importFailed(String error) {
    return 'Échec de l\'importation : $error';
  }

  @override
  String get all => 'Tous';

  @override
  String get work => 'Travail';

  @override
  String get personal => 'Personnel';

  @override
  String get ideas => 'Idées';

  @override
  String get health => 'Santé';

  @override
  String get finance => 'Finances';

  @override
  String get other => 'Autre';

  @override
  String get shareViaQrCode => 'Partager via QR Code';

  @override
  String get scanQrCode => 'Scanner le QR Code';

  @override
  String get close => 'Fermer';

  @override
  String get chooseThemeColor => 'Choisir la couleur du thème';

  @override
  String get customColor => 'Couleur personnalisée';

  @override
  String get apply => 'Appliquer';

  @override
  String get brightness => 'Luminosité :';

  @override
  String get noDataToShare => 'Aucune donnée à partager';

  @override
  String failedToGenerateQrCode(String error) {
    return 'Échec de la génération du QR Code : $error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return 'Échec de l\'importation des données QR Code : $error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'Hash IPFS : $hash\n\nScannez le QR Code pour importer les données';
  }

  @override
  String get scanQrCodeToImport =>
      'Scannez le QR Code pour importer les données';

  @override
  String get dataTooLargeForQrCode =>
      'Les données sont trop volumineuses pour le QR Code. Veuillez utiliser l\'export/import à la place.';

  @override
  String get shareViaQrCodeDescription =>
      'Partagez vos données via un lien IPFS encodé dans un QR Code. D\'autres peuvent scanner le QR Code pour importer vos données depuis le réseau IPFS.';

  @override
  String get scanQrCodeDescription =>
      'Scannez un QR Code contenant un lien IPFS pour importer des données depuis le réseau IPFS.';

  @override
  String get changeThemeColor => 'Changer la couleur du thème';

  @override
  String get changeTagColor => 'Changer la couleur du tag';

  @override
  String get copyMessage => 'Copier le message';

  @override
  String get cameraError => 'Erreur de caméra';

  @override
  String get pleaseGrantCameraPermission =>
      'Veuillez accorder l\'autorisation de la caméra dans les Paramètres';

  @override
  String get drawing => 'Dessin';

  @override
  String get drawingEmpty => 'Le dessin est vide';

  @override
  String get drawingNotFound => 'Dessin introuvable';

  @override
  String get clear => 'Effacer';

  @override
  String get formatBold => 'Gras';

  @override
  String get formatItalic => 'Italique';

  @override
  String get photos => 'Photos';

  @override
  String get photoAccessDenied =>
      'Accès aux photos refusé. Veuillez autoriser dans Réglages.';

  @override
  String get photoPickerFailed => 'Impossible d\'ouvrir le sélecteur de photos';

  @override
  String get changeAppIcon => 'Changer l\'icône de l\'app';

  @override
  String get chooseAppIcon => 'Choisir l\'icône de l\'app';

  @override
  String get chooseAppIconHint =>
      'Choisissez l\'icône à afficher sur l\'écran d\'accueil.';

  @override
  String get appIconDefaultDesc => 'Icône JotMsg d\'origine';

  @override
  String get appIconAlternateDesc => 'Icône de style alternatif';

  @override
  String get appIconAlternate2 => 'Alternatif 2';

  @override
  String get appIconAlternate2Desc => 'Deuxième icône alternatif';

  @override
  String get appIconChangeNotSupported =>
      'Le changement d\'icône n\'est pas pris en charge sur cet appareil.';

  @override
  String get appIconDefault => 'Par défaut';

  @override
  String get appIconAlternate => 'Alternatif';

  @override
  String get appIconChanged => 'Icône de l\'app modifiée.';
}
