// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nepali (`ne`).
class AppLocalizationsNe extends AppLocalizations {
  AppLocalizationsNe([String locale = 'ne']) : super(locale);

  @override
  String get welcomMsg => 'वाज़ेनमा स्वागत छ';

  @override
  String get email => 'इमेल';

  @override
  String get loginTitle => 'लगइन गर्नुहोस्';

  @override
  String get loginSuccess => 'लगइन सफल भयो';

  @override
  String get openSetting => 'Open setting';

  @override
  String get biometricsNotEnableFromSetting =>
      'Biometrics not enable from setting';

  @override
  String get loginWithBiometric => 'Attendance with biometric';

  @override
  String get biometricsNotEnableFromDevice =>
      'Biometrics not enable from this device';

  @override
  String get password => 'पासवर्ड';

  @override
  String get noneBody => 'None Body';

  @override
  String get invalid => 'invalid';

  @override
  String get noneTime => 'None Time';

  @override
  String get noneTitle => 'None Title';

  @override
  String get noneDate => 'None Date';

  @override
  String get someErrorOccurred => 'Some error occurred';

  @override
  String get downloadFile => 'Download file';

  @override
  String downloadFileConfirm(Object fileName) {
    return 'Do you want to download the file \"$fileName\"?\n\nThe app will need storage permission to save the file.';
  }

  @override
  String fileSizeLabel(Object fileSize) {
    return 'File size: $fileSize';
  }

  @override
  String get emailValidation => 'इमेल फिल्ड आवश्यक छ';

  @override
  String get passwordValidation => 'फिल्ड आवश्यक छ';

  @override
  String get rememberMe => 'मलाई सम्झनुहोस्';

  @override
  String get buttonProcessingText => 'लोड हुँदैछ...';

  @override
  String get forgetPassword => 'पासवर्ड बिर्सनुभयो';

  @override
  String get enterYourPassword => 'आफ्नो पासवर्ड प्रविष्ट गर्नुहोस्';

  @override
  String get enterYourEmail => 'आफ्नो इमेल प्रविष्ट गर्नुहोस्';

  @override
  String get unexpectedError => 'अप्रत्याशित त्रुटि';

  @override
  String get attendance => 'उपस्थिती';

  @override
  String get permissions => 'अनुमतिहरू';

  @override
  String get files => 'फाइलहरू';

  @override
  String get overTime => 'अधिक समय';

  @override
  String get finance => 'वित्त';

  @override
  String get holidays => 'बिदा';

  @override
  String get details => 'विवरण';

  @override
  String get chooseItem => 'कृपया वस्तु छान्नुहोस्';

  @override
  String get english => 'English';

  @override
  String get arabic => 'اللغة العربية';

  @override
  String get hindi => 'हिन्दी';

  @override
  String get nepali => 'नेपाली भाषा';

  @override
  String get bengali => 'বাংলা';

  @override
  String get urdu => 'اردو';

  @override
  String get search => 'खोज्नुहोस्';

  @override
  String get delay => 'ढिलाइ';

  @override
  String get absenceTitle => 'अनुपस्थिती';

  @override
  String get overTimeRate => 'अधिक समय दर';

  @override
  String get netOverTime => 'सफा अधिक समय';

  @override
  String get totalOverTime => 'कुल अधिक समय';

  @override
  String get revenuesTitle => 'Revenues';

  @override
  String get expensesTitle => 'Expenses';

  @override
  String get netProfitTitle => 'Net profit';

  @override
  String get generalReportsTitle => 'General reports';

  @override
  String get reportsSubtitle => 'List of specialized report cards';

  @override
  String get salesReportsTitle => 'Sales reports';

  @override
  String get accountStatementReportsTitle => 'Account statement reports';

  @override
  String get accountBalancesTitle => 'Account balances';

  @override
  String get selectDateTitle => 'Select date';

  @override
  String get okButton => 'Ok';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get appTitle => 'कार्यहरू';

