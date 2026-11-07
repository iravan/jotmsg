// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return 'Добро пожаловать в $appName!';
  }

  @override
  String get createMessages => 'Создать Сообщения';

  @override
  String get createMessagesDescription =>
      'Введите ваше сообщение в поле ввода внизу и нажмите кнопку отправки, чтобы сохранить его.';

  @override
  String get tagMessages => 'Пометить Сообщения';

  @override
  String get tagMessagesDescription =>
      'Нажмите \"Пометить сообщение\" над полем ввода, чтобы назначить теги вашим сообщениям. Вы можете выбрать несколько тегов для каждого сообщения.';

  @override
  String get filterByTags => 'Фильтровать по Тегам';

  @override
  String get filterByTagsDescription =>
      'Нажмите на любой тег вверху, чтобы отфильтровать сообщения. Нажмите \"Все\", чтобы увидеть все сообщения.';

  @override
  String get searchMessages => 'Поиск Сообщений';

  @override
  String get searchMessagesDescription =>
      'Нажмите на значок поиска в правом верхнем углу, чтобы искать в ваших сообщениях. Поиск также работает с фильтрами тегов.';

  @override
  String get createNewTags => 'Создать Новые Теги';

  @override
  String get createNewTagsDescription =>
      'В области выбора тегов нажмите \"Новый тег\", чтобы создать пользовательские теги (максимум 15 символов, до 10 тегов).';

  @override
  String get editTags => 'Редактировать Теги';

  @override
  String get editTagsDescription =>
      'Долгое нажатие на любой тег в строке фильтров или области выбора тегов для редактирования или удаления.';

  @override
  String get deleteMessages => 'Удалить Сообщения';

  @override
  String get deleteMessagesDescription =>
      'Проведите влево по сообщению, чтобы удалить его. Нажмите «Отменить» на панели, чтобы восстановить.';

  @override
  String get copyMessages => 'Копировать Сообщения';

  @override
  String get copyMessagesDescription =>
      'Нажмите на значок копирования на любом сообщении, чтобы скопировать его текст в буфер обмена.';

  @override
  String get openLinks => 'Открыть Ссылки';

  @override
  String get openLinksDescription =>
      'Долгое нажатие на любое сообщение, содержащее ссылку (https:// или http://), чтобы открыть его в браузере.';

  @override
  String get exportImport => 'Экспорт и Импорт';

  @override
  String get exportImportDescription =>
      'Используйте меню (⋮) в правом верхнем углу, чтобы экспортировать ваши данные в формате CSV или импортировать из CSV-файла.';

  @override
  String get manageMessageTags => 'Управление Тегами Сообщений';

  @override
  String get manageMessageTagsDescription =>
      'Нажмите на значок \"дополнительные опции\" (⋮) на любом сообщении, чтобы добавить или удалить теги.';

  @override
  String get gotIt => 'Понятно!';

  @override
  String get searchMessagesHint => 'Поиск сообщений...';

  @override
  String get helpTutorial => 'Помощь и Руководство';

  @override
  String get exportData => 'Экспорт Данных';

  @override
  String get importData => 'Импорт Данных';

  @override
  String get noMessagesYet => 'Пока нет сообщений. Начните печатать!';

  @override
  String get noMatchingMessages => 'Нет подходящих сообщений';

  @override
  String get messageDeleted => 'Сообщение удалено';

  @override
  String get undo => 'Отменить';

  @override
  String get selectTags => 'Выбрать теги:';

  @override
  String get newTag => 'Новый Тег';

  @override
  String get tagMessage => 'Пометить сообщение';

  @override
  String get hideTags => 'Скрыть теги';

  @override
  String get typeYourMessage => 'Введите ваше сообщение...';

  @override
  String get manageTags => 'Управление Тегами';

  @override
  String get edit => 'Редактировать';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String get delete => 'Удалить';

  @override
  String get editMessage => 'Редактировать Сообщение';

  @override
  String get editYourMessage => 'Отредактируйте ваше сообщение...';

  @override
  String get messageUpdated => 'Сообщение обновлено';

  @override
  String get messageCannotBeEmpty => 'Сообщение не может быть пустым';

  @override
  String get createNewTag => 'Создать Новый Тег';

  @override
  String get enterTagName => 'Введите название тега (максимум 15 символов)';

  @override
  String get maximumTagsAllowed => 'Максимум 10 тегов разрешено';

  @override
  String get create => 'Создать';

  @override
  String get editTag => 'Редактировать Тег';

  @override
  String get deleteTag => 'Удалить Тег';

  @override
  String deleteTagConfirmation(String tag) {
    return 'Вы уверены, что хотите удалить \"$tag\"? Это удалит тег из всех сообщений.';
  }

  @override
  String tagDeleted(String tag) {
    return 'Тег \"$tag\" удален';
  }

  @override
  String get messageCopiedToClipboard => 'Сообщение скопировано в буфер обмена';

  @override
  String couldNotOpenUrl(String url) {
    return 'Не удалось открыть $url';
  }

  @override
  String errorOpeningLink(String error) {
    return 'Ошибка при открытии ссылки: $error';
  }

  @override
  String get today => 'Сегодня';

  @override
  String get yesterday => 'Вчера';

  @override
  String get exportSuccess => 'Данные успешно экспортированы!';

  @override
  String exportFailed(String error) {
    return 'Ошибка экспорта: $error';
  }

  @override
  String saveAppExport(String appName) {
    return 'Сохранить Экспорт $appName';
  }

  @override
  String get csvFileEmpty => 'CSV-файл пуст';

  @override
  String get importDataTitle => 'Импорт Данных';

  @override
  String get importDataConfirmation =>
      'Это заменит все текущие сообщения и теги. Вы уверены, что хотите продолжить?';

  @override
  String get import => 'Импортировать';

  @override
  String get onlyFirstTagsImported =>
      'Импортированы только первые 10 тегов (максимальный лимит)';

  @override
  String dataImportedSuccessfully(int count) {
    return 'Данные успешно импортированы! ($count сообщений)';
  }

  @override
  String importFailed(String error) {
    return 'Ошибка импорта: $error';
  }

  @override
  String get all => 'Все';

  @override
  String get work => 'Работа';

  @override
  String get personal => 'Личное';

  @override
  String get ideas => 'Идеи';

  @override
  String get health => 'Здоровье';

  @override
  String get finance => 'Финансы';

  @override
  String get other => 'Другое';

  @override
  String get shareViaQrCode => 'Поделиться через QR-код';

  @override
  String get scanQrCode => 'Сканировать QR-код';

  @override
  String get close => 'Закрыть';

  @override
  String get chooseThemeColor => 'Выбрать цвет темы';

  @override
  String get customColor => 'Пользовательский цвет';

  @override
  String get apply => 'Применить';

  @override
  String get brightness => 'Яркость:';

  @override
  String get noDataToShare => 'Нет данных для обмена';

  @override
  String failedToGenerateQrCode(String error) {
    return 'Не удалось создать QR-код: $error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return 'Не удалось импортировать данные QR-кода: $error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'IPFS-хэш: $hash\n\nОтсканируйте QR-код для импорта данных';
  }

  @override
  String get scanQrCodeToImport => 'Отсканируйте QR-код для импорта данных';

  @override
  String get dataTooLargeForQrCode =>
      'Данные слишком большие для QR-кода. Пожалуйста, используйте экспорт/импорт вместо этого.';

  @override
  String get shareViaQrCodeDescription =>
      'Поделитесь своими данными через IPFS-ссылку, закодированную в QR-коде. Другие могут отсканировать QR-код для импорта ваших данных из сети IPFS.';

  @override
  String get scanQrCodeDescription =>
      'Отсканируйте QR-код, содержащий IPFS-ссылку, для импорта данных из сети IPFS.';

  @override
  String get changeThemeColor => 'Изменить цвет темы';

  @override
  String get changeTagColor => 'Изменить цвет метки';

  @override
  String get copyMessage => 'Копировать сообщение';

  @override
  String get cameraError => 'Ошибка камеры';

  @override
  String get pleaseGrantCameraPermission =>
      'Пожалуйста, предоставьте разрешение на использование камеры в Настройках';

  @override
  String get drawing => 'Рисование';

  @override
  String get drawingEmpty => 'Рисунок пуст';

  @override
  String get drawingNotFound => 'Рисунок не найден';

  @override
  String get clear => 'Очистить';

  @override
  String get formatBold => 'Жирный';

  @override
  String get formatItalic => 'Курсив';

  @override
  String get photos => 'Фото';

  @override
  String get photoAccessDenied =>
      'Доступ к фото запрещён. Разрешите в Настройках.';

  @override
  String get photoPickerFailed => 'Не удалось открыть выбор фото';

  @override
  String get changeAppIcon => 'Изменить иконку приложения';

  @override
  String get chooseAppIcon => 'Выбрать иконку приложения';

  @override
  String get chooseAppIconHint =>
      'Выберите иконку для отображения на главном экране.';

  @override
  String get appIconDefaultDesc => 'Оригинальная иконка JotMsg';

  @override
  String get appIconAlternateDesc => 'Иконка в альтернативном стиле';

  @override
  String get appIconAlternate2 => 'Альтернативная 2';

  @override
  String get appIconAlternate2Desc => 'Вторая альтернативная иконка';

  @override
  String get appIconChangeNotSupported =>
      'Смена иконки не поддерживается на этом устройстве.';

  @override
  String get appIconDefault => 'По умолчанию';

  @override
  String get appIconAlternate => 'Альтернативная';

  @override
  String get appIconChanged => 'Иконка приложения изменена.';
}
