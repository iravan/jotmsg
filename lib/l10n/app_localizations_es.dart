// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return '¡Bienvenido a $appName!';
  }

  @override
  String get createMessages => 'Crear Mensajes';

  @override
  String get createMessagesDescription =>
      'Escribe tu mensaje en el cuadro de entrada en la parte inferior y toca el botón de enviar para guardarlo.';

  @override
  String get tagMessages => 'Etiquetar Mensajes';

  @override
  String get tagMessagesDescription =>
      'Toca \"Etiquetar mensaje\" arriba del cuadro de entrada para asignar etiquetas a tus mensajes. Puedes seleccionar múltiples etiquetas por mensaje.';

  @override
  String get filterByTags => 'Filtrar por Etiquetas';

  @override
  String get filterByTagsDescription =>
      'Toca cualquier etiqueta en la parte superior para filtrar mensajes. Toca \"Todos\" para ver todos los mensajes.';

  @override
  String get searchMessages => 'Buscar Mensajes';

  @override
  String get searchMessagesDescription =>
      'Toca el icono de búsqueda en la esquina superior derecha para buscar en tus mensajes. La búsqueda también funciona con filtros de etiquetas.';

  @override
  String get createNewTags => 'Crear Nuevas Etiquetas';

  @override
  String get createNewTagsDescription =>
      'En el área de selección de etiquetas, toca \"Nueva Etiqueta\" para crear etiquetas personalizadas (máximo 15 caracteres, hasta 10 etiquetas).';

  @override
  String get editTags => 'Editar Etiquetas';

  @override
  String get editTagsDescription =>
      'Mantén presionada cualquier etiqueta en la fila de filtros o en el área de selección de etiquetas para editarla o eliminarla.';

  @override
  String get deleteMessages => 'Eliminar Mensajes';

  @override
  String get deleteMessagesDescription =>
      'Desliza hacia la izquierda en cualquier mensaje para eliminarlo. Toca Deshacer en el aviso para restaurarlo.';

  @override
  String get copyMessages => 'Copiar Mensajes';

  @override
  String get copyMessagesDescription =>
      'Toca el icono de copiar en cualquier mensaje para copiar su texto al portapapeles.';

  @override
  String get openLinks => 'Abrir Enlaces';

  @override
  String get openLinksDescription =>
      'Mantén presionado cualquier mensaje que contenga un enlace (https:// o http://) para abrirlo en tu navegador.';

  @override
  String get exportImport => 'Exportar e Importar';

  @override
  String get exportImportDescription =>
      'Usa el menú (⋮) en la esquina superior derecha para exportar tus datos como CSV o importar desde un archivo CSV.';

  @override
  String get manageMessageTags => 'Gestionar Etiquetas de Mensajes';

  @override
  String get manageMessageTagsDescription =>
      'Toca el icono de \"más opciones\" (⋮) en cualquier mensaje para agregar o eliminar etiquetas.';

  @override
  String get gotIt => '¡Entendido!';

  @override
  String get searchMessagesHint => 'Buscar mensajes...';

  @override
  String get helpTutorial => 'Ayuda y Tutorial';

  @override
  String get exportData => 'Exportar Datos';

  @override
  String get importData => 'Importar Datos';

  @override
  String get noMessagesYet => 'Aún no hay mensajes. ¡Empieza a escribir!';

  @override
  String get noMatchingMessages => 'No hay mensajes coincidentes';

  @override
  String get messageDeleted => 'Mensaje eliminado';

  @override
  String get undo => 'Deshacer';

  @override
  String get selectTags => 'Seleccionar etiquetas:';

  @override
  String get newTag => 'Nueva Etiqueta';

  @override
  String get tagMessage => 'Etiquetar mensaje';

  @override
  String get hideTags => 'Ocultar etiquetas';

  @override
  String get typeYourMessage => 'Escribe tu mensaje...';

  @override
  String get manageTags => 'Gestionar Etiquetas';

  @override
  String get edit => 'Editar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get editMessage => 'Editar Mensaje';

  @override
  String get editYourMessage => 'Edita tu mensaje...';

  @override
  String get messageUpdated => 'Mensaje actualizado';

  @override
  String get messageCannotBeEmpty => 'El mensaje no puede estar vacío';

  @override
  String get createNewTag => 'Crear Nueva Etiqueta';

  @override
  String get enterTagName =>
      'Ingresa el nombre de la etiqueta (máximo 15 caracteres)';

  @override
  String get maximumTagsAllowed => 'Se permiten máximo 10 etiquetas';

  @override
  String get create => 'Crear';

  @override
  String get editTag => 'Editar Etiqueta';

  @override
  String get deleteTag => 'Eliminar Etiqueta';

  @override
  String deleteTagConfirmation(String tag) {
    return '¿Estás seguro de que quieres eliminar \"$tag\"? Esto eliminará la etiqueta de todos los mensajes.';
  }

  @override
  String tagDeleted(String tag) {
    return 'Etiqueta \"$tag\" eliminada';
  }

  @override
  String get messageCopiedToClipboard => 'Mensaje copiado al portapapeles';

  @override
  String couldNotOpenUrl(String url) {
    return 'No se pudo abrir $url';
  }

  @override
  String errorOpeningLink(String error) {
    return 'Error al abrir enlace: $error';
  }

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get exportSuccess => '¡Datos exportados exitosamente!';

  @override
  String exportFailed(String error) {
    return 'Error al exportar: $error';
  }

  @override
  String saveAppExport(String appName) {
    return 'Guardar Exportación de $appName';
  }

  @override
  String get csvFileEmpty => 'El archivo CSV está vacío';

  @override
  String get importDataTitle => 'Importar Datos';

  @override
  String get importDataConfirmation =>
      'Esto reemplazará todos los mensajes y etiquetas actuales. ¿Estás seguro de que quieres continuar?';

  @override
  String get import => 'Importar';

  @override
  String get onlyFirstTagsImported =>
      'Solo se importaron las primeras 10 etiquetas (límite máximo)';

  @override
  String dataImportedSuccessfully(int count) {
    return '¡Datos importados exitosamente! ($count mensajes)';
  }

  @override
  String importFailed(String error) {
    return 'Error al importar: $error';
  }

  @override
  String get all => 'Todos';

  @override
  String get work => 'Trabajo';

  @override
  String get personal => 'Personal';

  @override
  String get ideas => 'Ideas';

  @override
  String get health => 'Salud';

  @override
  String get finance => 'Finanzas';

  @override
  String get other => 'Otro';

  @override
  String get shareViaQrCode => 'Compartir mediante código QR';

  @override
  String get scanQrCode => 'Escanear código QR';

  @override
  String get close => 'Cerrar';

  @override
  String get chooseThemeColor => 'Elegir color del tema';

  @override
  String get customColor => 'Color personalizado';

  @override
  String get apply => 'Aplicar';

  @override
  String get brightness => 'Brillo:';

  @override
  String get noDataToShare => 'No hay datos para compartir';

  @override
  String failedToGenerateQrCode(String error) {
    return 'Error al generar código QR: $error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return 'Error al importar datos del código QR: $error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'Hash IPFS: $hash\n\nEscanee el código QR para importar datos';
  }

  @override
  String get scanQrCodeToImport => 'Escanee el código QR para importar datos';

  @override
  String get dataTooLargeForQrCode =>
      'Los datos son demasiado grandes para el código QR. Por favor, use exportar/importar en su lugar.';

  @override
  String get shareViaQrCodeDescription =>
      'Comparte tus datos mediante un enlace IPFS codificado en código QR. Otros pueden escanear el código QR para importar tus datos desde la red IPFS.';

  @override
  String get scanQrCodeDescription =>
      'Escanea un código QR que contenga un enlace IPFS para importar datos desde la red IPFS.';

  @override
  String get changeThemeColor => 'Cambiar color del tema';

  @override
  String get changeTagColor => 'Cambiar color de etiqueta';

  @override
  String get copyMessage => 'Copiar mensaje';

  @override
  String get cameraError => 'Error de cámara';

  @override
  String get pleaseGrantCameraPermission =>
      'Por favor, otorgue permiso de cámara en Configuración';

  @override
  String get drawing => 'Dibujo';

  @override
  String get drawingEmpty => 'El dibujo está vacío';

  @override
  String get drawingNotFound => 'Dibujo no encontrado';

  @override
  String get clear => 'Borrar';

  @override
  String get formatBold => 'Negrita';

  @override
  String get formatItalic => 'Cursiva';

  @override
  String get photos => 'Fotos';

  @override
  String get photoAccessDenied =>
      'Acceso a fotos denegado. Permita el acceso en Ajustes.';

  @override
  String get photoPickerFailed => 'No se pudo abrir el selector de fotos';

  @override
  String get changeAppIcon => 'Cambiar icono de la app';

  @override
  String get chooseAppIcon => 'Elegir icono de la app';

  @override
  String get chooseAppIconHint =>
      'Selecciona qué icono usar en la pantalla de inicio.';

  @override
  String get appIconDefaultDesc => 'Icono original de JotMsg';

  @override
  String get appIconAlternateDesc => 'Icono de estilo alternativo';

  @override
  String get appIconAlternate2 => 'Alternativo 2';

  @override
  String get appIconAlternate2Desc => 'Segundo icono alternativo';

  @override
  String get appIconChangeNotSupported =>
      'El cambio de icono no es compatible con este dispositivo.';

  @override
  String get appIconDefault => 'Predeterminado';

  @override
  String get appIconAlternate => 'Alternativo';

  @override
  String get appIconChanged => 'Icono de la app cambiado.';
}