  @override
  String get task => 'कार्य';

  @override
  String get somethingWentWrong => 'कुनै समस्या भयो';

  @override
  String get taskDetails => 'कार्य विवरण';

  @override
  String get delete => 'मेटाउनुहोस्';

  @override
  String get days => 'दिन';

  @override
  String get hours => 'घण्टा';

  @override
  String get late => 'ढिला';

  @override
  String get early => 'छिटो';

  @override
  String get absent => 'अनुपस्थित';

  @override
  String get noNameFound => 'कुनै नाम फेला परेन';

  @override
  String get addComment => 'टिप्पणी थप्नुहोस्';

  @override
  String get noDateFound => 'No date found';

  @override
  String get comments => 'टिप्पणिहरू';

  @override
  String get updates => 'अपडेटहरू';

  @override
  String get attachments => 'संलग्नकहरू';

  @override
  String get taskDuration => 'कार्य अवधि';

  @override
  String get startsAt => 'सुरु समय';

  @override
  String get endsAt => 'समाप्त समय';

  @override
  String get none => 'कुनै छैन';

  @override
  String get taskTitle => 'कार्य शीर्षक';

  @override
  String get taskStatus => 'कार्य स्थिति';

  @override
  String get noUpdates => 'कुनै अपडेट छैन';

  @override
  String get noAttachments => 'कुनै संलग्नक छैन';

  @override
  String get noCommentsYet => 'अझै टिप्पणी छैन';

  @override
  String get editCommentTitle => 'टिप्पणी सम्पादन गर्नुहोस्';

  @override
  String get addReplyTitle => 'उत्तर थप्नुहोस्';

  @override
  String get writeYourReplyHere => 'यहाँ आफ्नो उत्तर लेख्नुहोस्...';

  @override
  String get deleteCommentConfirmation =>
      'के तपाईं साँच्चिकै यो टिप्पणी मेटाउन चाहनुहुन्छ?';

  @override
  String get deleteCommentTitle => 'टिप्पणी मेटाउनुहोस्';

  @override
  String get replyToCommentTitle => 'टिप्पणीको उत्तर दिनुहोस्';

  @override
  String get taskDescriptionTitle => 'कार्यको विवरण';

  @override
  String get updateDescriptionTitle => 'विवरण अपडेट गर्नुहोस्';

  @override
  String get chooseAStatus => 'Choose a status';

  @override
  String get noDescription => 'There is no description';

  @override
  String get tasks => 'कार्यहरू';

  @override
  String get noTasksForDate => 'यो मितिको लागि कुनै कार्य छैन';

  @override
  String get addTaskHint => 'नयाँ कार्य थप्न + बटन थिच्नुहोस्';

  @override
  String get addNewTask => 'नयाँ कार्य थप्नुहोस्';

  @override
  String get addTaskDescription => 'यहाँ कार्य थप्ने सुविधा उपलब्ध हुनेछ।';

  @override
  String get cancel => 'रद्द गर्नुहोस्';

  @override
  String get add => 'थप्नुहोस्';

  @override
  String get close => 'बन्द गर्नुहोस्';

  @override
  String get description => 'विवरण:';

  @override
  String get time => 'समय:';

  @override
  String get status => 'स्थिति:';

  @override
  String get pending => 'पेंडिङ';

  @override
  String get inProgress => 'प्रगतिको क्रममा';

  @override
  String get done => 'पूरा भयो';

  @override
  String get filterTasks => 'कार्यहरू फिल्टर गर्नुहोस्';

  @override
  String get sortTasks => 'कार्यहरू क्रमबद्ध गर्नुहोस्';

  @override
  String get settings => 'सेटिङहरू';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get searchFunctionality => 'खोज सुविधा चाँडै आउनेछ';

  @override
  String get filterFunctionality => 'फिल्टर सुविधा चाँडै आउनेछ';

