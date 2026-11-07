// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return '$appName में आपका स्वागत है!';
  }

  @override
  String get createMessages => 'संदेश बनाएं';

  @override
  String get createMessagesDescription =>
      'नीचे दिए गए इनपुट बॉक्स में अपना संदेश टाइप करें और इसे सहेजने के लिए भेजें बटन पर टैप करें।';

  @override
  String get tagMessages => 'संदेशों को टैग करें';

  @override
  String get tagMessagesDescription =>
      'अपने संदेशों को टैग असाइन करने के लिए इनपुट बॉक्स के ऊपर \"संदेश टैग करें\" पर टैप करें। आप प्रति संदेश कई टैग चुन सकते हैं।';

  @override
  String get filterByTags => 'टैग द्वारा फ़िल्टर करें';

  @override
  String get filterByTagsDescription =>
      'संदेशों को फ़िल्टर करने के लिए शीर्ष पर किसी भी टैग पर टैप करें। सभी संदेश देखने के लिए \"सभी\" पर टैप करें।';

  @override
  String get searchMessages => 'संदेश खोजें';

  @override
  String get searchMessagesDescription =>
      'अपने संदेशों में खोज करने के लिए ऊपरी दाएं कोने में खोज आइकन पर टैप करें। खोज टैग फ़िल्टर के साथ भी काम करती है।';

  @override
  String get createNewTags => 'नए टैग बनाएं';

  @override
  String get createNewTagsDescription =>
      'टैग चयन क्षेत्र में, कस्टम टैग बनाने के लिए \"नया टैग\" पर टैप करें (अधिकतम 15 वर्ण, अधिकतम 10 टैग)।';

  @override
  String get editTags => 'टैग संपादित करें';

  @override
  String get editTagsDescription =>
      'किसी टैग को संपादित या हटाने के लिए फ़िल्टर पंक्ति या टैग चयन क्षेत्र में किसी भी टैग को लंबे समय तक दबाएं।';

  @override
  String get deleteMessages => 'संदेश हटाएं';

  @override
  String get deleteMessagesDescription =>
      'किसी भी संदेश को हटाने के लिए बाईं ओर स्वाइप करें। पुनर्स्थापित करने के लिए स्नैकबार में पूर्ववत करें टैप करें।';

  @override
  String get copyMessages => 'संदेश कॉपी करें';

  @override
  String get copyMessagesDescription =>
      'किसी संदेश के टेक्स्ट को क्लिपबोर्ड पर कॉपी करने के लिए उस पर कॉपी आइकन पर टैप करें।';

  @override
  String get openLinks => 'लिंक खोलें';

  @override
  String get openLinksDescription =>
      'किसी लिंक (https:// या http://) वाले संदेश को लंबे समय तक दबाएं ताकि इसे अपने ब्राउज़र में खोल सकें।';

  @override
  String get exportImport => 'निर्यात और आयात';

  @override
  String get exportImportDescription =>
      'अपने डेटा को CSV के रूप में निर्यात करने या CSV फ़ाइल से आयात करने के लिए ऊपरी दाएं कोने में मेनू (⋮) का उपयोग करें।';

  @override
  String get manageMessageTags => 'संदेश टैग प्रबंधित करें';

  @override
  String get manageMessageTagsDescription =>
      'किसी संदेश पर टैग जोड़ने या हटाने के लिए \"अधिक विकल्प\" आइकन (⋮) पर टैप करें।';

  @override
  String get gotIt => 'समझ गया!';

  @override
  String get searchMessagesHint => 'संदेश खोजें...';

  @override
  String get helpTutorial => 'सहायता और ट्यूटोरियल';

  @override
  String get exportData => 'डेटा निर्यात करें';

  @override
  String get importData => 'डेटा आयात करें';

  @override
  String get noMessagesYet => 'अभी तक कोई संदेश नहीं। टाइप करना शुरू करें!';

  @override
  String get noMatchingMessages => 'कोई मेल खाते संदेश नहीं';

  @override
  String get messageDeleted => 'संदेश हटाया गया';

  @override
  String get undo => 'पूर्ववत करें';

  @override
  String get selectTags => 'टैग चुनें:';

  @override
  String get newTag => 'नया टैग';

  @override
  String get tagMessage => 'संदेश टैग करें';

  @override
  String get hideTags => 'टैग छुपाएं';

  @override
  String get typeYourMessage => 'अपना संदेश टाइप करें...';

  @override
  String get manageTags => 'टैग प्रबंधित करें';

  @override
  String get edit => 'संपादित करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get save => 'सहेजें';

  @override
  String get delete => 'हटाएं';

  @override
  String get editMessage => 'संदेश संपादित करें';

  @override
  String get editYourMessage => 'अपना संदेश संपादित करें...';

  @override
  String get messageUpdated => 'संदेश अपडेट किया गया';

  @override
  String get messageCannotBeEmpty => 'संदेश खाली नहीं हो सकता';

  @override
  String get createNewTag => 'नया टैग बनाएं';

  @override
  String get enterTagName => 'टैग नाम दर्ज करें (अधिकतम 15 वर्ण)';

  @override
  String get maximumTagsAllowed => 'अधिकतम 10 टैग की अनुमति है';

  @override
  String get create => 'बनाएं';

  @override
  String get editTag => 'टैग संपादित करें';

  @override
  String get deleteTag => 'टैग हटाएं';

  @override
  String deleteTagConfirmation(String tag) {
    return 'क्या आप वाकई \"$tag\" हटाना चाहते हैं? यह सभी संदेशों से टैग हटा देगा।';
  }

  @override
  String tagDeleted(String tag) {
    return 'टैग \"$tag\" हटा दिया गया';
  }

  @override
  String get messageCopiedToClipboard => 'संदेश क्लिपबोर्ड पर कॉपी किया गया';

  @override
  String couldNotOpenUrl(String url) {
    return '$url खोल नहीं सका';
  }

  @override
  String errorOpeningLink(String error) {
    return 'लिंक खोलने में त्रुटि: $error';
  }

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'कल';

  @override
  String get exportSuccess => 'डेटा सफलतापूर्वक निर्यात किया गया!';

  @override
  String exportFailed(String error) {
    return 'निर्यात विफल: $error';
  }

  @override
  String saveAppExport(String appName) {
    return '$appName निर्यात सहेजें';
  }

  @override
  String get csvFileEmpty => 'CSV फ़ाइल खाली है';

  @override
  String get importDataTitle => 'डेटा आयात करें';

  @override
  String get importDataConfirmation =>
      'यह सभी वर्तमान संदेशों और टैग को प्रतिस्थापित करेगा। क्या आप निश्चित रूप से जारी रखना चाहते हैं?';

  @override
  String get import => 'आयात करें';

  @override
  String get onlyFirstTagsImported =>
      'केवल पहले 10 टैग आयात किए गए (अधिकतम सीमा)';

  @override
  String dataImportedSuccessfully(int count) {
    return 'डेटा सफलतापूर्वक आयात किया गया! ($count संदेश)';
  }

  @override
  String importFailed(String error) {
    return 'आयात विफल: $error';
  }

  @override
  String get all => 'सभी';

  @override
  String get work => 'काम';

  @override
  String get personal => 'व्यक्तिगत';

  @override
  String get ideas => 'विचार';

  @override
  String get health => 'स्वास्थ्य';

  @override
  String get finance => 'वित्त';

  @override
  String get other => 'अन्य';

  @override
  String get shareViaQrCode => 'QR कोड के माध्यम से साझा करें';

  @override
  String get scanQrCode => 'QR कोड स्कैन करें';

  @override
  String get close => 'बंद करें';

  @override
  String get chooseThemeColor => 'थीम रंग चुनें';

  @override
  String get customColor => 'कस्टम रंग';

  @override
  String get apply => 'लागू करें';

  @override
  String get brightness => 'चमक:';

  @override
  String get noDataToShare => 'साझा करने के लिए कोई डेटा नहीं';

  @override
  String failedToGenerateQrCode(String error) {
    return 'QR कोड उत्पन्न करने में विफल: $error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return 'QR कोड डेटा आयात करने में विफल: $error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'IPFS हैश: $hash\n\nडेटा आयात करने के लिए QR कोड स्कैन करें';
  }

  @override
  String get scanQrCodeToImport => 'डेटा आयात करने के लिए QR कोड स्कैन करें';

  @override
  String get dataTooLargeForQrCode =>
      'QR कोड के लिए डेटा बहुत बड़ा है। कृपया इसके बजाय निर्यात/आयात का उपयोग करें।';

  @override
  String get shareViaQrCodeDescription =>
      'QR कोड में एन्कोड किए गए IPFS लिंक के माध्यम से अपना डेटा साझा करें। अन्य QR कोड को स्कैन करके IPFS नेटवर्क से आपका डेटा आयात कर सकते हैं।';

  @override
  String get scanQrCodeDescription =>
      'IPFS लिंक युक्त QR कोड स्कैन करके IPFS नेटवर्क से डेटा आयात करें।';

  @override
  String get changeThemeColor => 'थीम रंग बदलें';

  @override
  String get changeTagColor => 'टैग रंग बदलें';

  @override
  String get copyMessage => 'संदेश कॉपी करें';

  @override
  String get cameraError => 'कैमरा त्रुटि';

  @override
  String get pleaseGrantCameraPermission =>
      'कृपया सेटिंग्स में कैमरा अनुमति प्रदान करें';

  @override
  String get drawing => 'ड्राइंग';

  @override
  String get drawingEmpty => 'ड्राइंग खाली है';

  @override
  String get drawingNotFound => 'ड्राइंग नहीं मिली';

  @override
  String get clear => 'साफ़ करें';

  @override
  String get formatBold => 'बोल्ड';

  @override
  String get formatItalic => 'इटैलिक';

  @override
  String get photos => 'फ़ोटो';

  @override
  String get photoAccessDenied =>
      'फ़ोटो एक्सेस अस्वीकृत। सेटिंग में अनुमति दें।';

  @override
  String get photoPickerFailed => 'फ़ोटो पिकर नहीं खोल सके';

  @override
  String get changeAppIcon => 'ऐप आइकन बदलें';

  @override
  String get chooseAppIcon => 'ऐप आइकन चुनें';

  @override
  String get chooseAppIconHint => 'होम स्क्रीन पर दिखाने के लिए आइकन चुनें।';

  @override
  String get appIconDefaultDesc => 'मूल JotMsg आइकन';

  @override
  String get appIconAlternateDesc => 'वैकल्पिक स्टाइल आइकन';

  @override
  String get appIconAlternate2 => 'वैकल्पिक 2';

  @override
  String get appIconAlternate2Desc => 'दूसरा वैकल्पिक आइकन';

  @override
  String get appIconChangeNotSupported =>
      'इस डिवाइस पर ऐप आइकन बदलना समर्थित नहीं है।';

  @override
  String get appIconDefault => 'डिफ़ॉल्ट';

  @override
  String get appIconAlternate => 'वैकल्पिक';

  @override
  String get appIconChanged => 'ऐप आइकन बदल दिया गया।';
}
