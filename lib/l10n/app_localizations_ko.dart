// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return '$appName에 오신 것을 환영합니다!';
  }

  @override
  String get createMessages => '메시지 만들기';

  @override
  String get createMessagesDescription =>
      '하단의 입력 상자에 메시지를 입력하고 전송 버튼을 탭하여 저장합니다.';

  @override
  String get tagMessages => '메시지에 태그 지정';

  @override
  String get tagMessagesDescription =>
      '입력 상자 위의 \"메시지에 태그 지정\"을 탭하여 메시지에 태그를 할당합니다. 메시지당 여러 태그를 선택할 수 있습니다.';

  @override
  String get filterByTags => '태그로 필터링';

  @override
  String get filterByTagsDescription =>
      '상단의 태그를 탭하여 메시지를 필터링합니다. \"전체\"를 탭하여 모든 메시지를 봅니다.';

  @override
  String get searchMessages => '메시지 검색';

  @override
  String get searchMessagesDescription =>
      '오른쪽 상단의 검색 아이콘을 탭하여 메시지를 검색합니다. 검색은 태그 필터와도 작동합니다.';

  @override
  String get createNewTags => '새 태그 만들기';

  @override
  String get createNewTagsDescription =>
      '태그 선택 영역에서 \"새 태그\"를 탭하여 사용자 정의 태그를 만듭니다(최대 15자, 최대 10개 태그).';

  @override
  String get editTags => '태그 편집';

  @override
  String get editTagsDescription => '필터 행 또는 태그 선택 영역의 태그를 길게 눌러 편집하거나 삭제합니다.';

  @override
  String get deleteMessages => '메시지 삭제';

  @override
  String get deleteMessagesDescription =>
      '메시지를 왼쪽으로 스와이프하여 삭제합니다. 스낵바에서 실행 취소를 탭하면 복원할 수 있습니다.';

  @override
  String get copyMessages => '메시지 복사';

  @override
  String get copyMessagesDescription => '메시지의 복사 아이콘을 탭하여 텍스트를 클립보드에 복사합니다.';

  @override
  String get openLinks => '링크 열기';

  @override
  String get openLinksDescription =>
      '링크(https:// 또는 http://)가 포함된 메시지를 길게 눌러 브라우저에서 엽니다.';

  @override
  String get exportImport => '내보내기 및 가져오기';

  @override
  String get exportImportDescription =>
      '오른쪽 상단의 메뉴(⋮)를 사용하여 데이터를 CSV로 내보내거나 CSV 파일에서 가져옵니다.';

  @override
  String get manageMessageTags => '메시지 태그 관리';

  @override
  String get manageMessageTagsDescription =>
      '메시지의 \"추가 옵션\" 아이콘(⋮)을 탭하여 태그를 추가하거나 제거합니다.';

  @override
  String get gotIt => '알겠습니다!';

  @override
  String get searchMessagesHint => '메시지 검색...';

  @override
  String get helpTutorial => '도움말 및 튜토리얼';

  @override
  String get exportData => '데이터 내보내기';

  @override
  String get importData => '데이터 가져오기';

  @override
  String get noMessagesYet => '아직 메시지가 없습니다. 입력을 시작하세요!';

  @override
  String get noMatchingMessages => '일치하는 메시지가 없습니다';

  @override
  String get messageDeleted => '메시지가 삭제되었습니다';

  @override
  String get undo => '실행 취소';

  @override
  String get selectTags => '태그 선택:';

  @override
  String get newTag => '새 태그';

  @override
  String get tagMessage => '메시지에 태그 지정';

  @override
  String get hideTags => '태그 숨기기';

  @override
  String get typeYourMessage => '메시지를 입력하세요...';

  @override
  String get manageTags => '태그 관리';

  @override
  String get edit => '편집';

  @override
  String get cancel => '취소';

  @override
  String get save => '저장';

  @override
  String get delete => '삭제';

  @override
  String get editMessage => '메시지 편집';

  @override
  String get editYourMessage => '메시지를 편집하세요...';

  @override
  String get messageUpdated => '메시지가 업데이트되었습니다';

  @override
  String get messageCannotBeEmpty => '메시지는 비워둘 수 없습니다';

  @override
  String get createNewTag => '새 태그 만들기';

  @override
  String get enterTagName => '태그 이름 입력(최대 15자)';

  @override
  String get maximumTagsAllowed => '최대 10개의 태그가 허용됩니다';

  @override
  String get create => '만들기';

  @override
  String get editTag => '태그 편집';

  @override
  String get deleteTag => '태그 삭제';

  @override
  String deleteTagConfirmation(String tag) {
    return '\"$tag\"을(를) 삭제하시겠습니까? 이렇게 하면 모든 메시지에서 태그가 제거됩니다.';
  }

  @override
  String tagDeleted(String tag) {
    return '태그 \"$tag\"이(가) 삭제되었습니다';
  }

  @override
  String get messageCopiedToClipboard => '메시지가 클립보드에 복사되었습니다';

  @override
  String couldNotOpenUrl(String url) {
    return '$url을(를) 열 수 없습니다';
  }

  @override
  String errorOpeningLink(String error) {
    return '링크를 여는 중 오류 발생: $error';
  }

  @override
  String get today => '오늘';

  @override
  String get yesterday => '어제';

  @override
  String get exportSuccess => '데이터가 성공적으로 내보내졌습니다!';

  @override
  String exportFailed(String error) {
    return '내보내기 실패: $error';
  }

  @override
  String saveAppExport(String appName) {
    return '$appName 내보내기 저장';
  }

  @override
  String get csvFileEmpty => 'CSV 파일이 비어 있습니다';

  @override
  String get importDataTitle => '데이터 가져오기';

  @override
  String get importDataConfirmation =>
      '이렇게 하면 현재의 모든 메시지와 태그가 교체됩니다. 계속하시겠습니까?';

  @override
  String get import => '가져오기';

  @override
  String get onlyFirstTagsImported => '처음 10개의 태그만 가져왔습니다(최대 제한)';

  @override
  String dataImportedSuccessfully(int count) {
    return '데이터가 성공적으로 가져왔습니다! ($count개 메시지)';
  }

  @override
  String importFailed(String error) {
    return '가져오기 실패: $error';
  }

  @override
  String get all => '전체';

  @override
  String get work => '업무';

  @override
  String get personal => '개인';

  @override
  String get ideas => '아이디어';

  @override
  String get health => '건강';

  @override
  String get finance => '재정';

  @override
  String get other => '기타';

  @override
  String get shareViaQrCode => 'QR 코드로 공유';

  @override
  String get scanQrCode => 'QR 코드 스캔';

  @override
  String get close => '닫기';

  @override
  String get chooseThemeColor => '테마 색상 선택';

  @override
  String get customColor => '사용자 정의 색상';

  @override
  String get apply => '적용';

  @override
  String get brightness => '밝기:';

  @override
  String get noDataToShare => '공유할 데이터가 없습니다';

  @override
  String failedToGenerateQrCode(String error) {
    return 'QR 코드 생성 실패: $error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return 'QR 코드 데이터 가져오기 실패: $error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'IPFS 해시: $hash\n\nQR 코드를 스캔하여 데이터 가져오기';
  }

  @override
  String get scanQrCodeToImport => 'QR 코드를 스캔하여 데이터 가져오기';

  @override
  String get dataTooLargeForQrCode =>
      '데이터가 너무 커서 QR 코드로 만들 수 없습니다. 대신 내보내기/가져오기를 사용하세요.';

  @override
  String get shareViaQrCodeDescription =>
      'QR 코드에 인코딩된 IPFS 링크를 통해 데이터를 공유합니다. 다른 사람은 QR 코드를 스캔하여 IPFS 네트워크에서 데이터를 가져올 수 있습니다.';

  @override
  String get scanQrCodeDescription =>
      'IPFS 링크가 포함된 QR 코드를 스캔하여 IPFS 네트워크에서 데이터를 가져옵니다.';

  @override
  String get changeThemeColor => '테마 색상 변경';

  @override
  String get changeTagColor => '태그 색상 변경';

  @override
  String get copyMessage => '메시지 복사';

  @override
  String get cameraError => '카메라 오류';

  @override
  String get pleaseGrantCameraPermission => '설정에서 카메라 권한을 부여해주세요';

  @override
  String get drawing => '그리기';

  @override
  String get drawingEmpty => '그리기가 비어 있습니다';

  @override
  String get drawingNotFound => '그리기를 찾을 수 없습니다';

  @override
  String get clear => '지우기';

  @override
  String get formatBold => '굵게';

  @override
  String get formatItalic => '기울임';

  @override
  String get photos => '사진';

  @override
  String get photoAccessDenied => '사진 액세스가 거부되었습니다. 설정에서 허용해 주세요.';

  @override
  String get photoPickerFailed => '사진 선택기를 열 수 없습니다';

  @override
  String get changeAppIcon => '앱 아이콘 변경';

  @override
  String get chooseAppIcon => '앱 아이콘 선택';

  @override
  String get chooseAppIconHint => '홈 화면에 표시할 아이콘을 선택하세요.';

  @override
  String get appIconDefaultDesc => 'JotMsg 기본 아이콘';

  @override
  String get appIconAlternateDesc => '대체 스타일 아이콘';

  @override
  String get appIconAlternate2 => '대체 2';

  @override
  String get appIconAlternate2Desc => '두 번째 대체 아이콘';

  @override
  String get appIconChangeNotSupported => '이 기기에서는 앱 아이콘 변경을 지원하지 않습니다.';

  @override
  String get appIconDefault => '기본';

  @override
  String get appIconAlternate => '대체';

  @override
  String get appIconChanged => '앱 아이콘이 변경되었습니다.';
}