  @override
  String get sortFunctionality => 'क्रमबद्ध सुविधा चाँडै आउनेछ';

  @override
  String get settingsFunctionality => 'सेटिङ सुविधा चाँडै आउनेछ';

  @override
  String get next => 'अर्को';

  @override
  String get start => 'लगइन गर्नुहोस्';

  @override
  String get pleaseEnterValidEmail => 'Please enter valid email';

  @override
  String get titleOne =>
      'तपाईंका सबै दैनिक कार्य व्यवस्थित र तपाईंको पूर्ण नियन्त्रणमा छन्';

  @override
  String get titleTwo =>
      'आफ्ना सहकर्मी र टोलीसँग छिटो र प्रभावकारी रूपमा सम्पर्क गर्नुहोस्';

  @override
  String get titleThree => 'आफ्नो मोबाइलबाट सजिलै आफ्नो कार्य पूरा गर्नुहोस्';

  @override
  String get descOne =>
      'तपाईंका सबै दैनिक कार्यहरू अनुगमन गर्नुहोस्, प्राथमिकताहरू व्यवस्थित गर्नुहोस्, र प्रत्येक कार्य पूरा गर्दा उपलब्धिको अनुभव गर्नुहोस्। सरल र स्पष्ट चरणहरूले तपाईंलाई आफ्नो काममा ध्यान केन्द्रित गर्न मद्दत गर्दछ।';

  @override
  String get descTwo =>
      'टोलीसँग संवाद गर्नुहोस्, पछिल्लो अपडेटहरू हेर्नुहोस्, र मानव संसाधन सम्बन्धी कुनै पनि कुरा सोध्नुहोस् — यो सबै एप भित्रै।';

  @override
  String get descThree =>
      'वाज़ेन एप मार्फत तपाईंले कुनै पनि समयमा र स्थानबाट सबै अनुरोध र प्रशासनिक कारोबारहरूको समीक्षा र स्वीकृति गर्न सक्नुहुन्छ — केवल एक क्लिकमा, औपचारिक र सुरक्षित रूपमा।';

  @override
  String get startDay => 'कार्य दिन सुरु गर्नुहोस्';

  @override
  String get endDay => 'कार्य दिन समाप्त गर्नुहोस्';

  @override
  String get startBreak => 'ब्रेक सुरु गर्नुहोस्';

  @override
  String get endBreak => 'ब्रेक समाप्त गर्नुहोस्';

  @override
  String get startWork => 'काम सुरु गर्नुहोस्';

  @override
  String get noUpcomingEvents => 'कुनै आगामी कार्यक्रम छैन';

  @override
  String get todayTasks => 'आजका कार्यहरू';

  @override
  String get viewAll => 'सबै हेर्नुहोस्';

  @override
  String get latestRequests => 'नवीनतम अनुरोधहरू';

  @override
  String get priority => 'प्राथमिकता';

  @override
  String get choosePriority => 'प्राथमिकता छान्नुहोस्';

  @override
  String get updatedSuccess => 'सफलतापूर्वक अद्यावधिक गरियो';

  @override
  String get noTasksRecently => 'हालै कुनै कार्य थपिएको छैन';

  @override
  String get permission => 'अनुमति अनुरोध';

  @override
  String get upcomingEvents => 'आगामी कार्यक्रमहरू';

  @override
  String get upComingEvents => 'आगामी घटनाहरू';

  @override
  String get startAt => 'सुरु समय :';

  @override
  String get allRequests => 'सबै अनुरोधहरू';

  @override
  String get pendingRequests => 'लम्बित अनुरोधहरू';

  @override
  String get createRequest => 'अनुरोध सिर्जना गर्नुहोस्';

  @override
  String get noPendingRequests => 'कुनै लम्बित अनुरोध छैन';

  @override
  String get noAcceptedRequests => 'कुनै स्वीकृत अनुरोध छैन';

  @override
  String get noRejectedRequests => 'कुनै अस्वीकृत अनुरोध छैन';

