// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get welcomMsg => 'مرحبا بك في وازن';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get loginTitle => 'تسجيل الدخول';

  @override
  String get loginSuccess => 'تم تسجيل الدخول بنجاح';

  @override
  String get openSetting => 'Open setting';

  @override
  String get biometricsNotEnableFromSetting =>
      'البصمه غير مفعله  من اعدادت التطبيق';

  @override
  String get loginWithBiometric => 'Attendance with biometric';

  @override
  String get biometricsNotEnableFromDevice =>
      'Biometrics not enable from this device';

  @override
  String get password => 'كلمة المرور';

  @override
  String get noneBody => 'بدون محتوى';

  @override
  String get invalid => 'غير صالح';

  @override
  String get noneTime => 'بدون وقت';

  @override
  String get noneTitle => 'بدون عنوان';

  @override
  String get noneDate => 'بدون تاريخ';

  @override
  String get someErrorOccurred => 'حدث خطأ ما';

  @override
  String get downloadFile => 'تحميل الملف';

  @override
  String downloadFileConfirm(Object fileName) {
    return 'هل تريد تحميل الملف \"$fileName\"؟\n\nسيحتاج التطبيق إلى إذن للوصول إلى التخزين لحفظ الملف.';
  }

  @override
  String fileSizeLabel(Object fileSize) {
    return 'File size: $fileSize';
  }

  @override
  String get emailValidation => 'حقل البريد الإلكتروني مطلوب';

  @override
  String get passwordValidation => 'الحقل مطلوب';

  @override
  String get rememberMe => 'تذكرني';

  @override
  String get buttonProcessingText => 'جاري التحميل...';

  @override
  String get forgetPassword => 'نسيت كلمة المرور';

  @override
  String get enterYourPassword => 'ادخل كلمة المرور';

  @override
  String get enterYourEmail => 'ادخل البريد الإلكتروني';

  @override
  String get unexpectedError => 'خطأ غير متوقع';

  @override
  String get attendance => 'الحضور';

  @override
  String get permissions => 'الأذونات';

  @override
  String get files => 'الملفات';

  @override
  String get overTime => 'الوقت الإضافي';

  @override
  String get finance => 'المالية';

  @override
  String get holidays => 'الإجازات';

  @override
  String get details => 'التفاصيل';

  @override
  String get chooseItem => 'يرجى اختيار عنصر';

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
  String get search => 'بحث';

  @override
  String get delay => 'التأخير';

  @override
  String get absenceTitle => 'الغياب';

  @override
  String get overTimeRate => 'معدل العمل الإضافي';

  @override
  String get netOverTime => 'صافي العمل الإضافي';

  @override
  String get totalOverTime => 'إجمالي العمل الإضافي';

  @override
  String get revenuesTitle => 'الإيرادات';

  @override
  String get expensesTitle => 'المصروفات';

  @override
  String get netProfitTitle => 'صافي الربح';

  @override
  String get generalReportsTitle => 'التقارير العامة';

  @override
  String get reportsSubtitle => 'قائمة بطاقات التقارير المتخصصة';

  @override
  String get salesReportsTitle => 'تقارير المبيعات';

  @override
  String get accountStatementReportsTitle => 'تقارير كشف الحساب';

  @override
  String get accountBalancesTitle => 'أرصدة الحسابات';

  @override
  String get selectDateTitle => 'اختر التاريخ';

  @override
  String get okButton => 'موافق';

  @override
  String get cancelButton => 'إلغاء';

  @override
  String get appTitle => 'المهام';

  @override
  String get task => 'مهمة';

  @override
  String get somethingWentWrong => 'حدث خطأ ما';

  @override
  String get taskDetails => 'تفاصيل المهمة';

  @override
  String get delete => 'حذف';

  @override
  String get days => 'أيام';

  @override
  String get hours => 'ساعات';

  @override
  String get late => 'تأخر';

  @override
  String get early => 'مبكر';

  @override
  String get absent => 'غياب';

  @override
  String get noNameFound => 'لا يوجد اسم';

  @override
  String get addComment => 'إضافة تعليق';

  @override
  String get noDateFound => 'No date found';

  @override
  String get comments => 'التعليقات';

  @override
  String get updates => 'التحديثات';

  @override
  String get attachments => 'المرفقات';

  @override
  String get taskDuration => 'مدة المهمة';

  @override
  String get startsAt => 'تبدأ في';

  @override
  String get endsAt => 'تنتهي في';

  @override
  String get none => 'لا يوجد';

  @override
  String get taskTitle => 'عنوان المهمة';

  @override
  String get taskStatus => 'حالة المهمة';

  @override
  String get noUpdates => 'لا توجد تحديثات';

  @override
  String get noAttachments => 'لا توجد مرفقات';

  @override
  String get noCommentsYet => 'لا توجد تعليقات بعد';

  @override
  String get editCommentTitle => 'تعديل التعليق';

  @override
  String get addReplyTitle => 'إضافة رد';

  @override
  String get writeYourReplyHere => 'اكتب ردك هنا...';

  @override
  String get deleteCommentConfirmation =>
      'هل أنت متأكد أنك تريد حذف هذا التعليق؟';

  @override
  String get deleteCommentTitle => 'حذف التعليق';

  @override
  String get replyToCommentTitle => 'الرد علي تعليق ';

  @override
  String get taskDescriptionTitle => 'وصف المهمة';

  @override
  String get updateDescriptionTitle => 'تحديث الوصف';

  @override
  String get chooseAStatus => 'Choose a status';

  @override
  String get noDescription => 'There is no description';

  @override
  String get tasks => 'المهام';

  @override
  String get noTasksForDate => 'لا توجد مهام لهذا التاريخ';

  @override
  String get addTaskHint => 'اضغط على زر + لإضافة مهمة جديدة';

  @override
  String get addNewTask => 'إضافة مهمة جديدة';

  @override
  String get addTaskDescription => 'سيتم تنفيذ وظيفة إضافة المهام هنا.';

  @override
  String get cancel => 'إلغاء';

  @override
  String get add => 'إضافة';

  @override
  String get close => 'إغلاق';

  @override
  String get description => 'الوصف:';

  @override
  String get time => 'الوقت:';

  @override
  String get status => 'الحالة:';

  @override
  String get pending => 'معلقة';

  @override
  String get inProgress => 'قيد التنفيذ';

  @override
  String get done => 'مكتملة';

  @override
  String get filterTasks => 'تصفية المهام';

  @override
  String get sortTasks => 'ترتيب المهام';

  @override
  String get settings => 'الإعدادات';

  @override
  String get comingSoon => 'قريباً';

  @override
  String get searchFunctionality => 'وظيفة البحث قريباً';

  @override
  String get filterFunctionality => 'وظيفة التصفية قريباً';

  @override
  String get sortFunctionality => 'وظيفة الترتيب قريباً';

  @override
  String get settingsFunctionality => 'وظيفة الإعدادات قريباً';

  @override
  String get next => 'التالي';

  @override
  String get start => 'تسجيل الدخول';

  @override
  String get pleaseEnterValidEmail => 'يرجى إدخال بريد إلكتروني صالح.';

  @override
  String get titleOne => 'كل مهامك اليومية مرتبة وتحت تحكّمك الكامل';

  @override
  String get titleTwo => 'تواصل فوري وفعّال مع زملاءك وفريق العمل ';

  @override
  String get titleThree => 'أنجز مهامك بكل سهولة  من جوالك';

  @override
  String get descOne =>
      'تتبّع مهامك اليومية، حدّد أولوياتك، وابقَ مركزًا بخطوات بسيطة تساعدك على إنجاز أعمالك.';

  @override
  String get descTwo =>
      'تواصل مع الفريق، تابع آخر التحديثات، واستفسر عن أي شيء يخص الموارد البشرية بشكل مباشر، وكل هذا من داخل التطبيق نفسه.';

  @override
  String get descThree =>
      'من خلال تطبيق وازن تقدر تراجع وتوافق على كل الطلبات والمعاملات الإدارية بضغطة زر، في أي وقت وأي مكان، وبشكل رسمي وآمن.';

  @override
  String get startDay => 'بدء الدوام';

  @override
  String get endDay => 'نهاية الدوام';

  @override
  String get startBreak => 'بدء الإستراحة';

  @override
  String get endBreak => 'نهاية الإستراحة';

  @override
  String get startWork => 'بدء العمل';

  @override
  String get noUpcomingEvents => 'لا توجد فعاليات قادمة';

  @override
  String get todayTasks => 'مهام اليوم';

  @override
  String get viewAll => 'عرض الجميع';

  @override
  String get latestRequests => 'أحدث الطلبات';

  @override
  String get priority => 'الأولوية';

  @override
  String get choosePriority => 'اختر أولوية';

  @override
  String get updatedSuccess => 'تم التحديث بنجاح';

  @override
  String get noTasksRecently => 'لا توجد مهام أضيفت مؤخراً';

  @override
  String get permission => 'طلب اذن';

  @override
  String get upcomingEvents => 'الفعاليات القادمة';

  @override
  String get upComingEvents => 'الاحداث القادمة';

  @override
  String get startAt => 'يبدأ في :';

  @override
  String get allRequests => 'الجميع';

  @override
  String get pendingRequests => 'الطلبات المعلقة';

  @override
  String get createRequest => 'إنشاء طلب';

  @override
  String get noPendingRequests => 'لا يوجد طلبات معلقة';

  @override
  String get noAcceptedRequests => 'لا يوجد طلبات مقبولة';

  @override
  String get noRejectedRequests => 'لا يوجد طلبات مرفوضة';

  @override
  String get earlyExit => 'خروج مبكر';

  @override
  String get lateAttendance => 'حضور متأخر';

  @override
  String get workErrand => 'مأمورية عمل';

  @override
  String get exitAndReturn => 'الخروج و العودة اثناء الدوام';

  @override
  String get absence => 'عدم الحضور';

  @override
  String get requestType => 'نوع الطلب';

  @override
  String get date => 'التاريخ';

  @override
  String get fromTime => 'من وقت';

  @override
  String get toTime => 'الي وقت';

  @override
  String get fromDate => 'من ';

  @override
  String get toDate => 'الي ';

  @override
  String get desc => 'الوصف';

  @override
  String get descHint => 'ادخل تفاصيل الطلب';

  @override
  String get chooseRequestType => 'اختر نوع الطلب';

  @override
  String get biometricAuthentication => 'تفعيل تسجيل الدخول بالبصمه';

  @override
  String get successfullyEnableBiometric => 'تم تفعيل البصمه بنجاح';

  @override
  String get successfullyDisableBiometric => 'تم وقف البصمه بنجاح';

  @override
  String get send => 'إرسال';

  @override
  String get selectTime => 'اختر التوقيت';

  @override
  String get vacationType => 'نوع الاجازة';

  @override
  String get chooseVacationType => 'اختر نوع الاجازة';

  @override
  String get amount => 'المبلغ';

  @override
  String get enterAmount => 'ادخل المبلغ';

  @override
  String get attendanceType => 'نوع البصمة';

  @override
  String get chooseAttendanceType => 'اختر نوع البصمة';

  @override
  String get vacation => 'اجازة';

  @override
  String get custody => 'عهدة';

  @override
  String get advance => 'سلفة';

  @override
  String get fingerprint => 'بصمة';

  @override
  String get firstShiftAttendance => 'حضور فترة أولى';

  @override
  String get firstShiftDeparture => 'انصراف فترة أولى';

  @override
  String get secondShiftAttendance => 'حضور فترة ثانية';

  @override
  String get secondShiftDeparture => 'انصراف فترة ثانية';

  @override
  String get annual => 'سنوية';

  @override
  String get emergency => 'اضطرارية';

  @override
  String get sick => 'مرضية';

  @override
  String get exceptional => 'استثنائية';

  @override
  String get withoutSalary => 'بدون راتب';

  @override
  String get maternityLeave => 'اجازة وضع';

  @override
  String get paternityLeave => 'اجازة مولود';

  @override
  String get bereavementLeave => 'اجازة وفاة';

  @override
  String get approvalRequests => 'الموافقة';

  @override
  String get acceptedRequests => 'المقبولة';

  @override
  String get declinedRequests => 'المرفوضة';

  @override
  String get detailsFound => 'لا يوجد تقربر';

  @override
  String get enterCurrentPassword => 'أدخل كلمة المرور الحالية الخاصة بك';

  @override
  String get enterNewPassword => 'أدخل كلمة المرور الجديدة';

  @override
  String get enterConfirmPassword => 'تأكيد كلمة المرور الجديدة';

  @override
  String get confirm => 'تأكيد';

  @override
  String get validationMsg1 => 'الطول الأدنى: مثلاً 8 أحرف أو أكثر.';

  @override
  String get validationMsg2 =>
      'على الأقل حرف واحد باللغة الإنجليزية كبير (A–Z).';

  @override
  String get validationMsg3 =>
      'على الأقل حرف واحد باللغة الإنجليزية صغير (a–z).';

  @override
  String get validationMsg4 => 'وجود رقم: على الأقل رقم واحد (0–9).';

  @override
  String get validationMsg5 => 'وجود رمز خاص: مثل !@#%^&*()_+.';

  @override
  String get validationMsg6 => 'تطابق كلمة المرور';

  @override
  String get profile => 'بياناتي الشخصية';

  @override
  String get phone => 'رقم الهاتف';

  @override
  String get nationality => 'الجنسية';

  @override
  String get nationalId => 'رقم الهوية';

  @override
  String get camera => 'الكاميرا';

  @override
  String get gallery => 'المعرض';

  @override
  String get monthJanuary => 'يناير';

  @override
  String get monthFebruary => 'فبراير';

  @override
  String get monthMarch => 'مارس';

  @override
  String get monthApril => 'إبريل';

  @override
  String get monthMay => 'مايو';

  @override
  String get monthJune => 'يونيو';

  @override
  String get monthJuly => 'يوليو';

  @override
  String get monthAugust => 'أغسطس';

  @override
  String get monthSeptember => 'سبتمبر';

  @override
  String get monthOctober => 'أكتوبر';

  @override
  String get monthNovember => 'نوفمبر';

  @override
  String get monthDecember => 'ديسمبر';

  @override
  String get netSalary => 'صافي مستحقات';

  @override
  String get insuranceDeduct => 'خصم تأمينات';

  @override
  String get taxDeduct => 'خصم ضرائب';

  @override
  String get totalSalary => 'إجمالي مستحقات';

  @override
  String get newProject => 'مشروع جديد';

  @override
  String get projectName => 'اسم المشروع';

  @override
  String get projectDescription => 'وصف المشروع';

  @override
  String get projectStatus => 'حالة المشروع';

  @override
  String get durationOfProjectCompletion => 'مدة إنجاز المشروع';

  @override
  String get initialBudget => 'الميزانية المبدئية';

  @override
  String get team => 'الفريق';

  @override
  String get startFirstPeriod => 'بدء دوام فترة أولي';

  @override
  String get startSecondPeriod => 'بدء دوام فترة ثانية';

  @override
  String get breakFirstPeriod => 'استراحة فترة اولي';

  @override
  String get breakSecondPeriod => 'استراحة فترة ثانية';

  @override
  String get endFirstPeriod => 'نهاية دوام فترة أولي';

  @override
  String get endSecondPeriod => 'نهاية دوام فترة ثانية';

  @override
  String get wazenSystemDesc =>
      'نظام ذكي يهدف إلى تسهيل وتنظيم عمليات شؤون الموظفين في الشركات، لإدارة الحضور والانصراف، الإجازات، الرواتب، الملفات الشخصية.';

  @override
  String get contactUsCreateTicket => 'تواصل معنا / رفع تذكرة';

  @override
  String get followSocialMedia => 'تابعنا علي صفحاتنا الاجتماعية';

  @override
  String get sendEmailToUs => 'راسلنا علي البريد الالكتروني الرسمي';

  @override
  String get forgetText =>
      'إذا نسيت كلمة مرورك ،يمكنك طلب كلمة مرور جديدة أدناه. ما عليك سوى إدخال بريدك الإلكتروني لتلقي كود التحقق لمرة واحدة .';

  @override
  String get faq => 'الأسئلة الشائعة';

  @override
  String get sr => 'ريال';

  @override
  String get settingProfile => 'الملف الشخصي';

  @override
  String get personalInfo => 'بياناتي الشخصية';

  @override
  String get personalTitle => '(الاسم، البريد، رقم الجوال، الوظيفة...)';

  @override
  String get security => 'الخصوصية والأمان';

  @override
  String get securityTitle => 'تغيير كلمة المرور، سياسة الخصوصية';

  @override
  String get favourite => 'التفضيلات';

  @override
  String get appLanguage => 'اللغة';

  @override
  String get languageTitle => 'لغة عرض التطبيق';

  @override
  String get darkMode => 'الوضع الداكن المظلم';

  @override
  String get darkTitle => 'تفعيل أو تعطيل الوضع المظلم';

  @override
  String get notification => 'الإشعارات';

  @override
  String get notificationTitle => 'تفعيل أو تعطيل تنبيهات التطبيق';

  @override
  String get support => 'المساعدة والدعم';

  @override
  String get commonTitle => 'لأكثر الأسئلة تكرارًا في التطبيق';

  @override
  String get contact => 'تواصل معنا / رفع تذكرة';

  @override
  String get contactTitle => 'بلّغ عن مشكلة مباشرة لفريق الدعم';

  @override
  String get logOut => 'تسجيل الخروج';

  @override
  String get noFaq => 'لا يوجد أسئلة شائعة';

  @override
  String get main => 'الرئيسية';

  @override
  String get reports => 'التقارير';

  @override
  String get request => 'الطلبات';

  @override
  String get more => 'المزيد';

  @override
  String get employees => 'الموظفين';

  @override
  String get projects => 'المشاريع';

  @override
  String get performance => 'الآداء';

  @override
  String get docType => 'نوع المستند :';

  @override
  String get createdBy => 'إنشاء بواسطة:';

  @override
  String get generalAlert => 'تنبيه عام';

  @override
  String get alertType => 'نوع التنبيه';

  @override
  String get selectAlertType => 'اختر نوع التنبيه';

  @override
  String get alertTitle => 'عنوان التنبيه';

  @override
  String get shortDescription => 'وصف قصير';

  @override
  String get executionDuration => 'مدة الإنجاز';

  @override
  String get selectDate => 'اختر التاريخ';

  @override
  String get sending => 'جاري الإرسال...';

  @override
  String get pleaseSelectAlertType => 'يرجى اختيار نوع التنبيه';

  @override
  String get pleaseAddAlertTitle => 'يرجى إضافة عنوان التنبيه';

  @override
  String get pleaseAddDescription => 'يرجى إضافة الوصف';

  @override
  String get pleaseSelectEmployees => 'يرجى اختيار الموظفين';

  @override
  String get alertSentSuccessfully => 'تم إرسال التنبيه بنجاح';

  @override
  String get noDataAvailable => 'لا توجد بيانات حتى الآن';

  @override
  String get selectEmployee => 'حدد موظف';

  @override
  String get selectItems => 'اختر العناصر';

  @override
  String get doneButton => 'تم';

  @override
  String get addProject => 'إضافة مشروع';

  @override
  String get alertDesc => 'وصف التنبيه';

  @override
  String get descDetails => 'أدخل وصف التنبيه';

  @override
  String get projectDesc => 'وصف المشروع';

  @override
  String get projectDetails => 'أدخل وصف المشروع';

  @override
  String get addTask => 'إضافة مهمة';

  @override
  String get chooseProject => 'اختر المشروع';

  @override
  String get taskDesc => 'وصف المهمة';

  @override
  String get chooseStage => 'اختر الحالة';

  @override
  String get users => 'المستخدمون';

  @override
  String get statue => 'الحالة';

  @override
  String get enterTaskDesc => 'ادخل وصف المهمة';

  @override
  String get selectProject => 'يجب اختيار اسم المشروع';

  @override
  String get enterTaskTitle => 'يجب ادخال عنوان المهمة';

  @override
  String get selectUsers => 'يجب اختيار المستخدمون';

  @override
  String get daily => 'يومي';

  @override
  String get monthly => 'شهري';

  @override
  String get quarterly => 'ربع سنوي';

  @override
  String get halfYearly => 'نصف سنوي';

  @override
  String get yearly => 'سنوي';

  @override
  String get employee => 'موظف';

  @override
  String get totalEmployees => 'إجمالي الموظفين';

  @override
  String get activeToday => 'النشطون اليوم';

  @override
  String get attendanceRate => 'نسبة الحضور';

  @override
  String get averagePerformance => 'متوسط الأداء';

  @override
  String get attendanceTitle => 'معدل الحضور';

  @override
  String get attendanceSubtitle => 'الحضور ممتاز والالتزام واضح';

  @override
  String get employeesListTitle => 'قائمة الموظفين';

  @override
  String get employeesListSubtitle =>
      'استمر بتقدير المتميزين، الأثر دائمًا كبير';

  @override
  String get attenders => 'حضور';

  @override
  String get vacations => 'إجازات';

  @override
  String get employeeDetail => 'تفاصيل الموظف';

  @override
  String get generalInfo => 'بيانات عامة';

  @override
  String get employmentInfo => 'بيانات التوظيف';

  @override
  String get jobPerformance => 'الأداء الوظيفي';

  @override
  String get company => 'الشركة';

  @override
  String get employmentType => 'عدد ساعات العمل';

  @override
  String get salary => 'الراتب';

  @override
  String get employmentNo => 'رقم التوظيف';

  @override
  String get workPeriod => 'الدوام';

  @override
  String get generalPerformanceSummary => 'ملخص الأداء العام';

  @override
  String get documentsAccepted => 'مستندات مقبولة';

  @override
  String get documentsPending => 'مستندات معلقة';

  @override
  String get documentsRejected => 'مستندات مرفوضة';

  @override
  String get tasksCompleted => 'مكتملة';

  @override
  String get tasksInProgress => 'قيد التنفيذ';

  @override
  String get tasksDelayed => 'متأخرة';

  @override
  String get accepted => 'مقبولة';

  @override
  String get rejected => 'مرفوضة';

  @override
  String get searchNoOrLetter => 'اكتب رقم او حرف';

  @override
  String get project => 'مشروع';

  @override
  String get currentProjects => 'المشاريع الحالية';

  @override
  String get employeesCount => 'الموظفين';

  @override
  String get sales => 'المبيعات';

  @override
  String get latestUpdates => 'آخر التحديثات';

  @override
  String get followKeyEvents => 'تابع أهم النقاط و الأحداث';

  @override
  String get closedProjects => 'المشاريع المغلقة';

  @override
  String get activeProjects => 'المشاريع النشطة';

  @override
  String get trackCurrentProjects => 'تقدر تتابع حالة المشاريع الحالية';

  @override
  String get generalActivity => 'النشاط العام';

  @override
  String get teamOverallProgress => 'شوف التقدم العام لفريقك بكل وضوح';

  @override
  String get totalTasks => 'عدد المهام';

  @override
  String get completedTasks => 'عدد المهام المكتملة';

  @override
  String get discoverCompanyProjectsDetails => 'تعرّف على تفاصيل مشاريع شركتك';

  @override
  String get createReport => 'إنشاء تقرير';

  @override
  String get reportType => 'نوع التقرير';

  @override
  String get pleaseSelectReportType => 'من فضلك اختر نوع التقرير';

  @override
  String get period => 'الفترة';

  @override
  String get todayLabel => 'اليوم';

  @override
  String get thisWeek => 'هذا الأسبوع';

  @override
  String get thisMonth => 'هذا الشهر';

  @override
  String get credits => 'الأعتمادات';

  @override
  String get noDocuments => 'لا توجد مستندات';

  @override
  String get latestDocumentsTitle => 'آخر المستندات';

  @override
  String get latestDocumentsSubtitle => 'تعرّف على آخر المراجعات';

  @override
  String get sortBy => 'ترتيب حسب';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get apply => 'تطبيق';

  @override
  String get sortByDate => 'من الأحدث إلى الأقدم';

  @override
  String get totalSales => 'إجمالي المبيعات';

  @override
  String get totalPurchases => 'إجمالي المشتريات';

  @override
  String get purchases => 'المشتريات';

  @override
  String get completedProject => 'المشاريع المكتملة';

  @override
  String get overdueProjects => 'المشاريع المتأخرة';

  @override
  String get employeeAccount => 'حساب الموظف';

  @override
  String get ownerAccount => 'حساب المدير';

  @override
  String get totalRevenue => 'الإيرادات';

  @override
  String get totalExpense => 'المصروفات';

  @override
  String get netProfit => 'صافي الأرباح';

  @override
  String get lastLogin => 'آخر تسجيل دخول';

  @override
  String get companyPhone => 'هاتف الشركة';

  @override
  String get accept => 'قبول';

  @override
  String get reject => 'رفض';

  @override
  String get chooseAction => 'اختر الإجراء';

  @override
  String get selectUser => 'اختر المستخدمون';

  @override
  String get alertDuration => 'فتره التنبيه';

  @override
  String get chooseTimeDate => 'اختر التاريخ والوقت';

  @override
  String get resetB => 'إعادة ضبط';

  @override
  String get selectItemB => 'اختر عنصر';

  @override
  String get noItemsFound => 'لم يتم العثور على بيانات';

  @override
  String get errorLoadingFilters1 => 'حدث خطأ أثناء تحميل الفلاتر';

  @override
  String get pleaseSelectDateRange => 'من فضلك اختر نطاق التاريخ';

  @override
  String get noData => 'لا توجد بيانات';

  @override
  String get noSalesFound => 'لا توجد مبيعات';

  @override
  String get noAccountStatementFound => 'لا يوجد كشف حساب';

  @override
  String get noAccountBalancesFound => 'لا توجد أرصدة حساب';

  @override
  String get noLabel => 'لا يوجد تصنيف';

  @override
  String get noBranchesAvailable => 'لا توجد فروع';

  @override
  String get noAccountTypesAvailable => 'لا توجد أنواع حساب';

  @override
  String get noAccountsAvailable => 'لا توجد حسابات';

  @override
  String get noNatureOfAccountAvailable => 'لا توجد طبيعة للحساب';

  @override
  String get pleaseSelectLevel => 'الرجاء اختيار المستوى';

  @override
  String get pleaseSelectFromAccount => 'الرجاء اختيار الحساب من';

  @override
  String get pleaseSelectToAccount => 'الرجاء اختيار الحساب إلى';

  @override
  String get generalLedger => 'دفتر الأستاذ العام';

  @override
  String get allowAnalyticAccounts => 'السماح بالحسابات التحليلية';

  @override
  String get hideBeginningBalance => 'إخفاء الرصيد الافتتاحي';

  @override
  String get branches => 'الفروع';

  @override
  String get accounts => 'الحسابات';

  @override
  String get costCenters => 'مراكز التكلفة';

  @override
  String get analyticAccounts => 'الحسابات التحليلية';

  @override
  String get noCostCentersAvailable => 'لا توجد مراكز تكلفة متاحة';

  @override
  String get pleaseSelectAccount => 'من فضلك اختر الحساب';

  @override
  String get generalReports => 'تقارير عامة';

  @override
  String get generalReportsSubtitle => 'قائمة من كروت التقارير المتخصصة';

  @override
  String get noFilteredReportsFound => 'لا توجد تقارير مفلترة';

  @override
  String get ok => 'موافق';

  @override
  String get noItemsAvailable => 'لا توجد عناصر متاحة';

  @override
  String get levels => 'المستويات';

  @override
  String get fromAccount => 'من حساب';

  @override
  String get toAccount => 'إلى حساب';

  @override
  String get accountTypes => 'أنواع الحسابات';

  @override
  String get accountNature => 'طبيعة الحساب';

  @override
  String get pendingR => 'المعلقة';

  @override
  String get selectAll => 'تحديد الكل';

  @override
  String get invoiceDate => 'تاريخ الفاتورة';

  @override
  String get customerName => 'اسم العميل';

  @override
  String get salesmanName => 'اسم المندوب';

  @override
  String get totalSale => 'قيمة البيع';

  @override
  String get totalDiscount => 'قيمة الخصم';

  @override
  String get netAmount => 'الصافي';

  @override
  String get accountStatement => 'كشف حساب';

  @override
  String get statementDate => 'تاريخ الكشف';

  @override
  String get entryNumber => 'رقم القيد';

  @override
  String get entryType => 'نوع القيد';

  @override
  String get debit => 'مدين';

  @override
  String get credit => 'دائن';

  @override
  String get balance => 'الرصيد';

  @override
  String get accountBalance => 'رصيد الحساب';

  @override
  String get accountName => 'اسم الحساب';

  @override
  String get accountNumber => 'رقم الحساب';

  @override
  String get debitBeginningBalance => 'رصيد أول المدة مدين';

  @override
  String get debitMovement => 'الحركة مدين';

  @override
  String get debitEndingBalance => 'رصيد آخر المدة مدين';

  @override
  String get creditBeginningBalance => 'رصيد أول المدة دائن';

  @override
  String get creditMovement => 'الحركة دائن';

  @override
  String get creditEndingBalance => 'رصيد آخر المدة دائن';

  @override
  String get companies => 'الشركات';

  @override
  String get changeCompany => 'تغيير الشركة الحالية';

  @override
  String get noCompanies => 'لا توجد شركات';

  @override
  String get customer => 'العميل';

  @override
  String get salesman => 'المندوب';

  @override
  String get natureOfPayment => 'طبيعة السداد';

  @override
  String get sortNewestFirst => 'من الجديد إلي القديم (الجديد أولاً)';

  @override
  String get sortOldestFirst => 'من القديم إلي الجديد (القديم أولاً)';

  @override
  String get cannotSelectCurrentCompany => 'لا يمكنك اختيار شركتك الحالية';

  @override
  String get totalSalesCash => 'إجمالي المبيعات النقدية';

  @override
  String get totalSalesCredit => 'إجمالي المبيعات الآجلة';
}
