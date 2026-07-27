// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get welcomMsg => 'वाज़न में आपका स्वागत है';

  @override
  String get email => 'ईमेल';

  @override
  String get loginTitle => 'लॉगिन करें';

  @override
  String get loginSuccess => 'लॉगिन सफल हुआ';

  @override
  String get openSetting => 'सेटिंग खोलें';

  @override
  String get biometricsNotEnableFromSetting =>
      'सेटिंग से बायोमेट्रिक्स सक्षम नहीं है';

  @override
  String get loginWithBiometric => 'बायोमेट्रिक से उपस्थिति दर्ज करें';

  @override
  String get biometricsNotEnableFromDevice =>
      'इस डिवाइस से बायोमेट्रिक्स सक्षम नहीं है';

  @override
  String get password => 'पासवर्ड';

  @override
  String get noneBody => 'कोई सामग्री नहीं';

  @override
  String get invalid => 'अमान्य';

  @override
  String get noneTime => 'कोई समय नहीं';

  @override
  String get noneTitle => 'कोई शीर्षक नहीं';

  @override
  String get noneDate => 'कोई तिथि नहीं';

  @override
  String get someErrorOccurred => 'कुछ त्रुटि हुई';

  @override
  String get downloadFile => 'फ़ाइल डाउनलोड करें';

  @override
  String downloadFileConfirm(Object fileName) {
    return 'क्या आप फ़ाइल \"$fileName\" डाउनलोड करना चाहते हैं?\n\nफ़ाइल को सहेजने के लिए ऐप को स्टोरेज अनुमति की आवश्यकता होगी।';
  }

  @override
  String fileSizeLabel(Object fileSize) {
    return 'फ़ाइल का आकार: $fileSize';
  }

  @override
  String get emailValidation => 'ईमेल फ़ील्ड आवश्यक है';

  @override
  String get passwordValidation => 'फ़ील्ड आवश्यक है';

  @override
  String get rememberMe => 'मुझे याद रखें';

  @override
  String get buttonProcessingText => 'लोड हो रहा है...';

  @override
  String get forgetPassword => 'पासवर्ड भूल गए';

  @override
  String get enterYourPassword => 'अपना पासवर्ड दर्ज करें';

  @override
  String get enterYourEmail => 'अपना ईमेल दर्ज करें';

  @override
  String get unexpectedError => 'अप्रत्याशित त्रुटि';

  @override
  String get attendance => 'उपस्थिति';

  @override
  String get permissions => 'अनुमतियाँ';

  @override
  String get files => 'फ़ाइलें';

  @override
  String get overTime => 'अतिरिक्त समय';

  @override
  String get finance => 'वित्त';

  @override
  String get holidays => 'छुट्टियाँ';

  @override
  String get details => 'विवरण';

  @override
  String get chooseItem => 'कृपया एक आइटम चुनें';

  @override
  String get english => 'अंग्रेज़ी';

  @override
  String get arabic => 'अरबी';

  @override
  String get hindi => 'हिंदी';

  @override
  String get nepali => 'नेपाली भाषा';

  @override
  String get bengali => 'বাংলা';

  @override
  String get urdu => 'اردو';

  @override
  String get search => 'खोजें';

  @override
  String get delay => 'देरी';

  @override
  String get absenceTitle => 'अनुपस्थिति';

  @override
  String get overTimeRate => 'अतिरिक्त समय दर';

  @override
  String get netOverTime => 'शुद्ध अतिरिक्त समय';

  @override
  String get totalOverTime => 'कुल अतिरिक्त समय';

  @override
  String get revenuesTitle => 'राजस्व';

  @override
  String get expensesTitle => 'व्यय';

  @override
  String get netProfitTitle => 'शुद्ध लाभ';

  @override
  String get generalReportsTitle => 'सामान्य रिपोर्ट्स';

  @override
  String get reportsSubtitle => 'विशेष रिपोर्ट कार्ड की सूची';

  @override
  String get salesReportsTitle => 'बिक्री रिपोर्ट्स';

  @override
  String get accountStatementReportsTitle => 'लेखांकन विवरण रिपोर्ट्स';

  @override
  String get accountBalancesTitle => 'खाता शेष';

  @override
  String get selectDateTitle => 'Select date';

  @override
  String get okButton => 'Ok';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get appTitle => 'कार्य';

  @override
  String get task => 'कार्य';

  @override
  String get somethingWentWrong => 'कुछ गलत हो गया';

  @override
  String get taskDetails => 'कार्य विवरण';

  @override
  String get delete => 'हटाएँ';

  @override
  String get days => 'दिन';

  @override
  String get hours => 'घंटे';

  @override
  String get late => 'देरी से';

  @override
  String get early => 'जल्दी';

  @override
  String get absent => 'अनुपस्थित';

  @override
  String get noNameFound => 'कोई नाम नहीं मिला';

  @override
  String get addComment => 'टिप्पणी जोड़ें';

  @override
  String get noDateFound => 'कोई तारीख नहीं मिली';

  @override
  String get comments => 'टिप्पणियाँ';

  @override
  String get updates => 'अद्यतन';

  @override
  String get attachments => 'संलग्नक';

  @override
  String get taskDuration => 'कार्य अवधि';

  @override
  String get startsAt => 'प्रारंभ समय';

  @override
  String get endsAt => 'समाप्त समय';

  @override
  String get none => 'कोई नहीं';

  @override
  String get taskTitle => 'कार्य शीर्षक';

  @override
  String get taskStatus => 'कार्य स्थिति';

  @override
  String get noUpdates => 'कोई अद्यतन नहीं';

  @override
  String get noAttachments => 'कोई संलग्नक नहीं है';

  @override
  String get noCommentsYet => 'अभी तक कोई टिप्पणी नहीं है';

  @override
  String get editCommentTitle => 'टिप्पणी संपादित करें';

  @override
  String get addReplyTitle => 'उत्तर जोड़ें';

  @override
  String get writeYourReplyHere => 'अपना उत्तर यहाँ लिखें...';

  @override
  String get deleteCommentConfirmation =>
      'क्या आप वाकई इस टिप्पणी को हटाना चाहते हैं?';

  @override
  String get deleteCommentTitle => 'टिप्पणी हटाएँ';

  @override
  String get replyToCommentTitle => 'टिप्पणी का उत्तर दें';

  @override
  String get taskDescriptionTitle => 'कार्य विवरण';

  @override
  String get updateDescriptionTitle => 'विवरण अपडेट करें';

  @override
  String get chooseAStatus => 'स्थिति चुनें';

  @override
  String get noDescription => 'कोई विवरण नहीं है';

  @override
  String get tasks => 'कार्य';

  @override
  String get noTasksForDate => 'इस तिथि के लिए कोई कार्य नहीं है';

  @override
  String get addTaskHint => 'नया कार्य जोड़ने के लिए + बटन दबाएँ';

  @override
  String get addNewTask => 'नया कार्य जोड़ें';

  @override
  String get addTaskDescription => 'यहाँ कार्य जोड़ने की सुविधा उपलब्ध होगी।';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get add => 'जोड़ें';

  @override
  String get close => 'बंद करें';

  @override
  String get description => 'विवरण:';

  @override
  String get time => 'समय:';

  @override
  String get status => 'स्थिति:';

  @override
  String get pending => 'लंबित';

  @override
  String get inProgress => 'प्रगति पर';

  @override
  String get done => 'पूर्ण';

  @override
  String get filterTasks => 'कार्य छाँटें';

  @override
  String get sortTasks => 'कार्य क्रमबद्ध करें';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get searchFunctionality => 'खोज सुविधा शीघ्र ही आ रही है';

  @override
  String get filterFunctionality => 'फ़िल्टर सुविधा शीघ्र ही आ रही है';

  @override
  String get sortFunctionality => 'क्रमबद्ध सुविधा शीघ्र ही आ रही है';

  @override
  String get settingsFunctionality => 'सेटिंग्स सुविधा शीघ्र ही आ रही है';

  @override
  String get next => 'अगला';

  @override
  String get start => 'लॉगिन करें';

  @override
  String get pleaseEnterValidEmail => 'कृपया वैध ईमेल दर्ज करें';

  @override
  String get titleOne =>
      'आपके सभी दैनिक कार्य व्यवस्थित और आपके पूर्ण नियंत्रण में हैं';

  @override
  String get titleTwo =>
      'अपने सहकर्मियों और टीम के साथ त्वरित और प्रभावी संचार';

  @override
  String get titleThree => 'अपने मोबाइल से आसानी से अपने कार्य पूरे करें';

  @override
  String get descOne =>
      'अपने सभी दैनिक कार्यों का पालन करें, अपनी प्राथमिकताएँ व्यवस्थित करें, और हर कार्य पूरा करने पर उपलब्धि का अनुभव करें। सरल और स्पष्ट चरणों के माध्यम से आप अपने काम पर ध्यान केंद्रित कर सकते हैं।';

  @override
  String get descTwo =>
      'टीम के साथ संवाद करें, नवीनतम अपडेट देखें और मानव संसाधन से संबंधित किसी भी विषय पर सीधे पूछें — यह सब ऐप के अंदर ही।';

  @override
  String get descThree =>
      'वाज़न ऐप के माध्यम से आप किसी भी समय और स्थान से सभी अनुरोधों और प्रशासनिक लेनदेन की समीक्षा और स्वीकृति कर सकते हैं — केवल एक बटन के क्लिक से, औपचारिक और सुरक्षित तरीके से।';

  @override
  String get startDay => 'कार्यदिवस प्रारंभ करें';

  @override
  String get endDay => 'कार्यदिवस समाप्त करें';

  @override
  String get startBreak => 'विराम प्रारंभ करें';

  @override
  String get endBreak => 'विराम समाप्त करें';

  @override
  String get startWork => 'कार्य प्रारंभ करें';

  @override
  String get noUpcomingEvents => 'कोई आगामी कार्यक्रम नहीं है';

  @override
  String get todayTasks => 'आज के कार्य';

  @override
  String get viewAll => 'सभी देखें';

  @override
  String get latestRequests => 'नवीनतम अनुरोध';

  @override
  String get priority => 'प्राथमिकता';

  @override
  String get choosePriority => 'प्राथमिकता चुनें';

  @override
  String get updatedSuccess => 'सफलतापूर्वक अद्यतन किया गया';

  @override
  String get noTasksRecently => 'हाल ही में कोई कार्य नहीं जोड़ा गया';

  @override
  String get permission => 'अनुमति अनुरोध';

  @override
  String get upcomingEvents => 'आगामी कार्यक्रम';

  @override
  String get upComingEvents => 'आगामी घटनाएँ';

  @override
  String get startAt => 'प्रारंभ समय:';

  @override
  String get allRequests => 'सभी';

  @override
  String get pendingRequests => 'लंबित अनुरोध';

  @override
  String get createRequest => 'अनुरोध बनाएं';

  @override
  String get noPendingRequests => 'कोई लंबित अनुरोध नहीं है';

  @override
  String get noAcceptedRequests => 'कोई स्वीकृत अनुरोध नहीं है';

  @override
  String get noRejectedRequests => 'कोई अस्वीकृत अनुरोध नहीं है';

  @override
  String get earlyExit => 'जल्दी निकलना';

  @override
  String get lateAttendance => 'देर से उपस्थिति';

  @override
  String get workErrand => 'कार्य मिशन';

  @override
  String get exitAndReturn => 'कार्य समय के दौरान बाहर जाएँ और लौटें';

  @override
  String get absence => 'अनुपस्थिति';

  @override
  String get requestType => 'अनुरोध प्रकार';

  @override
  String get date => 'तिथि';

  @override
  String get fromTime => 'समय से';

  @override
  String get toTime => 'समय तक';

  @override
  String get fromDate => 'तिथि से';

  @override
  String get toDate => 'तिथि तक';

  @override
  String get desc => 'विवरण';

  @override
  String get descHint => 'अनुरोध विवरण दर्ज करें';

  @override
  String get chooseRequestType => 'अनुरोध प्रकार चुनें';

  @override
  String get biometricAuthentication => 'बायोमेट्रिक प्रमाणीकरण';

  @override
  String get successfullyEnableBiometric =>
      'बायोमेट्रिक सफलतापूर्वक सक्षम किया गया';

  @override
  String get successfullyDisableBiometric =>
      'बायोमेट्रिक सफलतापूर्वक अक्षम किया गया';

  @override
  String get send => 'भेजें';

  @override
  String get selectTime => 'समय चुनें';

  @override
  String get vacationType => 'छुट्टी का प्रकार';

  @override
  String get chooseVacationType => 'छुट्टी का प्रकार चुनें';

  @override
  String get amount => 'राशि';

  @override
  String get enterAmount => 'राशि दर्ज करें';

  @override
  String get attendanceType => 'उपस्थिति प्रकार';

  @override
  String get chooseAttendanceType => 'उपस्थिति प्रकार चुनें';

  @override
  String get vacation => 'छुट्टी';

  @override
  String get custody => 'संरक्षण';

  @override
  String get advance => 'एडवांस';

  @override
  String get fingerprint => 'फिंगरप्रिंट';

  @override
  String get firstShiftAttendance => 'पहली शिफ्ट उपस्थिति';

  @override
  String get firstShiftDeparture => 'पहली शिफ्ट प्रस्थान';

  @override
  String get secondShiftAttendance => 'दूसरी शिफ्ट उपस्थिति';

  @override
  String get secondShiftDeparture => 'दूसरी शिफ्ट प्रस्थान';

  @override
  String get annual => 'वार्षिक';

  @override
  String get emergency => 'आपातकालीन';

  @override
  String get sick => 'बीमारी';

  @override
  String get exceptional => 'विशेष';

  @override
  String get withoutSalary => 'बिना वेतन';

  @override
  String get maternityLeave => 'मातृत्व अवकाश';

  @override
  String get paternityLeave => 'पितृत्व अवकाश';

  @override
  String get bereavementLeave => 'शोक अवकाश';

  @override
  String get approvalRequests => 'स्वीकृति';

  @override
  String get acceptedRequests => 'स्वीकृत';

  @override
  String get declinedRequests => 'अस्वीकृत';

  @override
  String get detailsFound => 'कोई रिपोर्ट नहीं मिली';

  @override
  String get enterCurrentPassword => 'अपना वर्तमान पासवर्ड दर्ज करें';

  @override
  String get enterNewPassword => 'अपना नया पासवर्ड दर्ज करें';

  @override
  String get enterConfirmPassword => 'नए पासवर्ड की पुष्टि करें';

  @override
  String get confirm => 'पुष्टि करें';

  @override
  String get validationMsg1 => 'न्यूनतम लंबाई: 8 अक्षर या अधिक।';

  @override
  String get validationMsg2 => 'कम से कम एक बड़ा अंग्रेज़ी अक्षर (A–Z)।';

  @override
  String get validationMsg3 => 'कम से कम एक छोटा अंग्रेज़ी अक्षर (a–z)।';

  @override
  String get validationMsg4 => 'कम से कम एक संख्या (0–9)।';

  @override
  String get validationMsg5 => 'कम से कम एक विशेष प्रतीक: !@#%^&*()_+।';

  @override
  String get validationMsg6 => 'पासवर्ड मेल खाता है';

  @override
  String get profile => 'मेरी व्यक्तिगत जानकारी';

  @override
  String get phone => 'फोन नंबर';

  @override
  String get nationality => 'राष्ट्रीयता';

  @override
  String get nationalId => 'राष्ट्रीय आईडी';

  @override
  String get camera => 'कैमरा';

  @override
  String get gallery => 'गैलरी';

  @override
  String get monthJanuary => 'जनवरी';

  @override
  String get monthFebruary => 'फ़रवरी';

  @override
  String get monthMarch => 'मार्च';

  @override
  String get monthApril => 'अप्रैल';

  @override
  String get monthMay => 'मई';

  @override
  String get monthJune => 'जून';

  @override
  String get monthJuly => 'जुलाई';

  @override
  String get monthAugust => 'अगस्त';

  @override
  String get monthSeptember => 'सितंबर';

  @override
  String get monthOctober => 'अक्टूबर';

  @override
  String get monthNovember => 'नवंबर';

  @override
  String get monthDecember => 'दिसंबर';

  @override
  String get netSalary => 'शुद्ध वेतन';

  @override
  String get insuranceDeduct => 'बीमा कटौती';

  @override
  String get taxDeduct => 'कर कटौती';

  @override
  String get totalSalary => 'कुल वेतन';

  @override
  String get newProject => 'नया प्रोजेक्ट';

  @override
  String get projectName => 'प्रोजेक्ट का नाम';

  @override
  String get projectDescription => 'प्रोजेक्ट विवरण';

  @override
  String get projectStatus => 'प्रोजेक्ट की स्थिति';

  @override
  String get durationOfProjectCompletion => 'प्रोजेक्ट पूरा होने की अवधि';

  @override
  String get initialBudget => 'प्रारंभिक बजट';

  @override
  String get team => 'टीम';

  @override
  String get startFirstPeriod => 'पहली अवधि की उपस्थिति प्रारंभ';

  @override
  String get startSecondPeriod => 'दूसरी अवधि की उपस्थिति प्रारंभ';

  @override
  String get breakFirstPeriod => 'पहली अवधि का विराम';

  @override
  String get breakSecondPeriod => 'दूसरी अवधि का विराम';

  @override
  String get endFirstPeriod => 'पहली अवधि समाप्त';

  @override
  String get endSecondPeriod => 'दूसरी अवधि समाप्त';

  @override
  String get wazenSystemDesc =>
      'एक स्मार्ट सिस्टम जो कर्मचारियों के प्रबंधन को आसान और व्यवस्थित बनाता है, उपस्थिति और छुट्टियों, वेतन और प्रोफ़ाइल फ़ाइलों का प्रबंधन करता है।';

  @override
  String get contactUsCreateTicket => 'संपर्क करें / टिकट बनाएं';

  @override
  String get followSocialMedia => 'हमारे सोशल मीडिया पृष्ठों का अनुसरण करें';

  @override
  String get sendEmailToUs => 'हमें आधिकारिक ईमेल पर लिखें';

  @override
  String get forgetText =>
      'यदि आप अपना पासवर्ड भूल गए हैं, तो नीचे नया पासवर्ड अनुरोध कर सकते हैं। केवल अपना ईमेल दर्ज करें और एक बार के लिए सत्यापन कोड प्राप्त करें।';

  @override
  String get faq => 'अक्सर पूछे जाने वाले प्रश्न';

  @override
  String get sr => 'रियाल';

  @override
  String get settingProfile => 'प्रोफ़ाइल';

  @override
  String get personalInfo => 'मेरी व्यक्तिगत जानकारी';

  @override
  String get personalTitle => '(नाम, ईमेल, मोबाइल नंबर, पद...)';

  @override
  String get security => 'सुरक्षा और गोपनीयता';

  @override
  String get securityTitle => 'पासवर्ड बदलें, गोपनीयता नीति';

  @override
  String get favourite => 'पसंदीदा';

  @override
  String get appLanguage => 'भाषा';

  @override
  String get languageTitle => 'ऐप में भाषा';

  @override
  String get darkMode => 'डार्क मोड';

  @override
  String get darkTitle => 'डार्क मोड चालू या बंद करें';

  @override
  String get notification => 'सूचनाएँ';

  @override
  String get notificationTitle => 'ऐप नोटिफिकेशन चालू या बंद करें';

  @override
  String get support => 'सहायता और समर्थन';

  @override
  String get commonTitle => 'सबसे सामान्य प्रश्न';

  @override
  String get contact => 'संपर्क करें / टिकट बनाएं';

  @override
  String get contactTitle => 'समस्या सीधे सपोर्ट टीम को रिपोर्ट करें';

  @override
  String get logOut => 'लॉगआउट';

  @override
  String get noFaq => 'कोई सामान्य प्रश्न नहीं';

  @override
  String get main => 'मुखपृष्ठ';

  @override
  String get reports => 'रिपोर्ट्स';

  @override
  String get request => 'अनुरोध';

  @override
  String get more => 'और अधिक';

  @override
  String get employees => 'कर्मचारी';

  @override
  String get projects => 'प्रोजेक्ट';

  @override
  String get performance => 'प्रदर्शन';

  @override
  String get docType => 'दस्तावेज़ का प्रकार:';

  @override
  String get createdBy => 'द्वारा बनाया गया:';

  @override
  String get generalAlert => 'सामान्य चेतावनी';

  @override
  String get alertType => 'चेतावनी का प्रकार';

  @override
  String get selectAlertType => 'चेतावनी का प्रकार चुनें';

  @override
  String get alertTitle => 'चेतावनी शीर्षक';

  @override
  String get shortDescription => 'संक्षिप्त विवरण';

  @override
  String get executionDuration => 'कार्य की अवधि';

  @override
  String get selectDate => 'तारीख चुनें';

  @override
  String get sending => 'भेजा जा रहा है...';

  @override
  String get pleaseSelectAlertType => 'कृपया चेतावनी का प्रकार चुनें';

  @override
  String get pleaseAddAlertTitle => 'कृपया चेतावनी का शीर्षक जोड़ें';

  @override
  String get pleaseAddDescription => 'कृपया विवरण जोड़ें';

  @override
  String get pleaseSelectEmployees => 'कृपया कर्मचारी चुनें';

  @override
  String get alertSentSuccessfully => 'चेतावनी सफलतापूर्वक भेजी गई';

  @override
  String get noDataAvailable => 'अभी कोई डेटा उपलब्ध नहीं है';

  @override
  String get selectEmployee => 'कर्मचारी चुनें';

  @override
  String get selectItems => 'आइटम चुनें';

  @override
  String get doneButton => 'पूर्ण';

  @override
  String get addProject => 'प्रोजेक्ट जोड़ें';

  @override
  String get alertDesc => 'चेतावनी विवरण';

  @override
  String get descDetails => 'चेतावनी विवरण दर्ज करें';

  @override
  String get projectDesc => 'प्रोजेक्ट विवरण';

  @override
  String get projectDetails => 'प्रोजेक्ट विवरण दर्ज करें';

  @override
  String get addTask => 'कार्य जोड़ें';

  @override
  String get chooseProject => 'प्रोजेक्ट चुनें';

  @override
  String get taskDesc => 'कार्य विवरण';

  @override
  String get chooseStage => 'स्थिति चुनें';

  @override
  String get users => 'उपयोगकर्ता';

  @override
  String get statue => 'स्थिति';

  @override
  String get enterTaskDesc => 'कार्य विवरण दर्ज करें';

  @override
  String get selectProject => 'कृपया प्रोजेक्ट का नाम चुनें';

  @override
  String get enterTaskTitle => 'कृपया कार्य शीर्षक दर्ज करें';

  @override
  String get selectUsers => 'कृपया उपयोगकर्ता चुनें';

  @override
  String get daily => 'दैनिक';

  @override
  String get monthly => 'मासिक';

  @override
  String get quarterly => 'त्रैमासिक';

  @override
  String get halfYearly => 'अर्धवार्षिक';

  @override
  String get yearly => 'वार्षिक';

  @override
  String get employee => 'कर्मचारी';

  @override
  String get totalEmployees => 'कुल कर्मचारी';

  @override
  String get activeToday => 'आज सक्रिय';

  @override
  String get attendanceRate => 'उपस्थिति दर';

  @override
  String get averagePerformance => 'औसत प्रदर्शन';

  @override
  String get attendanceTitle => 'उपस्थिति दर';

  @override
  String get attendanceSubtitle =>
      'उपस्थिति उत्कृष्ट है और प्रतिबद्धता स्पष्ट है';

  @override
  String get employeesListTitle => 'कर्मचारियों की सूची';

  @override
  String get employeesListSubtitle =>
      'शीर्ष प्रदर्शनकर्ताओं को पहचानते रहें, प्रभाव हमेशा बड़ा होता है';

  @override
  String get attenders => 'उपस्थित';

  @override
  String get vacations => 'अवकाश';

  @override
  String get employeeDetail => 'कर्मचारी विवरण';

  @override
  String get generalInfo => 'सामान्य जानकारी';

  @override
  String get employmentInfo => 'रोज़गार जानकारी';

  @override
  String get jobPerformance => 'कार्य प्रदर्शन';

  @override
  String get company => 'कंपनी';

  @override
  String get employmentType => 'कार्य प्रकार';

  @override
  String get salary => 'वेतन';

  @override
  String get employmentNo => 'रोज़गार संख्या';

  @override
  String get workPeriod => 'कार्य अवधि';

  @override
  String get generalPerformanceSummary => 'सामान्य प्रदर्शन सारांश';

  @override
  String get documentsAccepted => 'स्वीकृत दस्तावेज़';

  @override
  String get documentsPending => 'लंबित दस्तावेज़';

  @override
  String get documentsRejected => 'अस्वीकृत दस्तावेज़';

  @override
  String get tasksCompleted => 'पूर्ण';

  @override
  String get tasksInProgress => 'प्रगति पर';

  @override
  String get tasksDelayed => 'विलंबित';

  @override
  String get accepted => 'स्वीकृत';

  @override
  String get rejected => 'अस्वीकृत';

  @override
  String get searchNoOrLetter => 'संख्या या अक्षर लिखें';

  @override
  String get project => 'परियोजना';

  @override
  String get currentProjects => 'वर्तमान परियोजनाएँ';

  @override
  String get employeesCount => 'कर्मचारियों की संख्या';

  @override
  String get sales => 'बिक्री';

  @override
  String get latestUpdates => 'नवीनतम अपडेट';

  @override
  String get followKeyEvents => 'मुख्य बिंदुओं और घटनाओं का पालन करें';

  @override
  String get closedProjects => 'बंद परियोजनाएँ';

  @override
  String get activeProjects => 'सक्रिय परियोजनाएँ';

  @override
  String get trackCurrentProjects =>
      'आप वर्तमान परियोजनाओं की स्थिति ट्रैक कर सकते हैं';

  @override
  String get generalActivity => 'सामान्य गतिविधि';

  @override
  String get teamOverallProgress =>
      'अपनी टीम की समग्र प्रगति स्पष्ट रूप से देखें';

  @override
  String get totalTasks => 'कुल कार्य';

  @override
  String get completedTasks => 'पूर्ण कार्यों की संख्या';

  @override
  String get discoverCompanyProjectsDetails =>
      'अपनी कंपनी की परियोजनाओं का विवरण जानें';

  @override
  String get createReport => 'रिपोर्ट बनाएं';

  @override
  String get reportType => 'Report Type';

  @override
  String get pleaseSelectReportType => 'Please select a report type';

  @override
  String get period => 'Period';

  @override
  String get todayLabel => 'Today';

  @override
  String get thisWeek => 'This Week';

  @override
  String get thisMonth => 'This Month';

  @override
  String get credits => 'क्रेडिट';

  @override
  String get noDocuments => 'कोई दस्तावेज़ नहीं';

  @override
  String get latestDocumentsTitle => 'नवीनतम दस्तावेज़';

  @override
  String get latestDocumentsSubtitle => 'नवीनतम समीक्षाओं के बारे में जानें';

  @override
  String get sortBy => 'क्रमबद्ध करें';

  @override
  String get reset => 'रीसेट';

  @override
  String get apply => 'लागू करें';

  @override
  String get sortByDate => 'नवीनतम से पुराना';

  @override
  String get totalSales => 'कुल बिक्री';

  @override
  String get totalPurchases => 'कुल खरीद';

  @override
  String get purchases => 'खरीद';

  @override
  String get completedProject => 'पूर्ण परियोजनाएँ';

  @override
  String get overdueProjects => 'विलंबित परियोजनाएँ';

  @override
  String get employeeAccount => 'कर्मचारी खाता';

  @override
  String get ownerAccount => 'मालिक खाता';

  @override
  String get totalRevenue => 'Revenue';

  @override
  String get totalExpense => 'Expenses';

  @override
  String get netProfit => 'Net Profit';

  @override
  String get lastLogin => 'अंतिम लॉगिन';

  @override
  String get companyPhone => 'कंपनी फ़ोन';

  @override
  String get accept => 'Accept';

  @override
  String get reject => 'Reject';

  @override
  String get chooseAction => 'Choose Action';

  @override
  String get selectUser => 'Choose Users';

  @override
  String get alertDuration => 'Alert Duration';

  @override
  String get chooseTimeDate => 'Choose Date and Time';

  @override
  String get resetB => 'Reset';

  @override
  String get selectItemB => 'Select item';

  @override
  String get noItemsFound => 'No items found';

  @override
  String get errorLoadingFilters1 => 'Error loading filters';

  @override
  String get pleaseSelectDateRange => 'Please select a date rang';

  @override
  String get noData => 'No Data';

  @override
  String get noSalesFound => 'No Sales found';

  @override
  String get noAccountStatementFound => 'No Account Statement found';

  @override
  String get noAccountBalancesFound => 'No Account Balances found';

  @override
  String get noLabel => 'No label';

  @override
  String get noBranchesAvailable => 'No branches available';

  @override
  String get noAccountTypesAvailable => 'No Account Types available';

  @override
  String get noAccountsAvailable => 'No Accounts available';

  @override
  String get noNatureOfAccountAvailable => 'No Nature of account available';

  @override
  String get pleaseSelectLevel => 'Please select a level';

  @override
  String get pleaseSelectFromAccount => 'Please select a from account';

  @override
  String get pleaseSelectToAccount => 'Please select a to account';

  @override
  String get generalLedger => 'General Ledger';

  @override
  String get allowAnalyticAccounts => 'Allow Analytic Accounts';

  @override
  String get hideBeginningBalance => 'Hide Beginning Balance';

  @override
  String get branches => 'Branches';

  @override
  String get accounts => 'Accounts';

  @override
  String get costCenters => 'Cost Centers';

  @override
  String get analyticAccounts => 'Analytic Accounts';

  @override
  String get noCostCentersAvailable => 'No cost centers available';

  @override
  String get pleaseSelectAccount => 'Please select an account';

  @override
  String get generalReports => 'General Reports';

  @override
  String get generalReportsSubtitle => 'A list of specialized report cards';

  @override
  String get noFilteredReportsFound => 'No filtered reports found';

  @override
  String get ok => 'OK';

  @override
  String get noItemsAvailable => 'No items available';

  @override
  String get levels => 'Levels';

  @override
  String get fromAccount => 'From Account';

  @override
  String get toAccount => 'To Account';

  @override
  String get accountTypes => 'Account Types';

  @override
  String get accountNature => 'Nature of Account';

  @override
  String get pendingR => 'Pending ';

  @override
  String get selectAll => 'Select All';

  @override
  String get invoiceDate => 'Invoice Date';

  @override
  String get customerName => 'Customer Name';

  @override
  String get salesmanName => 'Salesman Name';

  @override
  String get totalSale => 'Total Sales';

  @override
  String get totalDiscount => 'Total Discount';

  @override
  String get netAmount => 'Net Amount';

  @override
  String get accountStatement => 'Account Statement';

  @override
  String get statementDate => 'Statement Date';

  @override
  String get entryNumber => 'Entry Number';

  @override
  String get entryType => 'Entry Type';

  @override
  String get debit => 'Debit';

  @override
  String get credit => 'Credit';

  @override
  String get balance => 'Balance';

  @override
  String get accountBalance => 'Account Balance';

  @override
  String get accountName => 'Account Name';

  @override
  String get accountNumber => 'Account Number';

  @override
  String get debitBeginningBalance => 'Beginning Debit Balance';

  @override
  String get debitMovement => 'Debit Movement';

  @override
  String get debitEndingBalance => 'Ending Debit Balance';

  @override
  String get creditBeginningBalance => 'Beginning Credit Balance';

  @override
  String get creditMovement => 'Credit Movement';

  @override
  String get creditEndingBalance => 'Ending Credit Balance';

  @override
  String get companies => 'Companies';

  @override
  String get changeCompany => 'Change Current Company';

  @override
  String get noCompanies => 'No Companies Found';

  @override
  String get customer => 'Customer';

  @override
  String get salesman => 'Salesman';

  @override
  String get natureOfPayment => 'Nature of Payment';

  @override
  String get sortNewestFirst => 'From new to old (new first)';

  @override
  String get sortOldestFirst => 'From old to new (old first)';

  @override
  String get cannotSelectCurrentCompany =>
      'You can\'t select your current company';

  @override
  String get totalSalesCash => 'Total Sales Cash';

  @override
  String get totalSalesCredit => 'Total Sales Credit';
}