  @override
  String get earlyExit => 'छिटो बाहिरिनु';

  @override
  String get lateAttendance => 'ढिला उपस्थिती';

  @override
  String get workErrand => 'काम सम्बन्धी जिम्मेवारी';

  @override
  String get exitAndReturn => 'कार्य समयमा बाहिरिनु र फर्कनु';

  @override
  String get absence => 'अनुपस्थिती';

  @override
  String get requestType => 'अनुरोध प्रकार';

  @override
  String get date => 'मिति';

  @override
  String get fromTime => 'समयदेखि';

  @override
  String get toTime => 'समयसम्म';

  @override
  String get fromDate => 'मितिबाट';

  @override
  String get toDate => 'मिति सम्म';

  @override
  String get desc => 'विवरण';

  @override
  String get descHint => 'अनुरोधको विवरण प्रविष्ट गर्नुहोस्';

  @override
  String get chooseRequestType => 'अनुरोध प्रकार छान्नुहोस्';

  @override
  String get biometricAuthentication => 'Biometric authentication';

  @override
  String get successfullyEnableBiometric => 'successfully enable biometric';

  @override
  String get successfullyDisableBiometric => 'successfully disable biometric';

  @override
  String get send => 'पठाउनुहोस्';

  @override
  String get selectTime => 'समय छान्नुहोस्';

  @override
  String get vacationType => 'बिदाको प्रकार';

  @override
  String get chooseVacationType => 'बिदाको प्रकार छान्नुहोस्';

  @override
  String get amount => 'रकम';

  @override
  String get enterAmount => 'रकम प्रविष्ट गर्नुहोस्';

  @override
  String get attendanceType => 'उपस्थिती प्रकार';

  @override
  String get chooseAttendanceType => 'उपस्थिती प्रकार छान्नुहोस्';

  @override
  String get vacation => 'बिदा';

  @override
  String get custody => 'सम्पत्ति जिम्मेवारी';

  @override
  String get advance => 'अग्रिम भुक्तानी';

  @override
  String get fingerprint => 'औंठाछाप';

  @override
  String get firstShiftAttendance => 'पहिलो पालाको उपस्थिती';

  @override
  String get firstShiftDeparture => 'पहिलो पालाबाट प्रस्थान';

  @override
  String get secondShiftAttendance => 'दोस्रो पालाको उपस्थिती';

  @override
  String get secondShiftDeparture => 'दोस्रो पालाबाट प्रस्थान';

  @override
  String get annual => 'वार्षिक';

  @override
  String get emergency => 'आपतकालीन';

  @override
  String get sick => 'बिमारी';

  @override
  String get exceptional => 'असाधारण';

  @override
  String get withoutSalary => 'बिनाअवैतनिक';

  @override
  String get maternityLeave => 'मातृत्व बिदा';

  @override
  String get paternityLeave => 'पितृत्व बिदा';

  @override
  String get bereavementLeave => 'शोक बिदा';

  @override
  String get approvalRequests => 'स्वीकृति अनुरोध';

  @override
  String get acceptedRequests => 'स्वीकृत अनुरोधहरू';

  @override
  String get declinedRequests => 'अस्वीकृत अनुरोधहरू';

  @override
  String get detailsFound => 'कुनै विवरण फेला परेन';

  @override
  String get enterCurrentPassword => 'हालको पासवर्ड प्रविष्ट गर्नुहोस्';

  @override
  String get enterNewPassword => 'नयाँ पासवर्ड प्रविष्ट गर्नुहोस्';

  @override
  String get enterConfirmPassword => 'नयाँ पासवर्ड पुष्टि गर्नुहोस्';

  @override
  String get confirm => 'पुष्टि गर्नुहोस्';

  @override
  String get validationMsg1 => 'न्यूनतम लम्बाइ: जस्तै ८ वा बढी अक्षर।';

