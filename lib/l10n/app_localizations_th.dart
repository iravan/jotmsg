// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return 'ยินดีต้อนรับสู่ $appName!';
  }

  @override
  String get createMessages => 'สร้างข้อความ';

  @override
  String get createMessagesDescription =>
      'พิมพ์ข้อความของคุณในช่องป้อนข้อมูลด้านล่างและแตะปุ่มส่งเพื่อบันทึก';

  @override
  String get tagMessages => 'ติดแท็กข้อความ';

  @override
  String get tagMessagesDescription =>
      'แตะ \"ติดแท็กข้อความ\" เหนือช่องป้อนข้อมูลเพื่อกำหนดแท็กให้กับข้อความของคุณ คุณสามารถเลือกหลายแท็กต่อข้อความ';

  @override
  String get filterByTags => 'กรองตามแท็ก';

  @override
  String get filterByTagsDescription =>
      'แตะแท็กใดๆ ที่ด้านบนเพื่อกรองข้อความ แตะ \"ทั้งหมด\" เพื่อดูข้อความทั้งหมด';

  @override
  String get searchMessages => 'ค้นหาข้อความ';

  @override
  String get searchMessagesDescription =>
      'แตะไอคอนค้นหาที่มุมขวาบนเพื่อค้นหาในข้อความของคุณ การค้นหายังทำงานกับตัวกรองแท็กด้วย';

  @override
  String get createNewTags => 'สร้างแท็กใหม่';

  @override
  String get createNewTagsDescription =>
      'ในพื้นที่เลือกแท็ก แตะ \"แท็กใหม่\" เพื่อสร้างแท็กที่กำหนดเอง (สูงสุด 15 ตัวอักษร สูงสุด 10 แท็ก)';

  @override
  String get editTags => 'แก้ไขแท็ก';

  @override
  String get editTagsDescription =>
      'กดค้างที่แท็กใดๆ ในแถบตัวกรองหรือพื้นที่เลือกแท็กเพื่อแก้ไขหรือลบ';

  @override
  String get deleteMessages => 'ลบข้อความ';

  @override
  String get deleteMessagesDescription =>
      'ปัดไปทางซ้ายบนข้อความเพื่อลบ แตะเลิกทำบนแถบแจ้งเตือนเพื่อกู้คืน';

  @override
  String get copyMessages => 'คัดลอกข้อความ';

  @override
  String get copyMessagesDescription =>
      'แตะไอคอนคัดลอกบนข้อความใดๆ เพื่อคัดลอกข้อความไปยังคลิปบอร์ด';

  @override
  String get openLinks => 'เปิดลิงก์';

  @override
  String get openLinksDescription =>
      'กดค้างที่ข้อความใดๆ ที่มีลิงก์ (https:// หรือ http://) เพื่อเปิดในเบราว์เซอร์ของคุณ';

  @override
  String get exportImport => 'ส่งออกและนำเข้า';

  @override
  String get exportImportDescription =>
      'ใช้เมนู (⋮) ที่มุมขวาบนเพื่อส่งออกข้อมูลเป็น CSV หรือนำเข้าจากไฟล์ CSV';

  @override
  String get manageMessageTags => 'จัดการแท็กข้อความ';

  @override
  String get manageMessageTagsDescription =>
      'แตะไอคอน \"ตัวเลือกเพิ่มเติม\" (⋮) บนข้อความใดๆ เพื่อเพิ่มหรือลบแท็ก';

  @override
  String get gotIt => 'เข้าใจแล้ว!';

  @override
  String get searchMessagesHint => 'ค้นหาข้อความ...';

  @override
  String get helpTutorial => 'ความช่วยเหลือและบทช่วยสอน';

  @override
  String get exportData => 'ส่งออกข้อมูล';

  @override
  String get importData => 'นำเข้าข้อมูล';

  @override
  String get noMessagesYet => 'ยังไม่มีข้อความ เริ่มพิมพ์เลย!';

  @override
  String get noMatchingMessages => 'ไม่มีข้อความที่ตรงกัน';

  @override
  String get messageDeleted => 'ลบข้อความแล้ว';

  @override
  String get undo => 'เลิกทำ';

  @override
  String get selectTags => 'เลือกแท็ก:';

  @override
  String get newTag => 'แท็กใหม่';

  @override
  String get tagMessage => 'ติดแท็กข้อความ';

  @override
  String get hideTags => 'ซ่อนแท็ก';

  @override
  String get typeYourMessage => 'พิมพ์ข้อความของคุณ...';

  @override
  String get manageTags => 'จัดการแท็ก';

  @override
  String get edit => 'แก้ไข';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get save => 'บันทึก';

  @override
  String get delete => 'ลบ';

  @override
  String get editMessage => 'แก้ไขข้อความ';

  @override
  String get editYourMessage => 'แก้ไขข้อความของคุณ...';

  @override
  String get messageUpdated => 'อัปเดตข้อความแล้ว';

  @override
  String get messageCannotBeEmpty => 'ข้อความไม่สามารถว่างได้';

  @override
  String get createNewTag => 'สร้างแท็กใหม่';

  @override
  String get enterTagName => 'ป้อนชื่อแท็ก (สูงสุด 15 ตัวอักษร)';

  @override
  String get maximumTagsAllowed => 'อนุญาตสูงสุด 10 แท็ก';

  @override
  String get create => 'สร้าง';

  @override
  String get editTag => 'แก้ไขแท็ก';

  @override
  String get deleteTag => 'ลบแท็ก';

  @override
  String deleteTagConfirmation(String tag) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ \"$tag\"? สิ่งนี้จะลบแท็กออกจากข้อความทั้งหมด';
  }

  @override
  String tagDeleted(String tag) {
    return 'ลบแท็ก \"$tag\" แล้ว';
  }

  @override
  String get messageCopiedToClipboard => 'คัดลอกข้อความไปยังคลิปบอร์ดแล้ว';

  @override
  String couldNotOpenUrl(String url) {
    return 'ไม่สามารถเปิด $url ได้';
  }

  @override
  String errorOpeningLink(String error) {
    return 'เกิดข้อผิดพลาดในการเปิดลิงก์: $error';
  }

  @override
  String get today => 'วันนี้';

  @override
  String get yesterday => 'เมื่อวาน';

  @override
  String get exportSuccess => 'ส่งออกข้อมูลสำเร็จ!';

  @override
  String exportFailed(String error) {
    return 'ส่งออกล้มเหลว: $error';
  }

  @override
  String saveAppExport(String appName) {
    return 'บันทึกการส่งออก $appName';
  }

  @override
  String get csvFileEmpty => 'ไฟล์ CSV ว่างเปล่า';

  @override
  String get importDataTitle => 'นำเข้าข้อมูล';

  @override
  String get importDataConfirmation =>
      'สิ่งนี้จะแทนที่ข้อความและแท็กปัจจุบันทั้งหมด คุณแน่ใจหรือไม่ว่าต้องการดำเนินการต่อ?';

  @override
  String get import => 'นำเข้า';

  @override
  String get onlyFirstTagsImported => 'นำเข้าเฉพาะ 10 แท็กแรก (ขีดจำกัดสูงสุด)';

  @override
  String dataImportedSuccessfully(int count) {
    return 'นำเข้าข้อมูลสำเร็จ! ($count ข้อความ)';
  }

  @override
  String importFailed(String error) {
    return 'นำเข้าล้มเหลว: $error';
  }

  @override
  String get all => 'ทั้งหมด';

  @override
  String get work => 'งาน';

  @override
  String get personal => 'ส่วนตัว';

  @override
  String get ideas => 'ไอเดีย';

  @override
  String get health => 'สุขภาพ';

  @override
  String get finance => 'การเงิน';

  @override
  String get other => 'อื่นๆ';

  @override
  String get shareViaQrCode => 'แชร์ผ่าน QR Code';

  @override
  String get scanQrCode => 'สแกน QR Code';

  @override
  String get close => 'ปิด';

  @override
  String get chooseThemeColor => 'เลือกสีธีม';

  @override
  String get customColor => 'สีที่กำหนดเอง';

  @override
  String get apply => 'ใช้';

  @override
  String get brightness => 'ความสว่าง:';

  @override
  String get noDataToShare => 'ไม่มีข้อมูลที่จะแชร์';

  @override
  String failedToGenerateQrCode(String error) {
    return 'สร้าง QR Code ล้มเหลว: $error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return 'นำเข้าข้อมูล QR Code ล้มเหลว: $error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'IPFS Hash: $hash\n\nสแกน QR Code เพื่อนำเข้าข้อมูล';
  }

  @override
  String get scanQrCodeToImport => 'สแกน QR Code เพื่อนำเข้าข้อมูล';

  @override
  String get dataTooLargeForQrCode =>
      'ข้อมูลใหญ่เกินไปสำหรับ QR Code กรุณาใช้การส่งออก/นำเข้าแทน';

  @override
  String get shareViaQrCodeDescription =>
      'แชร์ข้อมูลของคุณผ่านลิงก์ IPFS ที่เข้ารหัสใน QR Code คนอื่นสามารถสแกน QR Code เพื่อนำเข้าข้อมูลของคุณจากเครือข่าย IPFS';

  @override
  String get scanQrCodeDescription =>
      'สแกน QR Code ที่มีลิงก์ IPFS เพื่อนำเข้าข้อมูลจากเครือข่าย IPFS';

  @override
  String get changeThemeColor => 'เปลี่ยนสีธีม';

  @override
  String get changeTagColor => 'เปลี่ยนสีแท็ก';

  @override
  String get copyMessage => 'คัดลอกข้อความ';

  @override
  String get cameraError => 'ข้อผิดพลาดของกล้อง';

  @override
  String get pleaseGrantCameraPermission => 'กรุณาให้สิทธิ์กล้องในการตั้งค่า';

  @override
  String get drawing => 'การวาด';

  @override
  String get drawingEmpty => 'การวาดว่างเปล่า';

  @override
  String get drawingNotFound => 'ไม่พบการวาด';

  @override
  String get clear => 'ล้าง';

  @override
  String get formatBold => 'ตัวหนา';

  @override
  String get formatItalic => 'ตัวเอียง';

  @override
  String get photos => 'รูปภาพ';

  @override
  String get photoAccessDenied =>
      'ปฏิเสธการเข้าถึงรูปภาพ กรุณาอนุญาตในการตั้งค่า';

  @override
  String get photoPickerFailed => 'เปิดตัวเลือกรูปภาพไม่ได้';

  @override
  String get changeAppIcon => 'เปลี่ยนไอคอนแอป';

  @override
  String get chooseAppIcon => 'เลือกไอคอนแอป';

  @override
  String get chooseAppIconHint => 'เลือกไอคอนที่จะแสดงบนหน้าจอหลัก';

  @override
  String get appIconDefaultDesc => 'ไอคอน JotMsg ต้นฉบับ';

  @override
  String get appIconAlternateDesc => 'ไอคอนสไตล์ทางเลือก';

  @override
  String get appIconAlternate2 => 'ทางเลือก 2';

  @override
  String get appIconAlternate2Desc => 'ไอคอนทางเลือกที่สอง';

  @override
  String get appIconChangeNotSupported =>
      'การเปลี่ยนไอคอนแอปไม่รองรับบนอุปกรณ์นี้';

  @override
  String get appIconDefault => 'ค่าเริ่มต้น';

  @override
  String get appIconAlternate => 'ทางเลือก';

  @override
  String get appIconChanged => 'เปลี่ยนไอคอนแอปแล้ว';
}
