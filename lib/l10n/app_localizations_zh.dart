// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return '欢迎使用 $appName！';
  }

  @override
  String get createMessages => '创建消息';

  @override
  String get createMessagesDescription => '在底部的输入框中输入您的消息，然后点击发送按钮保存。';

  @override
  String get tagMessages => '标记消息';

  @override
  String get tagMessagesDescription =>
      '点击输入框上方的\"标记消息\"为您的消息分配标签。您可以为每条消息选择多个标签。';

  @override
  String get filterByTags => '按标签筛选';

  @override
  String get filterByTagsDescription => '点击顶部的任何标签以筛选消息。点击\"全部\"查看所有消息。';

  @override
  String get searchMessages => '搜索消息';

  @override
  String get searchMessagesDescription => '点击右上角的搜索图标搜索您的消息。搜索功能也可与标签筛选器配合使用。';

  @override
  String get createNewTags => '创建新标签';

  @override
  String get createNewTagsDescription =>
      '在标签选择区域，点击\"新标签\"创建自定义标签（最多15个字符，最多10个标签）。';

  @override
  String get editTags => '编辑标签';

  @override
  String get editTagsDescription => '长按筛选行或标签选择区域中的任何标签进行编辑或删除。';

  @override
  String get deleteMessages => '删除消息';

  @override
  String get deleteMessagesDescription => '在任意消息上向左滑动即可删除。点按提示条中的“撤销”可恢复。';

  @override
  String get copyMessages => '复制消息';

  @override
  String get copyMessagesDescription => '点击任意消息上的复制图标将其文本复制到剪贴板。';

  @override
  String get openLinks => '打开链接';

  @override
  String get openLinksDescription => '长按包含链接（https:// 或 http://）的任何消息以在浏览器中打开。';

  @override
  String get exportImport => '导出和导入';

  @override
  String get exportImportDescription => '使用右上角的菜单（⋮）将数据导出为CSV或从CSV文件导入。';

  @override
  String get manageMessageTags => '管理消息标签';

  @override
  String get manageMessageTagsDescription => '点击任意消息上的\"更多选项\"图标（⋮）添加或删除标签。';

  @override
  String get gotIt => '知道了！';

  @override
  String get searchMessagesHint => '搜索消息...';

  @override
  String get helpTutorial => '帮助和教程';

  @override
  String get exportData => '导出数据';

  @override
  String get importData => '导入数据';

  @override
  String get noMessagesYet => '还没有消息。开始输入吧！';

  @override
  String get noMatchingMessages => '没有匹配的消息';

  @override
  String get messageDeleted => '消息已删除';

  @override
  String get undo => '撤销';

  @override
  String get selectTags => '选择标签：';

  @override
  String get newTag => '新标签';

  @override
  String get tagMessage => '标记消息';

  @override
  String get hideTags => '隐藏标签';

  @override
  String get typeYourMessage => '输入您的消息...';

  @override
  String get manageTags => '管理标签';

  @override
  String get edit => '编辑';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get delete => '删除';

  @override
  String get editMessage => '编辑消息';

  @override
  String get editYourMessage => '编辑您的消息...';

  @override
  String get messageUpdated => '消息已更新';

  @override
  String get messageCannotBeEmpty => '消息不能为空';

  @override
  String get createNewTag => '创建新标签';

  @override
  String get enterTagName => '输入标签名称（最多15个字符）';

  @override
  String get maximumTagsAllowed => '最多允许10个标签';

  @override
  String get create => '创建';

  @override
  String get editTag => '编辑标签';

  @override
  String get deleteTag => '删除标签';

  @override
  String deleteTagConfirmation(String tag) {
    return '您确定要删除\"$tag\"吗？这将从所有消息中删除该标签。';
  }

  @override
  String tagDeleted(String tag) {
    return '标签\"$tag\"已删除';
  }

  @override
  String get messageCopiedToClipboard => '消息已复制到剪贴板';

  @override
  String couldNotOpenUrl(String url) {
    return '无法打开 $url';
  }

  @override
  String errorOpeningLink(String error) {
    return '打开链接时出错：$error';
  }

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get exportSuccess => '数据导出成功！';

  @override
  String exportFailed(String error) {
    return '导出失败：$error';
  }

  @override
  String saveAppExport(String appName) {
    return '保存 $appName 导出';
  }

  @override
  String get csvFileEmpty => 'CSV文件为空';

  @override
  String get importDataTitle => '导入数据';

  @override
  String get importDataConfirmation => '这将替换所有当前消息和标签。您确定要继续吗？';

  @override
  String get import => '导入';

  @override
  String get onlyFirstTagsImported => '仅导入了前10个标签（最大限制）';

  @override
  String dataImportedSuccessfully(int count) {
    return '数据导入成功！（$count 条消息）';
  }

  @override
  String importFailed(String error) {
    return '导入失败：$error';
  }

  @override
  String get all => '全部';

  @override
  String get work => '工作';

  @override
  String get personal => '个人';

  @override
  String get ideas => '想法';

  @override
  String get health => '健康';

  @override
  String get finance => '财务';

  @override
  String get other => '其他';

  @override
  String get shareViaQrCode => '通过二维码分享';

  @override
  String get scanQrCode => '扫描二维码';

  @override
  String get close => '关闭';

  @override
  String get chooseThemeColor => '选择主题颜色';

  @override
  String get customColor => '自定义颜色';

  @override
  String get apply => '应用';

  @override
  String get brightness => '亮度：';

  @override
  String get noDataToShare => '没有可分享的数据';

  @override
  String failedToGenerateQrCode(String error) {
    return '生成二维码失败：$error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return '导入二维码数据失败：$error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'IPFS哈希：$hash\n\n扫描二维码以导入数据';
  }

  @override
  String get scanQrCodeToImport => '扫描二维码以导入数据';

  @override
  String get dataTooLargeForQrCode => '数据太大，无法生成二维码。请改用导出/导入功能。';

  @override
  String get shareViaQrCodeDescription =>
      '通过二维码分享IPFS链接来共享您的数据。其他人可以扫描二维码从IPFS网络导入您的数据。';

  @override
  String get scanQrCodeDescription => '扫描包含IPFS链接的二维码，从IPFS网络导入数据。';

  @override
  String get changeThemeColor => '更改主题颜色';

  @override
  String get changeTagColor => '更改标签颜色';

  @override
  String get copyMessage => '复制消息';

  @override
  String get cameraError => '相机错误';

  @override
  String get pleaseGrantCameraPermission => '请在设置中授予相机权限';

  @override
  String get drawing => '绘图';

  @override
  String get drawingEmpty => '绘图为空';

  @override
  String get drawingNotFound => '未找到绘图';

  @override
  String get clear => '清除';

  @override
  String get formatBold => '粗体';

  @override
  String get formatItalic => '斜体';

  @override
  String get photos => '照片';

  @override
  String get photoAccessDenied => '已拒绝照片访问。请在设置中允许。';

  @override
  String get photoPickerFailed => '无法打开照片选择器';

  @override
  String get changeAppIcon => '更换应用图标';

  @override
  String get chooseAppIcon => '选择应用图标';

  @override
  String get chooseAppIconHint => '选择在主屏幕上显示的应用图标。';

  @override
  String get appIconDefaultDesc => 'JotMsg 默认图标';

  @override
  String get appIconAlternateDesc => '备选风格图标';

  @override
  String get appIconAlternate2 => '备选 2';

  @override
  String get appIconAlternate2Desc => '第二个备选图标';

  @override
  String get appIconChangeNotSupported => '此设备不支持更换应用图标。';

  @override
  String get appIconDefault => '默认';

  @override
  String get appIconAlternate => '备选';

  @override
  String get appIconChanged => '应用图标已更换。';
}