  @override
  String get validationMsg2 =>
      'कम्तीमा एउटा ठूला अंग्रेजी अक्षर (A–Z) हुनुहोस्।';

  @override
  String get validationMsg3 =>
      'कम्तीमा एउटा साना अंग्रेजी अक्षर (a–z) हुनुहोस्।';

  @override
  String get validationMsg4 => 'कम्तीमा एउटा संख्या (0–9) हुनुहोस्।';

  @override
  String get validationMsg5 => 'विशेष प्रतीक हुनुहोस्: जस्तै !@#%^&*()_+।';

  @override
  String get validationMsg6 => 'पासवर्ड मेल खानुपर्छ';

  @override
  String get profile => 'मेरो प्रोफाइल';

  @override
  String get phone => 'फोन नम्बर';

  @override
  String get nationality => 'राष्ट्रियता';

  @override
  String get nationalId => 'राष्ट्रिय परिचयपत्र नम्बर';

  @override
  String get camera => 'क्यामेरा';

  @override
  String get gallery => 'ग्यालरी';

  @override
  String get monthJanuary => 'जनवरी';

  @override
  String get monthFebruary => 'फेब्रुअरी';

  @override
  String get monthMarch => 'मार्च';

  @override
  String get monthApril => 'अप्रिल';

  @override
  String get monthMay => 'मे';

  @override
  String get monthJune => 'जुन';

  @override
  String get monthJuly => 'जुलाई';

  @override
  String get monthAugust => 'अगस्ट';

  @override
  String get monthSeptember => 'सेप्टेम्बर';

  @override
  String get monthOctober => 'अक्टोबर';

  @override
  String get monthNovember => 'नोभेम्बर';

  @override
  String get monthDecember => 'डिसेम्बर';

  @override
  String get netSalary => 'शुद्ध तलब';

  @override
  String get insuranceDeduct => 'बीमा कटौती';

  @override
  String get taxDeduct => 'कर कटौती';

  @override
  String get totalSalary => 'कुल तलब';

  @override
  String get newProject => 'New Project';

  @override
  String get projectName => 'Project name';

  @override
  String get projectDescription => 'Project description';

  @override
  String get projectStatus => 'Project status';

  @override
  String get durationOfProjectCompletion => 'Duration of project completion';

  @override
  String get initialBudget => 'Initial budget';

  @override
  String get team => 'Team';

  @override
  String get startFirstPeriod => 'पहिलो पालाको समय सुरु';

  @override
  String get startSecondPeriod => 'दोस्रो पालाको समय सुरु';

  @override
  String get breakFirstPeriod => 'पहिलो पालाको विश्राम';

  @override
  String get breakSecondPeriod => 'दोस्रो पालाको विश्राम';

  @override
  String get endFirstPeriod => 'पहिलो पालाको समय समाप्त';

  @override
  String get endSecondPeriod => 'दोस्रो पालाको समय समाप्त';

  @override
  String get wazenSystemDesc =>
      'एक स्मार्ट प्रणाली जसले कम्पनीमा कर्मचारी व्यवस्थापन प्रक्रियाहरू सजिलो र व्यवस्थित बनाउन मद्दत गर्दछ — उपस्थिती, बिदा, तलब, र प्रोफाइल व्यवस्थापन।';

  @override
  String get contactUsCreateTicket =>
      'सम्पर्क गर्नुहोस् / टिकट सिर्जना गर्नुहोस्';

  @override
  String get followSocialMedia => 'हाम्रा सामाजिक सञ्जालमा अनुसरण गर्नुहोस्';

  @override
  String get sendEmailToUs => 'हाम्रो आधिकारिक इमेलमा पठाउनुहोस्';

  @override
  String get forgetText =>
      'यदि तपाईंले पासवर्ड बिर्सनुभयो भने, नयाँ पासवर्डको लागि तल अनुरोध गर्नुहोस्। तपाईंले केवल आफ्नो इमेल प्रविष्ट गर्नुपर्छ र एकपटक प्रयोग हुने प्रमाणीकरण कोड प्राप्त गर्नुहुनेछ।';

