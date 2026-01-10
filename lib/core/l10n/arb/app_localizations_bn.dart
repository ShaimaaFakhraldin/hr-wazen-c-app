// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get welcomMsg => 'ওয়াজেনে স্বাগতম';

  @override
  String get email => 'ইমেল';

  @override
  String get loginTitle => 'লগইন করুন';

  @override
  String get loginSuccess => 'সফলভাবে লগইন হয়েছে';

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
  String get password => 'পাসওয়ার্ড';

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
  String get emailValidation => 'ইমেল ফিল্ড আবশ্যক';

  @override
  String get passwordValidation => 'ফিল্ডটি আবশ্যক';

  @override
  String get rememberMe => 'আমাকে মনে রাখুন';

  @override
  String get buttonProcessingText => 'লোড হচ্ছে...';

  @override
  String get forgetPassword => 'পাসওয়ার্ড ভুলে গেছেন';

  @override
  String get enterYourPassword => 'আপনার পাসওয়ার্ড লিখুন';

  @override
  String get enterYourEmail => 'আপনার ইমেল লিখুন';

  @override
  String get unexpectedError => 'অপ্রত্যাশিত ত্রুটি';

  @override
  String get attendance => 'উপস্থিতি';

  @override
  String get permissions => 'অনুমতি';

  @override
  String get files => 'ফাইলসমূহ';

  @override
  String get overTime => 'অতিরিক্ত সময়';

  @override
  String get finance => 'অর্থ';

  @override
  String get holidays => 'ছুটির দিন';

  @override
  String get details => 'বিস্তারিত';

  @override
  String get chooseItem => 'একটি আইটেম নির্বাচন করুন';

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
  String get search => 'অনুসন্ধান';

  @override
  String get delay => 'বিলম্ব';

  @override
  String get absenceTitle => 'অনুপস্থিতি';

  @override
  String get overTimeRate => 'অতিরিক্ত সময়ের হার';

  @override
  String get netOverTime => 'নিট অতিরিক্ত সময়';

  @override
  String get totalOverTime => 'মোট অতিরিক্ত সময়';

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
  String get appTitle => 'কাজসমূহ';

  @override
  String get task => 'কাজ';

  @override
  String get somethingWentWrong => 'কিছু ভুল হয়েছে';

  @override
  String get taskDetails => 'কাজের বিস্তারিত';

  @override
  String get delete => 'মুছে ফেলুন';

  @override
  String get days => 'দিন';

  @override
  String get hours => 'ঘন্টা';

  @override
  String get late => 'দেরি';

  @override
  String get early => 'আগে';

  @override
  String get absent => 'অনুপস্থিত';

  @override
  String get noNameFound => 'কোন নাম পাওয়া যায়নি';

  @override
  String get addComment => 'মন্তব্য যোগ করুন';

  @override
  String get noDateFound => 'No date found';

  @override
  String get comments => 'মন্তব্যসমূহ';

  @override
  String get updates => 'আপডেটসমূহ';

  @override
  String get attachments => 'সংযুক্তি';

  @override
  String get taskDuration => 'কাজের সময়কাল';

  @override
  String get startsAt => 'শুরু হয়';

  @override
  String get endsAt => 'শেষ হয়';

  @override
  String get none => 'কোনোটিই নেই';

  @override
  String get taskTitle => 'কাজের শিরোনাম';

  @override
  String get taskStatus => 'কাজের অবস্থা';

  @override
  String get noUpdates => 'কোন আপডেট নেই';

  @override
  String get noAttachments => 'কোন সংযুক্তি নেই';

  @override
  String get noCommentsYet => 'কোন মন্তব্য নেই';

  @override
  String get editCommentTitle => 'মন্তব্য সম্পাদনা করুন';

  @override
  String get addReplyTitle => 'উত্তর যোগ করুন';

  @override
  String get writeYourReplyHere => 'আপনার উত্তর এখানে লিখুন...';

  @override
  String get deleteCommentConfirmation =>
      'আপনি কি নিশ্চিত যে এই মন্তব্য মুছে দিতে চান?';

  @override
  String get deleteCommentTitle => 'মন্তব্য মুছে দিন';

  @override
  String get replyToCommentTitle => 'মন্তব্যের উত্তর দিন';

  @override
  String get taskDescriptionTitle => 'কাজের বিবরণ';

  @override
  String get updateDescriptionTitle => 'বিবরণ আপডেট করুন';

  @override
  String get chooseAStatus => 'Choose a status';

  @override
  String get noDescription => 'There is no description';

  @override
  String get tasks => 'কাজসমূহ';

  @override
  String get noTasksForDate => 'এই তারিখের জন্য কোন কাজ নেই';

  @override
  String get addTaskHint => '+ বোতামে চাপুন নতুন কাজ যোগ করতে';

  @override
  String get addNewTask => 'নতুন কাজ যোগ করুন';

  @override
  String get addTaskDescription => 'এখানে কাজ যোগ করার ফাংশন বাস্তবায়িত হবে।';

  @override
  String get cancel => 'বাতিল';

  @override
  String get add => 'যোগ করুন';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get description => 'বিবরণ:';

  @override
  String get time => 'সময়:';

  @override
  String get status => 'অবস্থা:';

  @override
  String get pending => 'মুলতুবি';

  @override
  String get inProgress => 'চলমান';

  @override
  String get done => 'সম্পন্ন';

  @override
  String get filterTasks => 'কাজ ফিল্টার করুন';

  @override
  String get sortTasks => 'কাজ সাজান';

  @override
  String get settings => 'সেটিংস';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get searchFunctionality => 'অনুসন্ধানের ফাংশন শীঘ্রই';

  @override
  String get filterFunctionality => 'ফিল্টারের ফাংশন শীঘ্রই';

  @override
  String get sortFunctionality => 'সাজানোর ফাংশন শীঘ্রই';

  @override
  String get settingsFunctionality => 'সেটিংসের ফাংশন শীঘ্রই';

  @override
  String get next => 'পরবর্তী';

  @override
  String get start => 'লগইন করুন';

  @override
  String get pleaseEnterValidEmail => 'Please enter valid email';

  @override
  String get titleOne =>
      'আপনার দৈনিক সব কাজ সুন্দরভাবে বিন্যস্ত এবং পুরোপুরি নিয়ন্ত্রণে';

  @override
  String get titleTwo => 'সহকর্মী এবং দলের সাথে দ্রুত এবং কার্যকর যোগাযোগ';

  @override
  String get titleThree => 'আপনার কাজ সহজেই সম্পন্ন করুন আপনার মোবাইল থেকে';

  @override
  String get descOne =>
      'আপনার প্রতিদিনের সব কাজ অনুসরণ করুন, অগ্রাধিকার নির্ধারণ করুন, এবং সহজ ধাপে কাজ সম্পন্ন করে সাফল্যের অনুভূতি উপভোগ করুন।';

  @override
  String get descTwo =>
      'দলের সাথে যোগাযোগ করুন, সর্বশেষ আপডেট দেখুন, এবং মানব সম্পদ সম্পর্কিত যেকোনো প্রশ্ন সরাসরি জিজ্ঞাসা করুন, সবই অ্যাপের ভিতরে।';

  @override
  String get descThree =>
      'ওয়াজেন অ্যাপের মাধ্যমে আপনি যেকোনো সময় এবং স্থান থেকে সমস্ত অনুরোধ এবং প্রশাসনিক লেনদেন পর্যালোচনা এবং অনুমোদন করতে পারবেন, সম্পূর্ণ নিরাপদ এবং আনুষ্ঠানিকভাবে।';

  @override
  String get startDay => 'কাজ শুরু';

  @override
  String get endDay => 'কাজ শেষ';

  @override
  String get startBreak => 'বিরতি শুরু';

  @override
  String get endBreak => 'বিরতি শেষ';

  @override
  String get startWork => 'কাজ শুরু';

  @override
  String get noUpcomingEvents => 'কোন আসন্ন ইভেন্ট নেই';

  @override
  String get todayTasks => 'আজকের কাজসমূহ';

  @override
  String get viewAll => 'সব দেখুন';

  @override
  String get latestRequests => 'সর্বশেষ অনুরোধ';

  @override
  String get priority => 'প্রাধান্য';

  @override
  String get choosePriority => 'প্রাধান্য নির্বাচন করুন';

  @override
  String get updatedSuccess => 'সফলভাবে আপডেট হয়েছে';

  @override
  String get noTasksRecently => 'সাম্প্রতিকভাবে কোন কাজ যোগ করা হয়নি';

  @override
  String get permission => 'অনুমতির অনুরোধ';

  @override
  String get upcomingEvents => 'আসন্ন ইভেন্টসমূহ';

  @override
  String get upComingEvents => 'আসন্ন ঘটনা';

  @override
  String get startAt => 'শুরু হয় :';

  @override
  String get allRequests => 'সব';

  @override
  String get pendingRequests => 'মুলতুবি অনুরোধসমূহ';

  @override
  String get createRequest => 'অনুরোধ তৈরি করুন';

  @override
  String get noPendingRequests => 'কোন মুলতুবি অনুরোধ নেই';

  @override
  String get noAcceptedRequests => 'কোন গৃহীত অনুরোধ নেই';

  @override
  String get noRejectedRequests => 'কোন প্রত্যাখ্যাত অনুরোধ নেই';

  @override
  String get earlyExit => 'আগেই প্রস্থান';

  @override
  String get lateAttendance => 'দেরিতে উপস্থিতি';

  @override
  String get workErrand => 'কাজের টাস্ক';

  @override
  String get exitAndReturn => 'কাজের সময় বের হয়ে ফিরে আসা';

  @override
  String get absence => 'অনুপস্থিতি';

  @override
  String get requestType => 'অনুরোধের ধরন';

  @override
  String get date => 'তারিখ';

  @override
  String get fromTime => 'সময় থেকে';

  @override
  String get toTime => 'সময় পর্যন্ত';

  @override
  String get fromDate => 'তারিখ থেকে';

  @override
  String get toDate => 'তারিখ পর্যন্ত';

  @override
  String get desc => 'বিবরণ';

  @override
  String get descHint => 'অনুরোধের বিবরণ লিখুন';

  @override
  String get chooseRequestType => 'অনুরোধের ধরন নির্বাচন করুন';

  @override
  String get biometricAuthentication => 'Biometric authentication';

  @override
  String get successfullyEnableBiometric => 'successfully enable biometric';

  @override
  String get successfullyDisableBiometric => 'successfully disable biometric';

  @override
  String get send => 'পাঠান';

  @override
  String get selectTime => 'সময় নির্বাচন করুন';

  @override
  String get vacationType => 'ছুটির ধরন';

  @override
  String get chooseVacationType => 'ছুটির ধরন নির্বাচন করুন';

  @override
  String get amount => 'পরিমাণ';

  @override
  String get enterAmount => 'পরিমাণ লিখুন';

  @override
  String get attendanceType => 'উপস্থিতির ধরন';

  @override
  String get chooseAttendanceType => 'উপস্থিতির ধরন নির্বাচন করুন';

  @override
  String get vacation => 'ছুটি';

  @override
  String get custody => 'জিম্মা';

  @override
  String get advance => 'অগ্রিম';

  @override
  String get fingerprint => 'আঙুলের ছাপ';

  @override
  String get firstShiftAttendance => 'প্রথম শিফট উপস্থিতি';

  @override
  String get firstShiftDeparture => 'প্রথম শিফট প্রস্থান';

  @override
  String get secondShiftAttendance => 'দ্বিতীয় শিফট উপস্থিতি';

  @override
  String get secondShiftDeparture => 'দ্বিতীয় শিফট প্রস্থান';

  @override
  String get annual => 'বার্ষিক';

  @override
  String get emergency => 'জরুরি';

  @override
  String get sick => 'অসুস্থ';

  @override
  String get exceptional => 'বিস্ময়কর';

  @override
  String get withoutSalary => 'বেতনবিহীন';

  @override
  String get maternityLeave => 'মাতৃত্ব ছুটি';

  @override
  String get paternityLeave => 'পিতৃত্ব ছুটি';

  @override
  String get bereavementLeave => 'শোক ছুটি';

  @override
  String get approvalRequests => 'অনুমোদন অনুরোধ';

  @override
  String get acceptedRequests => 'গৃহীত অনুরোধ';

  @override
  String get declinedRequests => 'প্রত্যাখ্যাত অনুরোধ';

  @override
  String get detailsFound => 'কোনো রিপোর্ট পাওয়া যায়নি';

  @override
  String get enterCurrentPassword => 'বর্তমান পাসওয়ার্ড লিখুন';

  @override
  String get enterNewPassword => 'নতুন পাসওয়ার্ড লিখুন';

  @override
  String get enterConfirmPassword => 'নতুন পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get confirm => 'নিশ্চিত করুন';

  @override
  String get validationMsg1 => 'ন্যূনতম দৈর্ঘ্য: উদাহরণস্বরূপ 8 অক্ষর বা বেশি।';

  @override
  String get validationMsg2 => 'কমপক্ষে একটি বড় ইংরেজি অক্ষর (A–Z) থাকা উচিত।';

  @override
  String get validationMsg3 => 'কমপক্ষে একটি ছোট ইংরেজি অক্ষর (a–z) থাকা উচিত।';

  @override
  String get validationMsg4 => 'কমপক্ষে একটি সংখ্যা থাকা উচিত (0–9)।';

  @override
  String get validationMsg5 => 'একটি বিশেষ চিহ্ন থাকা উচিত, যেমন !@#%^&*()_+।';

  @override
  String get validationMsg6 => 'পাসওয়ার্ড মেলানো উচিত';

  @override
  String get profile => 'আমার প্রোফাইল';

  @override
  String get phone => 'ফোন নম্বর';

  @override
  String get nationality => 'জাতীয়তা';

  @override
  String get nationalId => 'জাতীয় পরিচয়পত্র';

  @override
  String get camera => 'ক্যামেরা';

  @override
  String get gallery => 'গ্যালারি';

  @override
  String get monthJanuary => 'জানুয়ারি';

  @override
  String get monthFebruary => 'ফেব্রুয়ারি';

  @override
  String get monthMarch => 'মার্চ';

  @override
  String get monthApril => 'এপ্রিল';

  @override
  String get monthMay => 'মে';

  @override
  String get monthJune => 'জুন';

  @override
  String get monthJuly => 'জুলাই';

  @override
  String get monthAugust => 'আগস্ট';

  @override
  String get monthSeptember => 'সেপ্টেম্বর';

  @override
  String get monthOctober => 'অক্টোবর';

  @override
  String get monthNovember => 'নভেম্বর';

  @override
  String get monthDecember => 'ডিসেম্বর';

  @override
  String get netSalary => 'নেট বেতন';

  @override
  String get insuranceDeduct => 'বিমা কর্তন';

  @override
  String get taxDeduct => 'কর কর্তন';

  @override
  String get totalSalary => 'মোট বেতন';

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
  String get startFirstPeriod => 'প্রথম সময়ের কাজ শুরু';

  @override
  String get startSecondPeriod => 'দ্বিতীয় সময়ের কাজ শুরু';

  @override
  String get breakFirstPeriod => 'প্রথম সময়ের বিরতি';

  @override
  String get breakSecondPeriod => 'দ্বিতীয় সময়ের বিরতি';

  @override
  String get endFirstPeriod => 'প্রথম সময়ের কাজ শেষ';

  @override
  String get endSecondPeriod => 'দ্বিতীয় সময়ের কাজ শেষ';

  @override
  String get wazenSystemDesc =>
      'একটি স্মার্ট সিস্টেম যা কোম্পানিতে মানব সম্পদ পরিচালনা সহজ এবং সুশৃঙ্খল করতে সাহায্য করে, যেমন উপস্থিতি, ছুটি, বেতন, এবং প্রোফাইল পরিচালনা।';

  @override
  String get contactUsCreateTicket => 'যোগাযোগ করুন / টিকিট তৈরি করুন';

  @override
  String get followSocialMedia => 'আমাদের সামাজিক মাধ্যমে অনুসরণ করুন';

  @override
  String get sendEmailToUs => 'আমাদের অফিসিয়াল ইমেলে মেইল পাঠান';

  @override
  String get forgetText =>
      'আপনি যদি আপনার পাসওয়ার্ড ভুলে যান, তাহলে নতুন পাসওয়ার্ডের জন্য নিচে অনুরোধ করতে পারেন। শুধুমাত্র আপনার ইমেল লিখুন এবং একবারের যাচাইকরণ কোড পান।';

  @override
  String get faq => 'সাধারণ প্রশ্নাবলী';

  @override
  String get sr => 'রিয়াল';

  @override
  String get settingProfile => 'প্রোফাইল সেটিংস';

  @override
  String get personalInfo => 'আমার তথ্য';

  @override
  String get personalTitle => '(নাম, ইমেল, ফোন নম্বর, পদ...)';

  @override
  String get security => 'গোপনীয়তা এবং নিরাপত্তা';

  @override
  String get securityTitle => 'পাসওয়ার্ড পরিবর্তন, গোপনীয়তা নীতি';

  @override
  String get favourite => 'প্রিয় তালিকা';

  @override
  String get appLanguage => 'ভাষা';

  @override
  String get languageTitle => 'অ্যাপের প্রদর্শন ভাষা';

  @override
  String get darkMode => 'ডার্ক মোড';

  @override
  String get darkTitle => 'ডার্ক মোড চালু বা বন্ধ করুন';

  @override
  String get notification => 'বিজ্ঞপ্তি';

  @override
  String get notificationTitle => 'অ্যাপ বিজ্ঞপ্তি চালু বা বন্ধ করুন';

  @override
  String get support => 'সহায়তা ও সাপোর্ট';

  @override
  String get commonTitle => 'অ্যাপের সবচেয়ে সাধারণ প্রশ্নাবলী';

  @override
  String get contact => 'যোগাযোগ করুন / টিকিট তৈরি করুন';

  @override
  String get contactTitle => 'ডিরেক্ট সাপোর্ট টিমকে সমস্যা জানান';

  @override
  String get logOut => 'লগআউট';

  @override
  String get noFaq => 'কোনো সাধারণ প্রশ্ন নেই';

  @override
  String get main => 'হোম';

  @override
  String get reports => 'রিপোর্ট';

  @override
  String get request => 'অনুরোধ';

  @override
  String get more => 'আরও';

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