/// The translations for Chinese, as used in China (`zh_CN`).
class AppLocalizationsZhCn extends AppLocalizationsZh {
  AppLocalizationsZhCn() : super('zh_CN');

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return '欢迎使用 $appName！';
  }

  @override
  String get createMessages => '创建消息';

  @override
  String get createMessagesDescription => '在底部的输入框中输入您的消息，然后点击发送按钮保存。';

  @override
  String get tagMessages => '标记消息';

  @override
  String get tagMessagesDescription =>
      '点击输入框上方的\"标记消息\"为您的消息分配标签。您可以为每条消息选择多个标签。';

  @override
  String get filterByTags => '按标签筛选';

  @override
  String get filterByTagsDescription => '点击顶部的任何标签以筛选消息。点击\"全部\"查看所有消息。';

  @override
  String get searchMessages => '搜索消息';

  @override
  String get searchMessagesDescription => '点击右上角的搜索图标搜索您的消息。搜索功能也可与标签筛选器配合使用。';

  @override
  String get createNewTags => '创建新标签';

  @override
  String get createNewTagsDescription =>
      '在标签选择区域，点击\"新标签\"创建自定义标签（最多15个字符，最多10个标签）。';

  @override
  String get editTags => '编辑标签';

  @override
  String get editTagsDescription => '长按筛选行或标签选择区域中的任何标签进行编辑或删除。';

  @override
  String get deleteMessages => '删除消息';

  @override
  String get deleteMessagesDescription => '在任意消息上向左滑动即可删除。点按提示条中的“撤销”可恢复。';

  @override
  String get copyMessages => '复制消息';

  @override
  String get copyMessagesDescription => '点击任意消息上的复制图标将其文本复制到剪贴板。';

  @override
  String get openLinks => '打开链接';

  @override
  String get openLinksDescription => '长按包含链接（https:// 或 http://）的任何消息以在浏览器中打开。';

  @override
  String get exportImport => '导出和导入';

  @override
  String get exportImportDescription => '使用右上角的菜单（⋮）将数据导出为CSV或从CSV文件导入。';

  @override
  String get manageMessageTags => '管理消息标签';

  @override
  String get manageMessageTagsDescription => '点击任意消息上的\"更多选项\"图标（⋮）添加或删除标签。';

  @override
  String get gotIt => '知道了！';

  @override
  String get searchMessagesHint => '搜索消息...';

  @override
  String get helpTutorial => '帮助和教程';

  @override
  String get exportData => '导出数据';

  @override
  String get importData => '导入数据';

  @override
  String get noMessagesYet => '还没有消息。开始输入吧！';

  @override
  String get noMatchingMessages => '没有匹配的消息';

  @override
  String get messageDeleted => '消息已删除';

  @override
  String get undo => '撤销';

  @override
  String get selectTags => '选择标签：';

  @override
  String get newTag => '新标签';

  @override
  String get tagMessage => '标记消息';

  @override
  String get hideTags => '隐藏标签';

  @override
  String get typeYourMessage => '输入您的消息...';

  @override
  String get manageTags => '管理标签';

  @override
  String get edit => '编辑';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get delete => '删除';

  @override
  String get editMessage => '编辑消息';

  @override
  String get editYourMessage => '编辑您的消息...';

  @override
  String get messageUpdated => '消息已更新';

  @override
  String get messageCannotBeEmpty => '消息不能为空';

  @override
  String get createNewTag => '创建新标签';

  @override
  String get enterTagName => '输入标签名称（最多15个字符）';

  @override
  String get maximumTagsAllowed => '最多允许10个标签';

  @override
  String get create => '创建';

  @override
  String get editTag => '编辑标签';

  @override
  String get deleteTag => '删除标签';

  @override
  String deleteTagConfirmation(String tag) {
    return '您确定要删除\"$tag\"吗？这将从所有消息中删除该标签。';
  }

  @override
  String tagDeleted(String tag) {
    return '标签\"$tag\"已删除';
  }

  @override
  String get messageCopiedToClipboard => '消息已复制到剪贴板';

  @override
  String couldNotOpenUrl(String url) {
    return '无法打开 $url';
  }

  @override
  String errorOpeningLink(String error) {
    return '打开链接时出错：$error';
  }

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get exportSuccess => '数据导出成功！';

  @override
  String exportFailed(String error) {
    return '导出失败：$error';
  }

  @override
  String saveAppExport(String appName) {
    return '保存 $appName 导出';
  }

  @override
  String get csvFileEmpty => 'CSV文件为空';

  @override
  String get importDataTitle => '导入数据';

  @override
  String get importDataConfirmation => '这将替换所有当前消息和标签。您确定要继续吗？';

  @override
  String get import => '导入';

  @override
  String get onlyFirstTagsImported => '仅导入了前10个标签（最大限制）';

  @override
  String dataImportedSuccessfully(int count) {
    return '数据导入成功！（$count 条消息）';
  }

  @override
  String importFailed(String error) {
    return '导入失败：$error';
  }

  @override
  String get all => '全部';

  @override
  String get work => '工作';

  @override
  String get personal => '个人';

  @override
  String get ideas => '想法';

  @override
  String get health => '健康';

  @override
  String get finance => '财务';

  @override
  String get other => '其他';

  @override
  String get shareViaQrCode => '通过二维码分享';

  @override
  String get scanQrCode => '扫描二维码';

  @override
  String get close => '关闭';

  @override
  String get chooseThemeColor => '选择主题颜色';

  @override
  String get customColor => '自定义颜色';

  @override
  String get apply => '应用';

  @override
  String get brightness => '亮度：';

  @override
  String get noDataToShare => '没有可分享的数据';

  @override
  String failedToGenerateQrCode(String error) {
    return '生成二维码失败：$error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return '导入二维码数据失败：$error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'IPFS哈希：$hash\n\n扫描二维码以导入数据';
  }

  @override
  String get scanQrCodeToImport => '扫描二维码以导入数据';

  @override
  String get dataTooLargeForQrCode => '数据太大，无法生成二维码。请改用导出/导入功能。';

  @override
  String get shareViaQrCodeDescription =>
      '通过二维码分享IPFS链接来共享您的数据。其他人可以扫描二维码从IPFS网络导入您的数据。';

  @override
  String get scanQrCodeDescription => '扫描包含IPFS链接的二维码，从IPFS网络导入数据。';

  @override
  String get changeThemeColor => '更改主题颜色';

  @override
  String get changeTagColor => '更改标签颜色';

  @override
  String get copyMessage => '复制消息';

  @override
  String get cameraError => '相机错误';

  @override
  String get pleaseGrantCameraPermission => '请在设置中授予相机权限';

  @override
  String get drawing => '绘图';

  @override
  String get drawingEmpty => '绘图为空';

  @override
  String get drawingNotFound => '未找到绘图';

  @override
  String get clear => '清除';

  @override
  String get formatBold => '粗体';

  @override
  String get formatItalic => '斜体';

  @override
  String get photos => '照片';

  @override
  String get photoAccessDenied => '已拒绝照片访问。请在设置中允许。';

  @override
  String get photoPickerFailed => '无法打开照片选择器';

  @override
  String get changeAppIcon => '更换应用图标';

  @override
  String get chooseAppIcon => '选择应用图标';

  @override
  String get chooseAppIconHint => '选择在主屏幕上显示的应用图标。';

  @override
  String get appIconDefaultDesc => 'JotMsg 默认图标';

  @override
  String get appIconAlternateDesc => '备选风格图标';

  @override
  String get appIconAlternate2 => '备选 2';

  @override
  String get appIconAlternate2Desc => '第二个备选图标';

  @override
  String get appIconChangeNotSupported => '此设备不支持更换应用图标。';

  @override
  String get appIconDefault => '默认';

  @override
  String get appIconAlternate => '备选';

  @override
  String get appIconChanged => '应用图标已更换。';
}

