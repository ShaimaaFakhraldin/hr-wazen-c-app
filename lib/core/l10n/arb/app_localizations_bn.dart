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
  String get openSetting => 'সেটিং খোলুন';

  @override
  String get biometricsNotEnableFromSetting =>
      'সেটিং থেকে বায়োমেট্রিক সক্ষম নয়';

  @override
  String get loginWithBiometric => 'বায়োমেট্রিক দিয়ে উপস্থিতি';

  @override
  String get biometricsNotEnableFromDevice =>
      'এই ডিভাইসে বায়োমেট্রিক সক্ষম নয়';

  @override
  String get password => 'পাসওয়ার্ড';

  @override
  String get noneBody => 'কোনো বডি নেই';

  @override
  String get invalid => 'অবৈধ';

  @override
  String get noneTime => 'কোনো সময় নেই';

  @override
  String get noneTitle => 'কোনো শিরোনাম নেই';

  @override
  String get noneDate => 'কোনো তারিখ নেই';

  @override
  String get someErrorOccurred => 'কিছু ত্রুটি ঘটেছে';

  @override
  String get downloadFile => 'ফাইল ডাউনলোড করুন';

  @override
  String downloadFileConfirm(Object fileName) {
    return 'আপনি কি ফাইল \"$fileName\" ডাউনলোড করতে চান?\n\nঅ্যাপটি ফাইল সংরক্ষণ করতে স্টোরেজ অনুমতির প্রয়োজন হবে।';
  }

  @override
  String fileSizeLabel(Object fileSize) {
    return 'ফাইলের আকার: $fileSize';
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
  String get revenuesTitle => 'রাজস্ব';

  @override
  String get expensesTitle => 'খরচ';

  @override
  String get netProfitTitle => 'নিট লাভ';

  @override
  String get generalReportsTitle => 'সাধারণ রিপোর্ট';

  @override
  String get reportsSubtitle => 'বিশেষায়িত রিপোর্ট কার্ডের তালিকা';

  @override
  String get salesReportsTitle => 'বিক্রয় রিপোর্ট';

  @override
  String get accountStatementReportsTitle => 'অ্যাকাউন্ট বিবরণী রিপোর্ট';

  @override
  String get accountBalancesTitle => 'অ্যাকাউন্ট ব্যালান্স';

  @override
  String get selectDateTitle => 'তারিখ নির্বাচন করুন';

  @override
  String get okButton => 'ঠিক আছে';

  @override
  String get cancelButton => 'বাতিল';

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
  String get chooseAStatus => 'একটি অবস্থা নির্বাচন করুন';

  @override
  String get noDescription => 'কোনো বিবরণ নেই';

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
  String get pleaseEnterValidEmail => 'একটি বৈধ ইমেইল লিখুন';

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
  String get biometricAuthentication => 'বায়োমেট্রিক প্রমাণীকরণ';

  @override
  String get successfullyEnableBiometric => 'বায়োমেট্রিক সফলভাবে সক্ষম হয়েছে';

  @override
  String get successfullyDisableBiometric =>
      'বায়োমেট্রিক সফলভাবে নিষ্ক্রিয় হয়েছে';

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
  String get newProject => 'নতুন প্রকল্প';

  @override
  String get projectName => 'প্রকল্পের নাম';

  @override
  String get projectDescription => 'প্রকল্পের বিবরণ';

  @override
  String get projectStatus => 'প্রকল্পের অবস্থা';

  @override
  String get durationOfProjectCompletion => 'প্রকল্প সম্পূর্ণ করার সময়কাল';

  @override
  String get initialBudget => 'প্রাথমিক বাজেট';

  @override
  String get team => 'দল';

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
  String get employees => 'কর্মচারী';

  @override
  String get projects => 'প্রকল্প';

  @override
  String get performance => 'কার্যক্ষমতা';

  @override
  String get docType => 'ডকুমেন্টের ধরন:';

  @override
  String get createdBy => 'দ্বারা তৈরি:';

  @override
  String get generalAlert => 'সাধারণ সতর্কতা';

  @override
  String get alertType => 'সতর্কতার ধরন';

  @override
  String get selectAlertType => 'সতর্কতার ধরন নির্বাচন করুন';

  @override
  String get alertTitle => 'সতর্কতার শিরোনাম';

  @override
  String get shortDescription => 'সংক্ষিপ্ত বিবরণ';

  @override
  String get executionDuration => 'সম্পন্নের সময়কাল';

  @override
  String get selectDate => 'Select date';

  @override
  String get sending => 'প্রেরণ হচ্ছে...';

  @override
  String get pleaseSelectAlertType => 'সতর্কতার ধরন নির্বাচন করুন';

  @override
  String get pleaseAddAlertTitle => 'সতর্কতার শিরোনাম লিখুন';

  @override
  String get pleaseAddDescription => 'বিবরণ লিখুন';

  @override
  String get pleaseSelectEmployees => 'কর্মচারী নির্বাচন করুন';

  @override
  String get alertSentSuccessfully => 'সতর্কতা সফলভাবে প্রেরণ হয়েছে';

  @override
  String get noDataAvailable => 'এখনও কোনো তথ্য নেই';

  @override
  String get selectEmployee => 'কর্মচারী নির্বাচন করুন';

  @override
  String get selectItems => 'আইটেম নির্বাচন করুন';

  @override
  String get doneButton => 'Done';

  @override
  String get addProject => 'নতুন প্রকল্প যোগ করুন';

  @override
  String get alertDesc => 'সতর্কতার বিবরণ';

  @override
  String get descDetails => 'সতর্কতার বিবরণ লিখুন';

  @override
  String get projectDesc => 'প্রকল্পের বিবরণ';

  @override
  String get projectDetails => 'প্রকল্পের বিবরণ লিখুন';

  @override
  String get addTask => 'নতুন কাজ যোগ করুন';

  @override
  String get chooseProject => 'প্রকল্প নির্বাচন করুন';

  @override
  String get taskDesc => 'কাজের বিবরণ';

  @override
  String get chooseStage => 'অবস্থা নির্বাচন করুন';

  @override
  String get users => 'ব্যবহারকারী';

  @override
  String get statue => 'অবস্থা';

  @override
  String get enterTaskDesc => 'কাজের বিবরণ লিখুন';

  @override
  String get selectProject => 'প্রকল্পের নাম নির্বাচন করুন';

  @override
  String get enterTaskTitle => 'কাজের শিরোনাম লিখুন';

  @override
  String get selectUsers => 'ব্যবহারকারী নির্বাচন করুন';

  @override
  String get daily => 'প্রতিদিন';

  @override
  String get monthly => 'মাসিক';

  @override
  String get quarterly => 'ত্রৈমাসিক';

  @override
  String get halfYearly => 'ছয় মাসিক';

  @override
  String get yearly => 'বার্ষিক';

  @override
  String get employee => 'কর্মচারী';

  @override
  String get totalEmployees => 'মোট কর্মচারী';

  @override
  String get activeToday => 'আজ সক্রিয়';

  @override
  String get attendanceRate => 'হাজিরার হার';

  @override
  String get averagePerformance => 'গড় কার্যক্ষমতা';

  @override
  String get attendanceTitle => 'হাজিরার হার';

  @override
  String get attendanceSubtitle => 'হাজিরা চমৎকার এবং প্রতিশ্রুতি স্পষ্ট';

  @override
  String get employeesListTitle => 'কর্মচারীদের তালিকা';

  @override
  String get employeesListSubtitle =>
      'সেরা কর্মীদের স্বীকৃতি দিতে থাকুন, প্রভাব সবসময় বড়';

  @override
  String get attenders => 'হাজিরা';

  @override
  String get vacations => 'ছুটি';

  @override
  String get employeeDetail => 'কর্মচারীর বিবরণ';

  @override
  String get generalInfo => 'সাধারণ তথ্য';

  @override
  String get employmentInfo => 'নিয়োগের তথ্য';

  @override
  String get jobPerformance => 'কর্মক্ষমতা';

  @override
  String get company => 'কোম্পানি';

  @override
  String get employmentType => 'কাজের ধরন';

  @override
  String get salary => 'বেতন';

  @override
  String get employmentNo => 'নিয়োগ নম্বর';

  @override
  String get workPeriod => 'কর্মকাল';

  @override
  String get generalPerformanceSummary => 'সাধারণ কার্যক্ষমতার সংক্ষিপ্তসার';

  @override
  String get documentsAccepted => 'গ্রহণযোগ্য নথি';

  @override
  String get documentsPending => 'মুলতুবি নথি';

  @override
  String get documentsRejected => 'প্রত্যাখ্যাত নথি';

  @override
  String get tasksCompleted => 'সম্পন্ন';

  @override
  String get tasksInProgress => 'চলমান';

  @override
  String get tasksDelayed => 'বিলম্বিত';

  @override
  String get accepted => 'গ্রহণযোগ্য';

  @override
  String get rejected => 'প্রত্যাখ্যাত';

  @override
  String get searchNoOrLetter => 'নম্বর বা অক্ষর লিখুন';

  @override
  String get project => 'প্রকল্প';

  @override
  String get currentProjects => 'চলমান প্রকল্প';

  @override
  String get employeesCount => 'কর্মচারীর সংখ্যা';

  @override
  String get sales => 'বিক্রয়';

  @override
  String get latestUpdates => 'সর্বশেষ আপডেট';

  @override
  String get followKeyEvents => 'মুখ্য পয়েন্ট এবং ঘটনার অনুসরণ করুন';

  @override
  String get closedProjects => 'বন্ধ প্রকল্প';

  @override
  String get activeProjects => 'সক্রিয় প্রকল্প';

  @override
  String get trackCurrentProjects =>
      'আপনি চলমান প্রকল্পের অবস্থান অনুসরণ করতে পারেন';

  @override
  String get generalActivity => 'সাধারণ কার্যক্রম';

  @override
  String get teamOverallProgress =>
      'আপনার দলের সামগ্রিক অগ্রগতি স্পষ্টভাবে দেখুন';

  @override
  String get totalTasks => 'মোট কাজ';

  @override
  String get completedTasks => 'সম্পন্ন কাজের সংখ্যা';

  @override
  String get discoverCompanyProjectsDetails =>
      'আপনার কোম্পানির প্রকল্পের বিবরণ জানুন';

  @override
  String get createReport => 'রিপোর্ট তৈরি করুন';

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
  String get credits => 'ক্রেডিট';

  @override
  String get noDocuments => 'কোনো নথি নেই';

  @override
  String get latestDocumentsTitle => 'সর্বশেষ নথি';

  @override
  String get latestDocumentsSubtitle => 'সর্বশেষ পর্যালোচনা দেখুন';

  @override
  String get sortBy => 'ক্রম অনুযায়ী';

  @override
  String get reset => 'রিসেট';

  @override
  String get apply => 'প্রয়োগ করুন';

  @override
  String get sortByDate => 'নতুনতম থেকে পুরাতনতম';

  @override
  String get totalSales => 'মোট বিক্রয়';

  @override
  String get totalPurchases => 'মোট ক্রয়';

  @override
  String get purchases => 'ক্রয়';

  @override
  String get completedProject => 'সম্পন্ন প্রকল্পসমূহ';

  @override
  String get overdueProjects => 'বিলম্বিত প্রকল্পসমূহ';

  @override
  String get employeeAccount => 'কর্মচারী অ্যাকাউন্ট';

  @override
  String get ownerAccount => 'মালিকের অ্যাকাউন্ট';

  @override
  String get totalRevenue => 'Revenue';

  @override
  String get totalExpense => 'Expenses';

  @override
  String get netProfit => 'Net Profit';

  @override
  String get lastLogin => 'Last login';

  @override
  String get companyPhone => 'Company Phone';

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
