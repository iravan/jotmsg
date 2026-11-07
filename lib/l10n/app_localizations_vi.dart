// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return 'Chào mừng đến với $appName!';
  }

  @override
  String get createMessages => 'Tạo Tin Nhắn';

  @override
  String get createMessagesDescription =>
      'Nhập tin nhắn của bạn vào ô nhập liệu ở dưới và nhấn nút gửi để lưu.';

  @override
  String get tagMessages => 'Gắn Thẻ Tin Nhắn';

  @override
  String get tagMessagesDescription =>
      'Nhấn \"Gắn thẻ tin nhắn\" phía trên ô nhập liệu để gán thẻ cho tin nhắn của bạn. Bạn có thể chọn nhiều thẻ cho mỗi tin nhắn.';

  @override
  String get filterByTags => 'Lọc theo Thẻ';

  @override
  String get filterByTagsDescription =>
      'Nhấn vào bất kỳ thẻ nào ở trên cùng để lọc tin nhắn. Nhấn \"Tất cả\" để xem tất cả tin nhắn.';

  @override
  String get searchMessages => 'Tìm Kiếm Tin Nhắn';

  @override
  String get searchMessagesDescription =>
      'Nhấn biểu tượng tìm kiếm ở góc trên bên phải để tìm kiếm trong tin nhắn của bạn. Tìm kiếm cũng hoạt động với bộ lọc thẻ.';

  @override
  String get createNewTags => 'Tạo Thẻ Mới';

  @override
  String get createNewTagsDescription =>
      'Trong khu vực chọn thẻ, nhấn \"Thẻ Mới\" để tạo thẻ tùy chỉnh (tối đa 15 ký tự, tối đa 10 thẻ).';

  @override
  String get editTags => 'Chỉnh Sửa Thẻ';

  @override
  String get editTagsDescription =>
      'Nhấn giữ bất kỳ thẻ nào trong hàng bộ lọc hoặc khu vực chọn thẻ để chỉnh sửa hoặc xóa.';

  @override
  String get deleteMessages => 'Xóa Tin Nhắn';

  @override
  String get deleteMessagesDescription =>
      'Vuốt sang trái trên tin nhắn để xóa. Chạm Hoàn tác trên thanh thông báo để khôi phục.';

  @override
  String get copyMessages => 'Sao Chép Tin Nhắn';

  @override
  String get copyMessagesDescription =>
      'Nhấn biểu tượng sao chép trên bất kỳ tin nhắn nào để sao chép văn bản vào clipboard.';

  @override
  String get openLinks => 'Mở Liên Kết';

  @override
  String get openLinksDescription =>
      'Nhấn giữ bất kỳ tin nhắn nào chứa liên kết (https:// hoặc http://) để mở trong trình duyệt của bạn.';

  @override
  String get exportImport => 'Xuất và Nhập';

  @override
  String get exportImportDescription =>
      'Sử dụng menu (⋮) ở góc trên bên phải để xuất dữ liệu của bạn dưới dạng CSV hoặc nhập từ tệp CSV.';

  @override
  String get manageMessageTags => 'Quản Lý Thẻ Tin Nhắn';

  @override
  String get manageMessageTagsDescription =>
      'Nhấn biểu tượng \"tùy chọn khác\" (⋮) trên bất kỳ tin nhắn nào để thêm hoặc xóa thẻ.';

  @override
  String get gotIt => 'Đã hiểu!';

  @override
  String get searchMessagesHint => 'Tìm kiếm tin nhắn...';

  @override
  String get helpTutorial => 'Trợ Giúp và Hướng Dẫn';

  @override
  String get exportData => 'Xuất Dữ Liệu';

  @override
  String get importData => 'Nhập Dữ Liệu';

  @override
  String get noMessagesYet => 'Chưa có tin nhắn nào. Bắt đầu nhập!';

  @override
  String get noMatchingMessages => 'Không có tin nhắn phù hợp';

  @override
  String get messageDeleted => 'Đã xóa tin nhắn';

  @override
  String get undo => 'Hoàn tác';

  @override
  String get selectTags => 'Chọn thẻ:';

  @override
  String get newTag => 'Thẻ Mới';

  @override
  String get tagMessage => 'Gắn thẻ tin nhắn';

  @override
  String get hideTags => 'Ẩn thẻ';

  @override
  String get typeYourMessage => 'Nhập tin nhắn của bạn...';

  @override
  String get manageTags => 'Quản Lý Thẻ';

  @override
  String get edit => 'Chỉnh Sửa';

  @override
  String get cancel => 'Hủy';

  @override
  String get save => 'Lưu';

  @override
  String get delete => 'Xóa';

  @override
  String get editMessage => 'Chỉnh Sửa Tin Nhắn';

  @override
  String get editYourMessage => 'Chỉnh sửa tin nhắn của bạn...';

  @override
  String get messageUpdated => 'Tin nhắn đã được cập nhật';

  @override
  String get messageCannotBeEmpty => 'Tin nhắn không thể để trống';

  @override
  String get createNewTag => 'Tạo Thẻ Mới';

  @override
  String get enterTagName => 'Nhập tên thẻ (tối đa 15 ký tự)';

  @override
  String get maximumTagsAllowed => 'Cho phép tối đa 10 thẻ';

  @override
  String get create => 'Tạo';

  @override
  String get editTag => 'Chỉnh Sửa Thẻ';

  @override
  String get deleteTag => 'Xóa Thẻ';

  @override
  String deleteTagConfirmation(String tag) {
    return 'Bạn có chắc chắn muốn xóa \"$tag\"? Điều này sẽ xóa thẻ khỏi tất cả tin nhắn.';
  }

  @override
  String tagDeleted(String tag) {
    return 'Thẻ \"$tag\" đã được xóa';
  }

  @override
  String get messageCopiedToClipboard =>
      'Tin nhắn đã được sao chép vào clipboard';

  @override
  String couldNotOpenUrl(String url) {
    return 'Không thể mở $url';
  }

  @override
  String errorOpeningLink(String error) {
    return 'Lỗi khi mở liên kết: $error';
  }

  @override
  String get today => 'Hôm nay';

  @override
  String get yesterday => 'Hôm qua';

  @override
  String get exportSuccess => 'Xuất dữ liệu thành công!';

  @override
  String exportFailed(String error) {
    return 'Xuất thất bại: $error';
  }

  @override
  String saveAppExport(String appName) {
    return 'Lưu Xuất $appName';
  }

  @override
  String get csvFileEmpty => 'Tệp CSV trống';

  @override
  String get importDataTitle => 'Nhập Dữ Liệu';

  @override
  String get importDataConfirmation =>
      'Điều này sẽ thay thế tất cả tin nhắn và thẻ hiện tại. Bạn có chắc chắn muốn tiếp tục?';

  @override
  String get import => 'Nhập';

  @override
  String get onlyFirstTagsImported =>
      'Chỉ nhập 10 thẻ đầu tiên (giới hạn tối đa)';

  @override
  String dataImportedSuccessfully(int count) {
    return 'Nhập dữ liệu thành công! ($count tin nhắn)';
  }

  @override
  String importFailed(String error) {
    return 'Nhập thất bại: $error';
  }

  @override
  String get all => 'Tất cả';

  @override
  String get work => 'Công việc';

  @override
  String get personal => 'Cá nhân';

  @override
  String get ideas => 'Ý tưởng';

  @override
  String get health => 'Sức khỏe';

  @override
  String get finance => 'Tài chính';

  @override
  String get other => 'Khác';

  @override
  String get shareViaQrCode => 'Chia sẻ qua QR Code';

  @override
  String get scanQrCode => 'Quét QR Code';

  @override
  String get close => 'Đóng';

  @override
  String get chooseThemeColor => 'Chọn màu chủ đề';

  @override
  String get customColor => 'Màu tùy chỉnh';

  @override
  String get apply => 'Áp dụng';

  @override
  String get brightness => 'Độ sáng:';

  @override
  String get noDataToShare => 'Không có dữ liệu để chia sẻ';

  @override
  String failedToGenerateQrCode(String error) {
    return 'Tạo QR Code thất bại: $error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return 'Nhập dữ liệu QR Code thất bại: $error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'IPFS Hash: $hash\n\nQuét QR Code để nhập dữ liệu';
  }

  @override
  String get scanQrCodeToImport => 'Quét QR Code để nhập dữ liệu';

  @override
  String get dataTooLargeForQrCode =>
      'Dữ liệu quá lớn cho QR Code. Vui lòng sử dụng xuất/nhập thay thế.';

  @override
  String get shareViaQrCodeDescription =>
      'Chia sẻ dữ liệu của bạn qua liên kết IPFS được mã hóa trong QR Code. Người khác có thể quét QR Code để nhập dữ liệu của bạn từ mạng IPFS.';

  @override
  String get scanQrCodeDescription =>
      'Quét QR Code chứa liên kết IPFS để nhập dữ liệu từ mạng IPFS.';

  @override
  String get changeThemeColor => 'Thay đổi màu chủ đề';

  @override
  String get changeTagColor => 'Đổi màu thẻ';

  @override
  String get copyMessage => 'Sao chép tin nhắn';

  @override
  String get cameraError => 'Lỗi camera';

  @override
  String get pleaseGrantCameraPermission =>
      'Vui lòng cấp quyền camera trong Cài đặt';

  @override
  String get drawing => 'Vẽ';

  @override
  String get drawingEmpty => 'Bản vẽ trống';

  @override
  String get drawingNotFound => 'Không tìm thấy bản vẽ';

  @override
  String get clear => 'Xóa';

  @override
  String get formatBold => 'Đậm';

  @override
  String get formatItalic => 'Nghiêng';

  @override
  String get photos => 'Ảnh';

  @override
  String get photoAccessDenied =>
      'Từ chối truy cập ảnh. Vui lòng cho phép trong Cài đặt.';

  @override
  String get photoPickerFailed => 'Không thể mở bộ chọn ảnh';

  @override
  String get changeAppIcon => 'Đổi biểu tượng ứng dụng';

  @override
  String get chooseAppIcon => 'Chọn biểu tượng ứng dụng';

  @override
  String get chooseAppIconHint =>
      'Chọn biểu tượng hiển thị trên màn hình chính.';

  @override
  String get appIconDefaultDesc => 'Biểu tượng JotMsg mặc định';

  @override
  String get appIconAlternateDesc => 'Biểu tượng kiểu thay thế';

  @override
  String get appIconAlternate2 => 'Thay thế 2';

  @override
  String get appIconAlternate2Desc => 'Biểu tượng thay thế thứ hai';

  @override
  String get appIconChangeNotSupported =>
      'Thiết bị này không hỗ trợ đổi biểu tượng ứng dụng.';

  @override
  String get appIconDefault => 'Mặc định';

  @override
  String get appIconAlternate => 'Thay thế';

  @override
  String get appIconChanged => 'Đã đổi biểu tượng ứng dụng.';
}