  @override
  String get faq => 'सामान्य प्रश्नहरू';

  @override
  String get sr => 'रियाल';

  @override
  String get settingProfile => 'प्रोफाइल सेटिङ';

  @override
  String get personalInfo => 'व्यक्तिगत जानकारी';

  @override
  String get personalTitle => '(नाम, इमेल, फोन नम्बर, पद...)';

  @override
  String get security => 'गोपनीयता र सुरक्षा';

  @override
  String get securityTitle => 'पासवर्ड परिवर्तन, गोपनीयता नीति';

  @override
  String get favourite => 'पसन्द';

  @override
  String get appLanguage => 'एप भाषा';

  @override
  String get languageTitle => 'एप प्रदर्शन भाषा';

  @override
  String get darkMode => 'डार्क मोड';

  @override
  String get darkTitle => 'डार्क मोड सक्षम / अक्षम गर्नुहोस्';

  @override
  String get notification => 'सूचनाहरू';

  @override
  String get notificationTitle => 'एप सूचनाहरू सक्षम / अक्षम गर्नुहोस्';

  @override
  String get support => 'मद्दत र समर्थन';

  @override
  String get commonTitle => 'एपमा सबैभन्दा बारम्बार सोधिने प्रश्नहरू';

  @override
  String get contact => 'सम्पर्क गर्नुहोस् / टिकट सिर्जना गर्नुहोस्';

  @override
  String get contactTitle =>
      'समस्या प्रत्यक्ष रूपमा समर्थन टोलीमा रिपोर्ट गर्नुहोस्';

  @override
  String get logOut => 'लगआउट गर्नुहोस्';

  @override
  String get noFaq => 'कुनै सामान्य प्रश्न छैन';

  @override
  String get main => 'मुख्य पृष्ठ';

  @override
  String get reports => 'प्रतिवेदनहरू';

  @override
  String get request => 'अनुरोधहरू';

  @override
  String get more => 'थप';

  @override
  String get employees => 'Employees';

  @override
  String get projects => 'Projects';

  @override
  String get performance => 'Performance';

  @override
  String get docType => 'Doc Type:';

  @override
  String get createdBy => 'Created by:';

  @override
  String get generalAlert => 'General Alert';

  @override
  String get alertType => 'Alert Type';

  @override
  String get selectAlertType => 'Select Alert Type';

  @override
  String get alertTitle => 'Alert Title';

  @override
  String get shortDescription => 'Short Description';

  @override
  String get executionDuration => 'Execution Duration';

  @override
  String get selectDate => 'Select Date';

  @override
  String get sending => 'Sending...';

  @override
  String get pleaseSelectAlertType => 'Please select alert type';

  @override
  String get pleaseAddAlertTitle => 'Please add alert title';

  @override
  String get pleaseAddDescription => 'Please add description';

  @override
  String get pleaseSelectEmployees => 'Please select employees';

  @override
  String get alertSentSuccessfully => 'Alert sent successfully';

  @override
  String get noDataAvailable => 'No data available yet';

  @override
  String get selectEmployee => 'Select Employee';

  @override
  String get selectItems => 'Select Items';

  @override
  String get doneButton => 'Done';

  @override
  String get addProject => 'Add Project';

  @override
  String get alertDesc => 'Alert Description';

  @override
  String get descDetails => 'Enter Alert Description';

  @override
  String get projectDesc => 'Project Description';

  @override
  String get projectDetails => 'Enter Project Description';

  @override
  String get addTask => 'Add Task';

  @override
  String get chooseProject => 'Choose Project';

  @override
  String get taskDesc => 'Task Description';

  @override
  String get chooseStage => 'Choose Status';

  @override
  String get users => 'Users';

  @override
  String get statue => 'Status';

  @override
  String get enterTaskDesc => 'Enter Task Description';

