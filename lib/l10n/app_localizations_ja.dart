// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return '$appNameへようこそ！';
  }

  @override
  String get createMessages => 'メッセージを作成';

  @override
  String get createMessagesDescription =>
      '下部の入力ボックスにメッセージを入力し、送信ボタンをタップして保存します。';

  @override
  String get tagMessages => 'メッセージにタグを付ける';

  @override
  String get tagMessagesDescription =>
      '入力ボックスの上にある「メッセージにタグを付ける」をタップして、メッセージにタグを割り当てます。メッセージごとに複数のタグを選択できます。';

  @override
  String get filterByTags => 'タグでフィルター';

  @override
  String get filterByTagsDescription =>
      '上部のタグをタップしてメッセージをフィルターします。「すべて」をタップしてすべてのメッセージを表示します。';

  @override
  String get searchMessages => 'メッセージを検索';

  @override
  String get searchMessagesDescription =>
      '右上の検索アイコンをタップしてメッセージを検索します。検索はタグフィルターでも機能します。';

  @override
  String get createNewTags => '新しいタグを作成';

  @override
  String get createNewTagsDescription =>
      'タグ選択エリアで「新しいタグ」をタップして、カスタムタグを作成します（最大15文字、最大10タグ）。';

  @override
  String get editTags => 'タグを編集';

  @override
  String get editTagsDescription => 'フィルター行またはタグ選択エリアのタグを長押しして編集または削除します。';

  @override
  String get deleteMessages => 'メッセージを削除';

  @override
  String get deleteMessagesDescription =>
      'メッセージを左にスワイプして削除します。スナックバーの「元に戻す」をタップすると復元できます。';

  @override
  String get copyMessages => 'メッセージをコピー';

  @override
  String get copyMessagesDescription =>
      'メッセージのコピーアイコンをタップして、テキストをクリップボードにコピーします。';

  @override
  String get openLinks => 'リンクを開く';

  @override
  String get openLinksDescription =>
      'リンク（https:// または http://）を含むメッセージを長押しして、ブラウザで開きます。';

  @override
  String get exportImport => 'エクスポートとインポート';

  @override
  String get exportImportDescription =>
      '右上のメニュー（⋮）を使用して、データをCSVとしてエクスポートするか、CSVファイルからインポートします。';

  @override
  String get manageMessageTags => 'メッセージタグを管理';

  @override
  String get manageMessageTagsDescription =>
      'メッセージの「その他のオプション」アイコン（⋮）をタップして、タグを追加または削除します。';

  @override
  String get gotIt => '了解しました！';

  @override
  String get searchMessagesHint => 'メッセージを検索...';

  @override
  String get helpTutorial => 'ヘルプとチュートリアル';

  @override
  String get exportData => 'データをエクスポート';

  @override
  String get importData => 'データをインポート';

  @override
  String get noMessagesYet => 'まだメッセージがありません。入力を開始してください！';

  @override
  String get noMatchingMessages => '一致するメッセージがありません';

  @override
  String get messageDeleted => 'メッセージを削除しました';

  @override
  String get undo => '元に戻す';

  @override
  String get selectTags => 'タグを選択：';

  @override
  String get newTag => '新しいタグ';

  @override
  String get tagMessage => 'メッセージにタグを付ける';

  @override
  String get hideTags => 'タグを非表示';

  @override
  String get typeYourMessage => 'メッセージを入力...';

  @override
  String get manageTags => 'タグを管理';

  @override
  String get edit => '編集';

  @override
  String get cancel => 'キャンセル';

  @override
  String get save => '保存';

  @override
  String get delete => '削除';

  @override
  String get editMessage => 'メッセージを編集';

  @override
  String get editYourMessage => 'メッセージを編集...';

  @override
  String get messageUpdated => 'メッセージが更新されました';

  @override
  String get messageCannotBeEmpty => 'メッセージを空にすることはできません';

  @override
  String get createNewTag => '新しいタグを作成';

  @override
  String get enterTagName => 'タグ名を入力（最大15文字）';

  @override
  String get maximumTagsAllowed => '最大10タグまで許可';

  @override
  String get create => '作成';

  @override
  String get editTag => 'タグを編集';

  @override
  String get deleteTag => 'タグを削除';

  @override
  String deleteTagConfirmation(String tag) {
    return '\"$tag\"を削除してもよろしいですか？これにより、すべてのメッセージからタグが削除されます。';
  }

  @override
  String tagDeleted(String tag) {
    return 'タグ\"$tag\"が削除されました';
  }

  @override
  String get messageCopiedToClipboard => 'メッセージがクリップボードにコピーされました';

  @override
  String couldNotOpenUrl(String url) {
    return '$urlを開けませんでした';
  }

  @override
  String errorOpeningLink(String error) {
    return 'リンクを開く際にエラーが発生しました：$error';
  }

  @override
  String get today => '今日';

  @override
  String get yesterday => '昨日';

  @override
  String get exportSuccess => 'データが正常にエクスポートされました！';

  @override
  String exportFailed(String error) {
    return 'エクスポートに失敗しました：$error';
  }

  @override
  String saveAppExport(String appName) {
    return '$appNameエクスポートを保存';
  }

  @override
  String get csvFileEmpty => 'CSVファイルが空です';

  @override
  String get importDataTitle => 'データをインポート';

  @override
  String get importDataConfirmation =>
      'これにより、現在のすべてのメッセージとタグが置き換えられます。続行してもよろしいですか？';

  @override
  String get import => 'インポート';

  @override
  String get onlyFirstTagsImported => '最初の10タグのみインポートされました（最大制限）';

  @override
  String dataImportedSuccessfully(int count) {
    return 'データが正常にインポートされました！（$count件のメッセージ）';
  }

  @override
  String importFailed(String error) {
    return 'インポートに失敗しました：$error';
  }

  @override
  String get all => 'すべて';

  @override
  String get work => '仕事';

  @override
  String get personal => '個人';

  @override
  String get ideas => 'アイデア';

  @override
  String get health => '健康';

  @override
  String get finance => '財務';

  @override
  String get other => 'その他';

  @override
  String get shareViaQrCode => 'QRコードで共有';

  @override
  String get scanQrCode => 'QRコードをスキャン';

  @override
  String get close => '閉じる';

  @override
  String get chooseThemeColor => 'テーマカラーを選択';

  @override
  String get customColor => 'カスタムカラー';

  @override
  String get apply => '適用';

  @override
  String get brightness => '明るさ：';

  @override
  String get noDataToShare => '共有するデータがありません';

  @override
  String failedToGenerateQrCode(String error) {
    return 'QRコードの生成に失敗しました：$error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return 'QRコードデータのインポートに失敗しました：$error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'IPFSハッシュ：$hash\n\nQRコードをスキャンしてデータをインポート';
  }

  @override
  String get scanQrCodeToImport => 'QRコードをスキャンしてデータをインポート';

  @override
  String get dataTooLargeForQrCode =>
      'データが大きすぎてQRコードにできません。代わりにエクスポート/インポートを使用してください。';

  @override
  String get shareViaQrCodeDescription =>
      'QRコードにエンコードされたIPFSリンクを介してデータを共有します。他のユーザーはQRコードをスキャンしてIPFSネットワークからデータをインポートできます。';

  @override
  String get scanQrCodeDescription =>
      'IPFSリンクを含むQRコードをスキャンして、IPFSネットワークからデータをインポートします。';

  @override
  String get changeThemeColor => 'テーマカラーを変更';

  @override
  String get changeTagColor => 'タグの色を変更';

  @override
  String get copyMessage => 'メッセージをコピー';

  @override
  String get cameraError => 'カメラエラー';

  @override
  String get pleaseGrantCameraPermission => '設定でカメラの許可を付与してください';

  @override
  String get drawing => 'お絵かき';

  @override
  String get drawingEmpty => 'お絵かきが空です';

  @override
  String get drawingNotFound => 'お絵かきが見つかりません';

  @override
  String get clear => 'クリア';

  @override
  String get formatBold => '太字';

  @override
  String get formatItalic => '斜体';

  @override
  String get photos => '写真';

  @override
  String get photoAccessDenied => '写真へのアクセスが拒否されました。設定で許可してください。';

  @override
  String get photoPickerFailed => '写真ピッカーを開けませんでした';

  @override
  String get changeAppIcon => 'アプリアイコンを変更';

  @override
  String get chooseAppIcon => 'アプリアイコンを選択';

  @override
  String get chooseAppIconHint => 'ホーム画面に表示するアイコンを選択してください。';

  @override
  String get appIconDefaultDesc => 'JotMsg 標準アイコン';

  @override
  String get appIconAlternateDesc => '代替スタイルのアイコン';

  @override
  String get appIconAlternate2 => '代替 2';

  @override
  String get appIconAlternate2Desc => '2番目の代替アイコン';

  @override
  String get appIconChangeNotSupported => 'このデバイスではアプリアイコンの変更はサポートされていません。';

  @override
  String get appIconDefault => 'デフォルト';

  @override
  String get appIconAlternate => '代替';

  @override
  String get appIconChanged => 'アプリアイコンを変更しました。';
}
