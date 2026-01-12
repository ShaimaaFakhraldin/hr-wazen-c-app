// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get welcomMsg => 'وازن میں خوش آمدید';

  @override
  String get email => 'ای میل';

  @override
  String get loginTitle => 'لاگ ان';

  @override
  String get loginSuccess => 'کامیابی سے لاگ ان ہو گیا';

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
  String get password => 'پاس ورڈ';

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
  String get emailValidation => 'ای میل کا فیلڈ ضروری ہے';

  @override
  String get passwordValidation => 'فیلڈ ضروری ہے';

  @override
  String get rememberMe => 'مجھے یاد رکھیں';

  @override
  String get buttonProcessingText => 'لوڈ ہو رہا ہے...';

  @override
  String get forgetPassword => 'پاس ورڈ بھول گئے؟';

  @override
  String get enterYourPassword => 'اپنا پاس ورڈ درج کریں';

  @override
  String get enterYourEmail => 'اپنا ای میل درج کریں';

  @override
  String get unexpectedError => 'غیر متوقع خرابی';

  @override
  String get attendance => 'حاضری';

  @override
  String get permissions => 'اجازتیں';

  @override
  String get files => 'فائلیں';

  @override
  String get overTime => 'اضافی وقت';

  @override
  String get finance => 'مالیات';

  @override
  String get holidays => 'چھٹیاں';

  @override
  String get details => 'تفصیلات';

  @override
  String get chooseItem => 'براہ کرم ایک آئٹم منتخب کریں';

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
  String get search => 'تلاش کریں';

  @override
  String get delay => 'تاخیر';

  @override
  String get absenceTitle => 'غیابی';

  @override
  String get overTimeRate => 'اضافی وقت کی شرح';

  @override
  String get netOverTime => 'خالص اضافی وقت';

  @override
  String get totalOverTime => 'کل اضافی وقت';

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
  String get appTitle => 'کام';

  @override
  String get task => 'ٹاسک';

  @override
  String get somethingWentWrong => 'کچھ غلط ہو گیا';

  @override
  String get taskDetails => 'ٹاسک کی تفصیلات';

  @override
  String get delete => 'حذف کریں';

  @override
  String get days => 'دن';

  @override
  String get hours => 'گھنٹے';

  @override
  String get late => 'دیر';

  @override
  String get early => 'جلدی';

  @override
  String get absent => 'غائب';

  @override
  String get noNameFound => 'کوئی نام نہیں ملا';

  @override
  String get addComment => 'تبصرہ شامل کریں';

  @override
  String get noDateFound => 'No date found';

  @override
  String get comments => 'تبصرے';

  @override
  String get updates => 'اپ ڈیٹس';

  @override
  String get attachments => 'منسلکات';

  @override
  String get taskDuration => 'ٹاسک کی مدت';

  @override
  String get startsAt => 'شروع ہوتا ہے';

  @override
  String get endsAt => 'ختم ہوتا ہے';

  @override
  String get none => 'کوئی نہیں';

  @override
  String get taskTitle => 'ٹاسک کا عنوان';

  @override
  String get taskStatus => 'ٹاسک کی حالت';

  @override
  String get noUpdates => 'کوئی اپ ڈیٹس نہیں';

  @override
  String get noAttachments => 'کوئی منسلکات نہیں';

  @override
  String get noCommentsYet => 'ابھی تک کوئی تبصرہ نہیں';

  @override
  String get editCommentTitle => 'تبصرہ ترمیم کریں';

  @override
  String get addReplyTitle => 'جواب شامل کریں';

  @override
  String get writeYourReplyHere => 'اپنا جواب یہاں لکھیں...';

  @override
  String get deleteCommentConfirmation =>
      'کیا آپ واقعی یہ تبصرہ حذف کرنا چاہتے ہیں؟';

  @override
  String get deleteCommentTitle => 'تبصرہ حذف کریں';

  @override
  String get replyToCommentTitle => 'تبصرہ کا جواب دیں';

  @override
  String get taskDescriptionTitle => 'ٹاسک کی وضاحت';

  @override
  String get updateDescriptionTitle => 'وضاحت کو اپ ڈیٹ کریں';

  @override
  String get chooseAStatus => 'Choose a status';

  @override
  String get noDescription => 'There is no description';

  @override
  String get tasks => 'کام';

  @override
  String get noTasksForDate => 'اس تاریخ کے لیے کوئی کام نہیں';

  @override
  String get addTaskHint => 'نیا کام شامل کرنے کے لیے + بٹن دبائیں';

  @override
  String get addNewTask => 'نیا کام شامل کریں';

  @override
  String get addTaskDescription => 'یہاں کام شامل کرنے کی خصوصیت لاگو ہوگی۔';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get add => 'شامل کریں';

  @override
  String get close => 'بند کریں';

  @override
  String get description => 'وضاحت:';

  @override
  String get time => 'وقت:';

  @override
  String get status => 'حالت:';

  @override
  String get pending => 'زیر التواء';

  @override
  String get inProgress => 'عمل میں';

  @override
  String get done => 'مکمل';

  @override
  String get filterTasks => 'کام فلٹر کریں';

  @override
  String get sortTasks => 'کام ترتیب دیں';

  @override
  String get settings => 'سیٹنگز';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get searchFunctionality => 'تلاش کی خصوصیت جلد آ رہی ہے';

  @override
  String get filterFunctionality => 'فلٹر کی خصوصیت جلد آ رہی ہے';

  @override
  String get sortFunctionality => 'ترتیب کی خصوصیت جلد آ رہی ہے';

  @override
  String get settingsFunctionality => 'سیٹنگز کی خصوصیت جلد آ رہی ہے';

  @override
  String get next => 'اگلا';

  @override
  String get start => 'لاگ ان';

  @override
  String get pleaseEnterValidEmail => 'Please enter valid email';

  @override
  String get titleOne => 'آپ کے تمام روزانہ کے کام ترتیب شدہ اور مکمل قابو میں';

  @override
  String get titleTwo => 'اپنے ساتھیوں اور ٹیم کے ساتھ فوری اور مؤثر رابطہ';

  @override
  String get titleThree => 'اپنے کام آسانی سے اپنے موبائل سے مکمل کریں';

  @override
  String get descOne =>
      'اپنے روزانہ کے کاموں کا خیال رکھیں، ترجیحات طے کریں، اور سادہ مراحل کے ساتھ توجہ برقرار رکھیں جو آپ کو کام مکمل کرنے میں مدد دیتے ہیں۔';

  @override
  String get descTwo =>
      'ٹیم کے ساتھ رابطہ کریں، تازہ ترین اپ ڈیٹس دیکھیں، اور انسانی وسائل سے متعلق کسی بھی چیز کے بارے میں براہ راست پوچھیں، اور یہ سب ایپ کے اندر سے ممکن ہے۔';

  @override
  String get descThree =>
      'وازن ایپ کے ذریعے آپ ہر درخواست اور انتظامی کارروائی کا جائزہ لے سکتے ہیں اور صرف ایک بٹن کی مدد سے منظور یا رد کرسکتے ہیں، کسی بھی وقت اور کسی بھی جگہ، سرکاری اور محفوظ طریقے سے۔';

  @override
  String get startDay => 'کام کا آغاز';

  @override
  String get endDay => 'دن کا اختتام';

  @override
  String get startBreak => 'وقفہ شروع';

  @override
  String get endBreak => 'وقفہ ختم';

  @override
  String get startWork => 'کام شروع کریں';

  @override
  String get noUpcomingEvents => 'کوئی آنے والے ایونٹس نہیں';

  @override
  String get todayTasks => 'آج کے کام';

  @override
  String get viewAll => 'سب دیکھیں';

  @override
  String get latestRequests => 'تازہ ترین درخواستیں';

  @override
  String get priority => 'ترجیح';

  @override
  String get choosePriority => 'ترجیح منتخب کریں';

  @override
  String get updatedSuccess => 'کامیابی سے اپ ڈیٹ ہو گیا';

  @override
  String get noTasksRecently => 'حال ہی میں کوئی کام شامل نہیں ہوا';

  @override
  String get permission => 'اجازت کی درخواست';

  @override
  String get upcomingEvents => 'آنے والے ایونٹس';

  @override
  String get upComingEvents => 'آنے والے واقعات';

  @override
  String get startAt => 'شروع ہوتا ہے:';

  @override
  String get allRequests => 'سب';

  @override
  String get pendingRequests => 'زیر التواء درخواستیں';

  @override
  String get createRequest => 'درخواست بنائیں';

  @override
  String get noPendingRequests => 'کوئی زیر التواء درخواستیں نہیں';

  @override
  String get noAcceptedRequests => 'کوئی منظور شدہ درخواستیں نہیں';

  @override
  String get noRejectedRequests => 'کوئی مسترد شدہ درخواستیں نہیں';

  @override
  String get earlyExit => 'جلدی روانگی';

  @override
  String get lateAttendance => 'دیر سے حاضری';

  @override
  String get workErrand => 'کام کی روانگی';

  @override
  String get exitAndReturn => 'کام کے دوران روانگی اور واپسی';

  @override
  String get absence => 'غیاب';

  @override
  String get requestType => 'درخواست کی قسم';

  @override
  String get date => 'تاریخ';

  @override
  String get fromTime => 'وقت سے';

  @override
  String get toTime => 'وقت تک';

  @override
  String get fromDate => 'تاریخ سے';

  @override
  String get toDate => 'تاریخ تک';

  @override
  String get desc => 'وضاحت';

  @override
  String get descHint => 'درخواست کی تفصیلات درج کریں';

  @override
  String get chooseRequestType => 'درخواست کی قسم منتخب کریں';

  @override
  String get biometricAuthentication => 'Biometric authentication';

  @override
  String get successfullyEnableBiometric => 'successfully enable biometric';

  @override
  String get successfullyDisableBiometric => 'successfully disable biometric';

  @override
  String get send => 'ارسال کریں';

  @override
  String get selectTime => 'وقت منتخب کریں';

  @override
  String get vacationType => 'چھٹی کی قسم';

  @override
  String get chooseVacationType => 'چھٹی کی قسم منتخب کریں';

  @override
  String get amount => 'رقم';

  @override
  String get enterAmount => 'رقم درج کریں';

  @override
  String get attendanceType => 'حاضری کی قسم';

  @override
  String get chooseAttendanceType => 'حاضری کی قسم منتخب کریں';

  @override
  String get vacation => 'چھٹی';

  @override
  String get custody => 'تحفظ';

  @override
  String get advance => 'ایڈوانس';

  @override
  String get fingerprint => 'فنگر پرنٹ';

  @override
  String get firstShiftAttendance => 'پہلی شفٹ کی حاضری';

  @override
  String get firstShiftDeparture => 'پہلی شفٹ سے روانگی';

  @override
  String get secondShiftAttendance => 'دوسری شفٹ کی حاضری';

  @override
  String get secondShiftDeparture => 'دوسری شفٹ سے روانگی';

  @override
  String get annual => 'سالانہ';

  @override
  String get emergency => 'ایمرجنسی';

  @override
  String get sick => 'بیماری';

  @override
  String get exceptional => 'استثنائی';

  @override
  String get withoutSalary => 'بغیر تنخواہ';

  @override
  String get maternityLeave => 'زچگی کی چھٹی';

  @override
  String get paternityLeave => 'والد کی چھٹی';

  @override
  String get bereavementLeave => 'وفات کی چھٹی';

  @override
  String get approvalRequests => 'منظوری کی درخواستیں';

  @override
  String get acceptedRequests => 'منظور شدہ';

  @override
  String get declinedRequests => 'مسترد شدہ';

  @override
  String get detailsFound => 'کوئی رپورٹ نہیں ملی';

  @override
  String get enterCurrentPassword => 'اپنا موجودہ پاس ورڈ درج کریں';

  @override
  String get enterNewPassword => 'نیا پاس ورڈ درج کریں';

  @override
  String get enterConfirmPassword => 'نئے پاس ورڈ کی تصدیق کریں';

  @override
  String get confirm => 'تصدیق کریں';

  @override
  String get validationMsg1 => 'کم از کم لمبائی: 8 حروف یا اس سے زیادہ';

  @override
  String get validationMsg2 => 'کم از کم ایک بڑا انگریزی حرف (A–Z)';

  @override
  String get validationMsg3 => 'کم از کم ایک چھوٹا انگریزی حرف (a–z)';

  @override
  String get validationMsg4 => 'کم از کم ایک نمبر (0–9)';

  @override
  String get validationMsg5 => 'کم از کم ایک خاص کردار: جیسے !@#%^&*()_+';

  @override
  String get validationMsg6 => 'پاس ورڈ کا میل کھانا';

  @override
  String get profile => 'میری ذاتی معلومات';

  @override
  String get phone => 'فون نمبر';

  @override
  String get nationality => 'قومیت';

  @override
  String get nationalId => 'شناختی کارڈ نمبر';

  @override
  String get camera => 'کیمرہ';

  @override
  String get gallery => 'گیلری';

  @override
  String get monthJanuary => 'جنوری';

  @override
  String get monthFebruary => 'فروری';

  @override
  String get monthMarch => 'مارچ';

  @override
  String get monthApril => 'اپریل';

  @override
  String get monthMay => 'مئی';

  @override
  String get monthJune => 'جون';

  @override
  String get monthJuly => 'جولائی';

  @override
  String get monthAugust => 'اگست';

  @override
  String get monthSeptember => 'ستمبر';

  @override
  String get monthOctober => 'اکتوبر';

  @override
  String get monthNovember => 'نومبر';

  @override
  String get monthDecember => 'دسمبر';

  @override
  String get netSalary => 'خالص تنخواہ';

  @override
  String get insuranceDeduct => 'انشورنس کٹوتی';

  @override
  String get taxDeduct => 'ٹیکس کٹوتی';

  @override
  String get totalSalary => 'کل تنخواہ';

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
  String get startFirstPeriod => 'پہلی شفٹ شروع کریں';

  @override
  String get startSecondPeriod => 'دوسری شفٹ شروع کریں';

  @override
  String get breakFirstPeriod => 'پہلی شفٹ وقفہ';

  @override
  String get breakSecondPeriod => 'دوسری شفٹ وقفہ';

  @override
  String get endFirstPeriod => 'پہلی شفٹ ختم';

  @override
  String get endSecondPeriod => 'دوسری شفٹ ختم';

  @override
  String get wazenSystemDesc =>
      'ایک سمارٹ سسٹم جو کمپنیوں میں ایچ آر کے کاموں کو آسان اور منظم کرنے کے لیے ڈیزائن کیا گیا ہے، جس میں حاضری، چھٹیاں، تنخواہیں اور ذاتی پروفائلز شامل ہیں۔';

  @override
  String get contactUsCreateTicket => 'ہم سے رابطہ کریں / ٹکٹ بنائیں';

  @override
  String get followSocialMedia => 'ہمارے سوشل میڈیا صفحات پر ہمیں فالو کریں';

  @override
  String get sendEmailToUs => 'ہمارے آفیشل ای میل پر پیغام بھیجیں';

  @override
  String get forgetText =>
      'اگر آپ اپنا پاس ورڈ بھول گئے ہیں، تو نیچے نیا پاس ورڈ طلب کر سکتے ہیں۔ بس اپنا ای میل درج کریں تاکہ ایک بار کا تصدیقی کوڈ وصول ہو۔';

  @override
  String get faq => 'اکثر پوچھے جانے والے سوالات';

  @override
  String get sr => 'ریال';

  @override
  String get settingProfile => 'پروفائل';

  @override
  String get personalInfo => 'میری ذاتی معلومات';

  @override
  String get personalTitle => '(نام، ای میل، فون نمبر، عہدہ...)';

  @override
  String get security => 'پرائیویسی اور سیکیورٹی';

  @override
  String get securityTitle => 'پاس ورڈ تبدیل کریں، پرائیویسی پالیسی';

  @override
  String get favourite => 'پسندیدہ';

  @override
  String get appLanguage => 'زبان';

  @override
  String get languageTitle => 'ایپ کی زبان';

  @override
  String get darkMode => 'ڈارک موڈ';

  @override
  String get darkTitle => 'ڈارک موڈ فعال یا غیر فعال کریں';

  @override
  String get notification => 'اطلاعات';

  @override
  String get notificationTitle => 'ایپ کی اطلاعیں فعال یا غیر فعال کریں';

  @override
  String get support => 'مدد اور سپورٹ';

  @override
  String get commonTitle => 'ایپ میں سب سے زیادہ پوچھے جانے والے سوالات';

  @override
  String get contact => 'ہم سے رابطہ کریں / ٹکٹ بنائیں';

  @override
  String get contactTitle => 'براہ راست سپورٹ ٹیم کو رپورٹ کریں';

  @override
  String get logOut => 'لاگ آؤٹ';

  @override
  String get noFaq => 'کوئی عام سوالات نہیں';

  @override
  String get main => 'ہوم';

  @override
  String get reports => 'رپورٹس';

  @override
  String get request => 'درخواستیں';

  @override
  String get more => 'مزید';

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