  @override
  String get selectProject => 'Please select a project';

  @override
  String get enterTaskTitle => 'Please enter a task title';

  @override
  String get selectUsers => 'Please select users';

  @override
  String get daily => 'Daily';

  @override
  String get monthly => 'Monthly';

  @override
  String get quarterly => 'Quarterly';

  @override
  String get halfYearly => 'Half Yearly';

  @override
  String get yearly => 'Yearly';

  @override
  String get employee => 'Employee';

  @override
  String get totalEmployees => 'Total Employees';

  @override
  String get activeToday => 'Active Today';

  @override
  String get attendanceRate => 'Attendance Rate';

  @override
  String get averagePerformance => 'Average Performance';

  @override
  String get attendanceTitle => 'Attendance Rate';

  @override
  String get attendanceSubtitle => 'Excellent attendance and clear commitment';

  @override
  String get employeesListTitle => 'Employees List';

  @override
  String get employeesListSubtitle =>
      'Keep recognizing top performers,the impact is always great';

  @override
  String get attenders => 'Attendence';

  @override
  String get vacations => 'Vacations';

  @override
  String get employeeDetail => 'Employee Details';

  @override
  String get generalInfo => 'General Info';

  @override
  String get employmentInfo => 'Employment Info';

  @override
  String get jobPerformance => 'Job Performance';

  @override
  String get company => 'Company';

  @override
  String get employmentType => 'Employment Type';

  @override
  String get salary => 'Salary';

  @override
  String get employmentNo => 'Employment No';

  @override
  String get workPeriod => 'Work Period';

  @override
  String get generalPerformanceSummary => 'Overall Performance Summary';

  @override
  String get documentsAccepted => 'Accepted Documents';

  @override
  String get documentsPending => 'Pending Documents';

  @override
  String get documentsRejected => 'Rejected Documents';

  @override
  String get tasksCompleted => 'Completed';

  @override
  String get tasksInProgress => 'In Progress';

  @override
  String get tasksDelayed => 'Overdue';

  @override
  String get accepted => 'Accepted';

  @override
  String get rejected => 'Rejected';

  @override
  String get searchNoOrLetter => 'write a number or letter';

  @override
  String get project => 'Project';

  @override
  String get currentProjects => 'Current Projects';

  @override
  String get employeesCount => 'Employees Count';

  @override
  String get sales => 'Sales';

  @override
  String get latestUpdates => 'Latest Updates';

  @override
  String get followKeyEvents => 'Follow the key points and events';

  @override
  String get closedProjects => 'Closed Projects';

  @override
  String get activeProjects => 'Active Projects';

  @override
  String get trackCurrentProjects =>
      'You can track the status of current projects';

  @override
  String get generalActivity => 'General Activity';

  @override
  String get teamOverallProgress => 'View your team’s overall progress clearly';

  @override
  String get totalTasks => 'Total Tasks';

  @override
  String get completedTasks => 'Completed Tasks';

  @override
  String get discoverCompanyProjectsDetails =>
      'Explore your company’s project details';

  @override
  String get createReport => 'Create Report';

  @override
  String get credits => 'Credits';

  @override
  String get noDocuments => 'No Documents Found';

  @override
  String get latestDocumentsTitle => 'Latest Documents';

  @override
  String get latestDocumentsSubtitle => 'Explore the latest reviews';

  @override
  String get sortBy => 'Sort By';

  @override
  String get reset => 'Reset';

  @override
  String get apply => 'Apply';

  @override
  String get sortByDate => 'Newest to Oldest';

  @override
  String get totalSales => 'Total Sales';

  @override
  String get totalPurchases => 'Total Purchases';

  @override
  String get purchases => 'Purchases';

  @override
  String get completedProject => 'Completed Projects';

  @override
  String get overdueProjects => 'Overdue Projects';

  @override
  String get employeeAccount => 'Employee Account';

  @override
  String get ownerAccount => 'Owner Account';
}
