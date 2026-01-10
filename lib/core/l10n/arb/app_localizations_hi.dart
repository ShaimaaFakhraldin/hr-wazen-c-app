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
  String get noDateFound => 'No date found';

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
  String get chooseAStatus => 'Choose a status';

  @override
  String get noDescription => 'There is no description';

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
  String get pleaseEnterValidEmail => 'Please enter valid email';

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
  String get biometricAuthentication => 'Biometric authentication';

  @override
  String get successfullyEnableBiometric => 'successfully enable biometric';

  @override
  String get successfullyDisableBiometric => 'successfully disable biometric';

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
}