/// The translations for Chinese, as used in Hong Kong (`zh_HK`).
class AppLocalizationsZhHk extends AppLocalizationsZh {
  AppLocalizationsZhHk() : super('zh_HK');

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return '歡迎使用 $appName！';
  }

  @override
  String get createMessages => '建立訊息';

  @override
  String get createMessagesDescription => '在底部的輸入框中輸入您的訊息，然後點擊發送按鈕保存。';

  @override
  String get tagMessages => '標記訊息';

  @override
  String get tagMessagesDescription =>
      '點擊輸入框上方的「標記訊息」為您的訊息分配標籤。您可以為每條訊息選擇多個標籤。';

  @override
  String get filterByTags => '依標籤篩選';

  @override
  String get filterByTagsDescription => '點擊頂部的任何標籤以篩選訊息。點擊「全部」查看所有訊息。';

  @override
  String get searchMessages => '搜尋訊息';

  @override
  String get searchMessagesDescription => '點擊右上角的搜尋圖示搜尋您的訊息。搜尋功能也可與標籤篩選器配合使用。';

  @override
  String get createNewTags => '建立新標籤';

  @override
  String get createNewTagsDescription =>
      '在標籤選擇區域，點擊「新標籤」建立自訂標籤（最多15個字元，最多10個標籤）。';

  @override
  String get editTags => '編輯標籤';

  @override
  String get editTagsDescription => '長按篩選行或標籤選擇區域中的任何標籤進行編輯或刪除。';

  @override
  String get deleteMessages => '刪除訊息';

  @override
  String get deleteMessagesDescription => '在任意訊息上向左滑動即可刪除。點一下提示列中的「復原」即可還原。';

  @override
  String get copyMessages => '複製訊息';

  @override
  String get copyMessagesDescription => '點擊任意訊息上的複製圖示將其文字複製到剪貼簿。';

  @override
  String get openLinks => '開啟連結';

  @override
  String get openLinksDescription => '長按包含連結（https:// 或 http://）的任何訊息以在瀏覽器中開啟。';

  @override
  String get exportImport => '匯出和匯入';

  @override
  String get exportImportDescription => '使用右上角的選單（⋮）將資料匯出為CSV或從CSV檔案匯入。';

  @override
  String get manageMessageTags => '管理訊息標籤';

  @override
  String get manageMessageTagsDescription => '點擊任意訊息上的「更多選項」圖示（⋮）新增或移除標籤。';

  @override
  String get gotIt => '知道了！';

  @override
  String get searchMessagesHint => '搜尋訊息...';

  @override
  String get helpTutorial => '說明和教學';

  @override
  String get exportData => '匯出資料';

  @override
  String get importData => '匯入資料';

  @override
  String get noMessagesYet => '還沒有訊息。開始輸入吧！';

  @override
  String get noMatchingMessages => '沒有符合的訊息';

  @override
  String get messageDeleted => '訊息已刪除';

  @override
  String get undo => '復原';

  @override
  String get selectTags => '選擇標籤：';

  @override
  String get newTag => '新標籤';

  @override
  String get tagMessage => '標記訊息';

  @override
  String get hideTags => '隱藏標籤';

  @override
  String get typeYourMessage => '輸入您的訊息...';

  @override
  String get manageTags => '管理標籤';

  @override
  String get edit => '編輯';

  @override
  String get cancel => '取消';

  @override
  String get save => '儲存';

  @override
  String get delete => '刪除';

  @override
  String get editMessage => '編輯訊息';

  @override
  String get editYourMessage => '編輯您的訊息...';

  @override
  String get messageUpdated => '訊息已更新';

  @override
  String get messageCannotBeEmpty => '訊息不能為空';

  @override
  String get createNewTag => '建立新標籤';

  @override
  String get enterTagName => '輸入標籤名稱（最多15個字元）';

  @override
  String get maximumTagsAllowed => '最多允許10個標籤';

  @override
  String get create => '建立';

  @override
  String get editTag => '編輯標籤';

  @override
  String get deleteTag => '刪除標籤';

  @override
  String deleteTagConfirmation(String tag) {
    return '您確定要刪除「$tag」嗎？這將從所有訊息中刪除該標籤。';
  }

  @override
  String tagDeleted(String tag) {
    return '標籤「$tag」已刪除';
  }

  @override
  String get messageCopiedToClipboard => '訊息已複製到剪貼簿';

  @override
  String couldNotOpenUrl(String url) {
    return '無法開啟 $url';
  }

  @override
  String errorOpeningLink(String error) {
    return '開啟連結時發生錯誤：$error';
  }

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get exportSuccess => '資料匯出成功！';

  @override
  String exportFailed(String error) {
    return '匯出失敗：$error';
  }

  @override
  String saveAppExport(String appName) {
    return '儲存 $appName 匯出';
  }

  @override
  String get csvFileEmpty => 'CSV檔案為空';

  @override
  String get importDataTitle => '匯入資料';

  @override
  String get importDataConfirmation => '這將取代所有目前的訊息和標籤。您確定要繼續嗎？';

  @override
  String get import => '匯入';

  @override
  String get onlyFirstTagsImported => '僅匯入了前10個標籤（最大限制）';

  @override
  String dataImportedSuccessfully(int count) {
    return '資料匯入成功！（$count 則訊息）';
  }

  @override
  String importFailed(String error) {
    return '匯入失敗：$error';
  }

  @override
  String get all => '全部';

  @override
  String get work => '工作';

  @override
  String get personal => '個人';

  @override
  String get ideas => '想法';

  @override
  String get health => '健康';

  @override
  String get finance => '財務';

  @override
  String get other => '其他';

  @override
  String get shareViaQrCode => '透過QR碼分享';

  @override
  String get scanQrCode => '掃描QR碼';

  @override
  String get close => '關閉';

  @override
  String get chooseThemeColor => '選擇主題顏色';

  @override
  String get customColor => '自訂顏色';

  @override
  String get apply => '套用';

  @override
  String get brightness => '亮度：';

  @override
  String get noDataToShare => '沒有可分享的資料';

  @override
  String failedToGenerateQrCode(String error) {
    return '產生QR碼失敗：$error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return '匯入QR碼資料失敗：$error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'IPFS雜湊：$hash\n\n掃描QR碼以匯入資料';
  }

  @override
  String get scanQrCodeToImport => '掃描QR碼以匯入資料';

  @override
  String get dataTooLargeForQrCode => '資料太大，無法產生QR碼。請改用匯出/匯入功能。';

  @override
  String get shareViaQrCodeDescription =>
      '透過QR碼分享IPFS連結來共享您的資料。其他人可以掃描QR碼從IPFS網路匯入您的資料。';

  @override
  String get scanQrCodeDescription => '掃描包含IPFS連結的QR碼，從IPFS網路匯入資料。';

  @override
  String get changeThemeColor => '更改主題顏色';

  @override
  String get changeTagColor => '更改標籤顏色';

  @override
  String get copyMessage => '複製訊息';

  @override
  String get cameraError => '相機錯誤';

  @override
  String get pleaseGrantCameraPermission => '請在設定中授予相機權限';

  @override
  String get drawing => '繪圖';

  @override
  String get drawingEmpty => '繪圖為空';

  @override
  String get drawingNotFound => '未找到繪圖';

  @override
  String get clear => '清除';

  @override
  String get formatBold => '粗體';

  @override
  String get formatItalic => '斜體';

  @override
  String get photos => '相片';

  @override
  String get photoAccessDenied => '已拒絕相片存取。請在設定中允許。';

  @override
  String get photoPickerFailed => '無法開啟相片選擇器';

  @override
  String get changeAppIcon => '更換應用程式圖示';

  @override
  String get chooseAppIcon => '選擇應用程式圖示';

  @override
  String get chooseAppIconHint => '選擇在主畫面上顯示的圖示。';

  @override
  String get appIconDefaultDesc => 'JotMsg 預設圖示';

  @override
  String get appIconAlternateDesc => '備選風格圖示';

  @override
  String get appIconAlternate2 => '備選 2';

  @override
  String get appIconAlternate2Desc => '第二個備選圖示';

  @override
  String get appIconChangeNotSupported => '此裝置不支援更換應用程式圖示。';

  @override
  String get appIconDefault => '預設';

  @override
  String get appIconAlternate => '備選';

  @override
  String get appIconChanged => '已更換應用程式圖示。';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return '歡迎使用 $appName！';
  }

  @override
  String get createMessages => '建立訊息';

  @override
  String get createMessagesDescription => '在底部的輸入框中輸入您的訊息，然後點擊發送按鈕保存。';

  @override
  String get tagMessages => '標記訊息';

  @override
  String get tagMessagesDescription =>
      '點擊輸入框上方的「標記訊息」為您的訊息分配標籤。您可以為每條訊息選擇多個標籤。';

  @override
  String get filterByTags => '依標籤篩選';

  @override
  String get filterByTagsDescription => '點擊頂部的任何標籤以篩選訊息。點擊「全部」查看所有訊息。';

  @override
  String get searchMessages => '搜尋訊息';

  @override
  String get searchMessagesDescription => '點擊右上角的搜尋圖示搜尋您的訊息。搜尋功能也可與標籤篩選器配合使用。';

  @override
  String get createNewTags => '建立新標籤';

  @override
  String get createNewTagsDescription =>
      '在標籤選擇區域，點擊「新標籤」建立自訂標籤（最多15個字元，最多10個標籤）。';

  @override
  String get editTags => '編輯標籤';

  @override
  String get editTagsDescription => '長按篩選行或標籤選擇區域中的任何標籤進行編輯或刪除。';

  @override
  String get deleteMessages => '刪除訊息';

  @override
  String get deleteMessagesDescription => '在任意訊息上向左滑動即可刪除。點一下提示列中的「復原」即可還原。';

  @override
  String get copyMessages => '複製訊息';

  @override
  String get copyMessagesDescription => '點擊任意訊息上的複製圖示將其文字複製到剪貼簿。';

  @override
  String get openLinks => '開啟連結';

  @override
  String get openLinksDescription => '長按包含連結（https:// 或 http://）的任何訊息以在瀏覽器中開啟。';

  @override
  String get exportImport => '匯出和匯入';

  @override
  String get exportImportDescription => '使用右上角的選單（⋮）將資料匯出為CSV或從CSV檔案匯入。';

  @override
  String get manageMessageTags => '管理訊息標籤';

  @override
  String get manageMessageTagsDescription => '點擊任意訊息上的「更多選項」圖示（⋮）新增或移除標籤。';

  @override
  String get gotIt => '知道了！';

  @override
  String get searchMessagesHint => '搜尋訊息...';

  @override
  String get helpTutorial => '說明和教學';

  @override
  String get exportData => '匯出資料';

  @override
  String get importData => '匯入資料';

  @override
  String get noMessagesYet => '還沒有訊息。開始輸入吧！';

  @override
  String get noMatchingMessages => '沒有符合的訊息';

  @override
  String get messageDeleted => '訊息已刪除';

  @override
  String get undo => '復原';

  @override
  String get selectTags => '選擇標籤：';

  @override
  String get newTag => '新標籤';

  @override
  String get tagMessage => '標記訊息';

  @override
  String get hideTags => '隱藏標籤';

  @override
  String get typeYourMessage => '輸入您的訊息...';

  @override
  String get manageTags => '管理標籤';

  @override
  String get edit => '編輯';

  @override
  String get cancel => '取消';

  @override
  String get save => '儲存';

  @override
  String get delete => '刪除';

  @override
  String get editMessage => '編輯訊息';

  @override
  String get editYourMessage => '編輯您的訊息...';

  @override
  String get messageUpdated => '訊息已更新';

  @override
  String get messageCannotBeEmpty => '訊息不能為空';

  @override
  String get createNewTag => '建立新標籤';

  @override
  String get enterTagName => '輸入標籤名稱（最多15個字元）';

  @override
  String get maximumTagsAllowed => '最多允許10個標籤';

  @override
  String get create => '建立';

  @override
  String get editTag => '編輯標籤';

  @override
  String get deleteTag => '刪除標籤';

  @override
  String deleteTagConfirmation(String tag) {
    return '您確定要刪除「$tag」嗎？這將從所有訊息中刪除該標籤。';
  }

  @override
  String tagDeleted(String tag) {
    return '標籤「$tag」已刪除';
  }

  @override
  String get messageCopiedToClipboard => '訊息已複製到剪貼簿';

  @override
  String couldNotOpenUrl(String url) {
    return '無法開啟 $url';
  }

  @override
  String errorOpeningLink(String error) {
    return '開啟連結時發生錯誤：$error';
  }

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get exportSuccess => '資料匯出成功！';

  @override
  String exportFailed(String error) {
    return '匯出失敗：$error';
  }

  @override
  String saveAppExport(String appName) {
    return '儲存 $appName 匯出';
  }

  @override
  String get csvFileEmpty => 'CSV檔案為空';

  @override
  String get importDataTitle => '匯入資料';

  @override
  String get importDataConfirmation => '這將取代所有目前的訊息和標籤。您確定要繼續嗎？';

  @override
  String get import => '匯入';

  @override
  String get onlyFirstTagsImported => '僅匯入了前10個標籤（最大限制）';

  @override
  String dataImportedSuccessfully(int count) {
    return '資料匯入成功！（$count 則訊息）';
  }

  @override
  String importFailed(String error) {
    return '匯入失敗：$error';
  }

  @override
  String get all => '全部';

  @override
  String get work => '工作';

  @override
  String get personal => '個人';

  @override
  String get ideas => '想法';

  @override
  String get health => '健康';

  @override
  String get finance => '財務';

  @override
  String get other => '其他';

  @override
  String get shareViaQrCode => '透過QR碼分享';

  @override
  String get scanQrCode => '掃描QR碼';

  @override
  String get close => '關閉';

  @override
  String get chooseThemeColor => '選擇主題顏色';

  @override
  String get customColor => '自訂顏色';

  @override
  String get apply => '套用';

  @override
  String get brightness => '亮度：';

  @override
  String get noDataToShare => '沒有可分享的資料';

  @override
  String failedToGenerateQrCode(String error) {
    return '產生QR碼失敗：$error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return '匯入QR碼資料失敗：$error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'IPFS雜湊：$hash\n\n掃描QR碼以匯入資料';
  }

  @override
  String get scanQrCodeToImport => '掃描QR碼以匯入資料';

  @override
  String get dataTooLargeForQrCode => '資料太大，無法產生QR碼。請改用匯出/匯入功能。';

  @override
  String get shareViaQrCodeDescription =>
      '透過QR碼分享IPFS連結來共享您的資料。其他人可以掃描QR碼從IPFS網路匯入您的資料。';

  @override
  String get scanQrCodeDescription => '掃描包含IPFS連結的QR碼，從IPFS網路匯入資料。';

  @override
  String get changeThemeColor => '更改主題顏色';

  @override
  String get changeTagColor => '更改標籤顏色';

  @override
  String get copyMessage => '複製訊息';

  @override
  String get cameraError => '相機錯誤';

  @override
  String get pleaseGrantCameraPermission => '請在設定中授予相機權限';

  @override
  String get drawing => '繪圖';

  @override
  String get drawingEmpty => '繪圖為空';

  @override
  String get drawingNotFound => '未找到繪圖';

  @override
  String get clear => '清除';

  @override
  String get formatBold => '粗體';

  @override
  String get formatItalic => '斜體';

  @override
  String get photos => '相片';

  @override
  String get photoAccessDenied => '已拒絕相片存取。請在設定中允許。';

  @override
  String get photoPickerFailed => '無法開啟相片選擇器';

  @override
  String get changeAppIcon => '更換應用程式圖示';

  @override
  String get chooseAppIcon => '選擇應用程式圖示';

  @override
  String get chooseAppIconHint => '選擇在主畫面上顯示的圖示。';

  @override
  String get appIconDefaultDesc => 'JotMsg 預設圖示';

  @override
  String get appIconAlternateDesc => '備選風格圖示';

  @override
  String get appIconAlternate2 => '備選 2';

  @override
  String get appIconAlternate2Desc => '第二個備選圖示';

  @override
  String get appIconChangeNotSupported => '此裝置不支援更換應用程式圖示。';

  @override
  String get appIconDefault => '預設';

  @override
  String get appIconAlternate => '備選';

  @override
  String get appIconChanged => '已更換應用程式圖示。';
}
