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
  String get openSetting => 'سیٹنگ کھولیں';

  @override
  String get biometricsNotEnableFromSetting =>
      'سیٹنگز سے بایومیٹرکس فعال نہیں ہیں';

  @override
  String get loginWithBiometric => 'بایومیٹرک کے ذریعے حاضری';

  @override
  String get biometricsNotEnableFromDevice =>
      'اس ڈیوائس میں بایومیٹرکس فعال نہیں ہیں';

  @override
  String get password => 'پاس ورڈ';

  @override
  String get noneBody => 'کوئی مواد نہیں';

  @override
  String get invalid => 'غلط';

  @override
  String get noneTime => 'کوئی وقت نہیں';

  @override
  String get noneTitle => 'کوئی عنوان نہیں';

  @override
  String get noneDate => 'کوئی تاریخ نہیں';

  @override
  String get someErrorOccurred => 'کچھ خرابی پیش آ گئی';

  @override
  String get downloadFile => 'فائل ڈاؤن لوڈ کریں';

  @override
  String downloadFileConfirm(Object fileName) {
    return 'کیا آپ فائل \"$fileName\" ڈاؤن لوڈ کرنا چاہتے ہیں؟\n\nفائل محفوظ کرنے کے لیے ایپ کو اسٹوریج کی اجازت درکار ہوگی۔';
  }

  @override
  String fileSizeLabel(Object fileSize) {
    return 'فائل کا سائز: $fileSize';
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
  String get pleaseEnterValidEmail => 'براہ کرم درست ای میل درج کریں';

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
  String get biometricAuthentication => 'بایومیٹرک تصدیق';

  @override
  String get successfullyEnableBiometric => 'بایومیٹرکس کامیابی سے فعال ہو گیا';

  @override
  String get successfullyDisableBiometric =>
      'بایومیٹرکس کامیابی سے غیر فعال ہو گیا';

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
  String get employees => 'ملازمین';

  @override
  String get projects => 'منصوبے';

  @override
  String get performance => 'کارکردگی';

  @override
  String get docType => 'دستاویز کی قسم :';

  @override
  String get createdBy => 'تیار کردہ:';

  @override
  String get generalAlert => 'عام اطلاع';

  @override
  String get alertType => 'اطلاع کی قسم';

  @override
  String get selectAlertType => 'اطلاع کی قسم منتخب کریں';

  @override
  String get alertTitle => 'اطلاع کا عنوان';

  @override
  String get shortDescription => 'مختصر وضاحت';

  @override
  String get executionDuration => 'عملدرآمد کی مدت';

  @override
  String get selectDate => 'تاریخ منتخب کریں';

  @override
  String get sending => 'بھیجا جا رہا ہے...';

  @override
  String get pleaseSelectAlertType => 'براہ کرم اطلاع کی قسم منتخب کریں';

  @override
  String get pleaseAddAlertTitle => 'براہ کرم اطلاع کا عنوان شامل کریں';

  @override
  String get pleaseAddDescription => 'براہ کرم وضاحت شامل کریں';

  @override
  String get pleaseSelectEmployees => 'براہ کرم ملازمین منتخب کریں';

  @override
  String get alertSentSuccessfully => 'اطلاع کامیابی سے بھیج دی گئی';

  @override
  String get noDataAvailable => 'ابھی کوئی ڈیٹا دستیاب نہیں';

  @override
  String get selectEmployee => 'ملازم منتخب کریں';

  @override
  String get selectItems => 'آئٹمز منتخب کریں';

  @override
  String get doneButton => 'مکمل';

  @override
  String get addProject => 'منصوبہ شامل کریں';

  @override
  String get alertDesc => 'اطلاع کی وضاحت';

  @override
  String get descDetails => 'اطلاع کی وضاحت درج کریں';

  @override
  String get projectDesc => 'منصوبے کی وضاحت';

  @override
  String get projectDetails => 'منصوبے کی وضاحت درج کریں';

  @override
  String get addTask => 'کام شامل کریں';

  @override
  String get chooseProject => 'منصوبہ منتخب کریں';

  @override
  String get taskDesc => 'کام کی وضاحت';

  @override
  String get chooseStage => 'حالت منتخب کریں';

  @override
  String get users => 'صارفین';

  @override
  String get statue => 'حالت';

  @override
  String get enterTaskDesc => 'کام کی وضاحت درج کریں';

  @override
  String get selectProject => 'منصوبے کا نام منتخب کرنا ضروری ہے';

  @override
  String get enterTaskTitle => 'کام کا عنوان درج کرنا ضروری ہے';

  @override
  String get selectUsers => 'صارفین منتخب کرنا ضروری ہے';

  @override
  String get daily => 'روزانہ';

  @override
  String get monthly => 'ماہانہ';

  @override
  String get quarterly => 'سہ ماہی';

  @override
  String get halfYearly => 'نصف سالانہ';

  @override
  String get yearly => 'سالانہ';

  @override
  String get employee => 'ملازم';

  @override
  String get totalEmployees => 'کل ملازمین';

  @override
  String get activeToday => 'آج فعال';

  @override
  String get attendanceRate => 'حاضری کی شرح';

  @override
  String get averagePerformance => 'اوسط کارکردگی';

  @override
  String get attendanceTitle => 'حاضری کی شرح';

  @override
  String get attendanceSubtitle => 'حاضری شاندار ہے اور وابستگی واضح ہے';

  @override
  String get employeesListTitle => 'ملازمین کی فہرست';

  @override
  String get employeesListSubtitle =>
      'نمایاں ملازمین کی حوصلہ افزائی جاری رکھیں، اثر ہمیشہ بڑا ہوتا ہے';

  @override
  String get attenders => 'حاضر';

  @override
  String get vacations => 'چھٹیاں';

  @override
  String get employeeDetail => 'ملازم کی تفصیلات';

  @override
  String get generalInfo => 'عمومی معلومات';

  @override
  String get employmentInfo => 'ملازمت کی معلومات';

  @override
  String get jobPerformance => 'کارکردگی';

  @override
  String get company => 'کمپنی';

  @override
  String get employmentType => 'ملازمت کی قسم';

  @override
  String get salary => 'تنخواہ';

  @override
  String get employmentNo => 'ملازمت نمبر';

  @override
  String get workPeriod => 'کام کا دورانیہ';

  @override
  String get generalPerformanceSummary => 'عمومی کارکردگی کا خلاصہ';

  @override
  String get documentsAccepted => 'منظور شدہ دستاویزات';

  @override
  String get documentsPending => 'زیر التواء دستاویزات';

  @override
  String get documentsRejected => 'مسترد شدہ دستاویزات';

  @override
  String get tasksCompleted => 'مکمل';

  @override
  String get tasksInProgress => 'جاری';

  @override
  String get tasksDelayed => 'تاخیر کا شکار';

  @override
  String get accepted => 'منظور شدہ';

  @override
  String get rejected => 'مسترد شدہ';

  @override
  String get searchNoOrLetter => 'نمبر یا حرف درج کریں';

  @override
  String get project => 'منصوبہ';

  @override
  String get currentProjects => 'موجودہ منصوبے';

  @override
  String get employeesCount => 'ملازمین کی تعداد';

  @override
  String get sales => 'فروخت';

  @override
  String get latestUpdates => 'تازہ ترین اپڈیٹس';

  @override
  String get followKeyEvents => 'اہم نکات اور واقعات پر نظر رکھیں';

  @override
  String get closedProjects => 'مکمل شدہ منصوبے';

  @override
  String get activeProjects => 'فعال منصوبے';

  @override
  String get trackCurrentProjects => 'موجودہ منصوبوں کی حالت دیکھیں';

  @override
  String get generalActivity => 'عمومی سرگرمی';

  @override
  String get teamOverallProgress =>
      'اپنی ٹیم کی مجموعی پیش رفت واضح طور پر دیکھیں';

  @override
  String get totalTasks => 'کل کام';

  @override
  String get completedTasks => 'مکمل کاموں کی تعداد';

  @override
  String get discoverCompanyProjectsDetails =>
      'اپنی کمپنی کے منصوبوں کی تفصیلات دریافت کریں';

  @override
  String get createReport => 'رپورٹ تیار کریں';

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
  String get credits => 'کریڈٹس';

  @override
  String get noDocuments => 'کوئی دستاویز موجود نہیں';

  @override
  String get latestDocumentsTitle => 'تازہ ترین دستاویزات';

  @override
  String get latestDocumentsSubtitle => 'تازہ ترین جائزے دیکھیں';

  @override
  String get sortBy => 'ترتیب دیں';

  @override
  String get reset => 'ری سیٹ';

  @override
  String get apply => 'لاگو کریں';

  @override
  String get sortByDate => 'نئے سے پرانے';

  @override
  String get totalSales => 'کل فروخت';

  @override
  String get totalPurchases => 'کل خریداری';

  @override
  String get purchases => 'خریداری';

  @override
  String get completedProject => 'مکمل منصوبے';

  @override
  String get overdueProjects => 'تاخیر شدہ منصوبے';

  @override
  String get employeeAccount => 'ملازم اکاؤنٹ';

  @override
  String get ownerAccount => 'منیجر اکاؤنٹ';

  @override
  String get totalRevenue => 'Revenue';

  @override
  String get totalExpense => 'Expenses';

  @override
  String get netProfit => 'Net Profit';

  @override
  String get lastLogin => 'آخری لاگ ان';

  @override
  String get companyPhone => 'کمپنی فون';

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
