import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ne.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'arb/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('en'),
    Locale('hi'),
    Locale('ne'),
    Locale('ur'),
  ];

  /// No description provided for @welcomMsg.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Wazen'**
  String get welcomMsg;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'LogIn'**
  String get loginTitle;

  /// No description provided for @loginSuccess.
  ///
  /// In en, this message translates to:
  /// **'Login Success'**
  String get loginSuccess;

  /// No description provided for @openSetting.
  ///
  /// In en, this message translates to:
  /// **'Open setting'**
  String get openSetting;

  /// No description provided for @biometricsNotEnableFromSetting.
  ///
  /// In en, this message translates to:
  /// **'Biometrics not enable from setting'**
  String get biometricsNotEnableFromSetting;

  /// No description provided for @loginWithBiometric.
  ///
  /// In en, this message translates to:
  /// **'Attendance with biometric'**
  String get loginWithBiometric;

  /// No description provided for @biometricsNotEnableFromDevice.
  ///
  /// In en, this message translates to:
  /// **'Biometrics not enable from this device'**
  String get biometricsNotEnableFromDevice;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @noneBody.
  ///
  /// In en, this message translates to:
  /// **'None Body'**
  String get noneBody;

  /// No description provided for @invalid.
  ///
  /// In en, this message translates to:
  /// **'invalid'**
  String get invalid;

  /// No description provided for @noneTime.
  ///
  /// In en, this message translates to:
  /// **'None Time'**
  String get noneTime;

  /// No description provided for @noneTitle.
  ///
  /// In en, this message translates to:
  /// **'None Title'**
  String get noneTitle;

  /// No description provided for @noneDate.
  ///
  /// In en, this message translates to:
  /// **'None Date'**
  String get noneDate;

  /// No description provided for @someErrorOccurred.
  ///
  /// In en, this message translates to:
  /// **'Some error occurred'**
  String get someErrorOccurred;

  /// No description provided for @downloadFile.
  ///
  /// In en, this message translates to:
  /// **'Download file'**
  String get downloadFile;

  /// No description provided for @downloadFileConfirm.
  ///
  /// In en, this message translates to:
  /// **'Do you want to download the file \"{fileName}\"?\n\nThe app will need storage permission to save the file.'**
  String downloadFileConfirm(Object fileName);

  /// Label showing the file size with its unit
  ///
  /// In en, this message translates to:
  /// **'File size: {fileSize}'**
  String fileSizeLabel(Object fileSize);

  /// No description provided for @emailValidation.
  ///
  /// In en, this message translates to:
  /// **'Email field is required'**
  String get emailValidation;

  /// No description provided for @passwordValidation.
  ///
  /// In en, this message translates to:
  /// **'Password field is required'**
  String get passwordValidation;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get rememberMe;

  /// No description provided for @buttonProcessingText.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get buttonProcessingText;

  /// No description provided for @forgetPassword.
  ///
  /// In en, this message translates to:
  /// **'Forget Password'**
  String get forgetPassword;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// No description provided for @enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterYourEmail;

  /// No description provided for @unexpectedError.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error'**
  String get unexpectedError;

  /// No description provided for @attendance.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get attendance;

  /// No description provided for @permissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get permissions;

  /// No description provided for @files.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get files;

  /// No description provided for @overTime.
  ///
  /// In en, this message translates to:
  /// **'Overtime'**
  String get overTime;

  /// No description provided for @finance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get finance;

  /// No description provided for @holidays.
  ///
  /// In en, this message translates to:
  /// **'Holidays'**
  String get holidays;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @chooseItem.
  ///
  /// In en, this message translates to:
  /// **'Please select an item'**
  String get chooseItem;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'اللغة العربية'**
  String get arabic;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get hindi;

  /// No description provided for @nepali.
  ///
  /// In en, this message translates to:
  /// **'नेपाली भाषा'**
  String get nepali;

  /// No description provided for @bengali.
  ///
  /// In en, this message translates to:
  /// **'বাংলা'**
  String get bengali;

  /// No description provided for @urdu.
  ///
  /// In en, this message translates to:
  /// **'اردو'**
  String get urdu;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'search'**
  String get search;

  /// No description provided for @delay.
  ///
  /// In en, this message translates to:
  /// **'Delay'**
  String get delay;

  /// No description provided for @absenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Absence'**
  String get absenceTitle;

  /// No description provided for @overTimeRate.
  ///
  /// In en, this message translates to:
  /// **'Overtime rate'**
  String get overTimeRate;

  /// No description provided for @netOverTime.
  ///
  /// In en, this message translates to:
  /// **'Net overtime'**
  String get netOverTime;

  /// No description provided for @totalOverTime.
  ///
  /// In en, this message translates to:
  /// **'Total overtime'**
  String get totalOverTime;

  /// No description provided for @revenuesTitle.
  ///
  /// In en, this message translates to:
  /// **'Revenues'**
  String get revenuesTitle;

  /// No description provided for @expensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expensesTitle;

  /// No description provided for @netProfitTitle.
  ///
  /// In en, this message translates to:
  /// **'Net profit'**
  String get netProfitTitle;

  /// No description provided for @generalReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'General reports'**
  String get generalReportsTitle;

  /// No description provided for @reportsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'List of specialized report cards'**
  String get reportsSubtitle;

  /// No description provided for @salesReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales reports'**
  String get salesReportsTitle;

  /// No description provided for @accountStatementReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Account statement reports'**
  String get accountStatementReportsTitle;

  /// No description provided for @accountBalancesTitle.
  ///
  /// In en, this message translates to:
  /// **'Account balances'**
  String get accountBalancesTitle;

  /// No description provided for @selectDateTitle.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get selectDateTitle;

  /// No description provided for @okButton.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get okButton;

  /// No description provided for @cancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get appTitle;

  /// No description provided for @task.
  ///
  /// In en, this message translates to:
  /// **'task'**
  String get task;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @taskDetails.
  ///
  /// In en, this message translates to:
  /// **'Task details'**
  String get taskDetails;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'Hrs'**
  String get hours;

  /// No description provided for @late.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get late;

  /// No description provided for @early.
  ///
  /// In en, this message translates to:
  /// **'Early'**
  String get early;

  /// No description provided for @absent.
  ///
  /// In en, this message translates to:
  /// **'Absence'**
  String get absent;

  /// No description provided for @noNameFound.
  ///
  /// In en, this message translates to:
  /// **'No name found'**
  String get noNameFound;

  /// No description provided for @addComment.
  ///
  /// In en, this message translates to:
  /// **'Add Comment'**
  String get addComment;

  /// No description provided for @noDateFound.
  ///
  /// In en, this message translates to:
  /// **'No date found'**
  String get noDateFound;

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @updates.
  ///
  /// In en, this message translates to:
  /// **'Updates'**
  String get updates;

  /// No description provided for @attachments.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get attachments;

  /// No description provided for @taskDuration.
  ///
  /// In en, this message translates to:
  /// **'Task Duration'**
  String get taskDuration;

  /// No description provided for @startsAt.
  ///
  /// In en, this message translates to:
  /// **'Starts at'**
  String get startsAt;

  /// No description provided for @endsAt.
  ///
  /// In en, this message translates to:
  /// **'Ends at'**
  String get endsAt;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @taskTitle.
  ///
  /// In en, this message translates to:
  /// **'Task Title'**
  String get taskTitle;

  /// No description provided for @taskStatus.
  ///
  /// In en, this message translates to:
  /// **'Task Status'**
  String get taskStatus;

  /// No description provided for @noUpdates.
  ///
  /// In en, this message translates to:
  /// **'No updates'**
  String get noUpdates;

  /// No description provided for @noAttachments.
  ///
  /// In en, this message translates to:
  /// **'No attachments'**
  String get noAttachments;

  /// No description provided for @noCommentsYet.
  ///
  /// In en, this message translates to:
  /// **'No comments yet'**
  String get noCommentsYet;

  /// No description provided for @editCommentTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Comment'**
  String get editCommentTitle;

  /// No description provided for @addReplyTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Reply'**
  String get addReplyTitle;

  /// No description provided for @writeYourReplyHere.
  ///
  /// In en, this message translates to:
  /// **'Write your reply here...'**
  String get writeYourReplyHere;

  /// No description provided for @deleteCommentConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this comment?'**
  String get deleteCommentConfirmation;

  /// No description provided for @deleteCommentTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Comment'**
  String get deleteCommentTitle;

  /// No description provided for @replyToCommentTitle.
  ///
  /// In en, this message translates to:
  /// **'Reply to comment '**
  String get replyToCommentTitle;

  /// No description provided for @taskDescriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Task Description'**
  String get taskDescriptionTitle;

  /// No description provided for @updateDescriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Description'**
  String get updateDescriptionTitle;

  /// No description provided for @chooseAStatus.
  ///
  /// In en, this message translates to:
  /// **'Choose a status'**
  String get chooseAStatus;

  /// No description provided for @noDescription.
  ///
  /// In en, this message translates to:
  /// **'There is no description'**
  String get noDescription;

  /// No description provided for @tasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasks;

  /// No description provided for @noTasksForDate.
  ///
  /// In en, this message translates to:
  /// **'No tasks for this date'**
  String get noTasksForDate;

  /// No description provided for @addTaskHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the + button to add a new task'**
  String get addTaskHint;

  /// No description provided for @addNewTask.
  ///
  /// In en, this message translates to:
  /// **'Add New Task'**
  String get addNewTask;

  /// No description provided for @addTaskDescription.
  ///
  /// In en, this message translates to:
  /// **'Add task functionality will be implemented here.'**
  String get addTaskDescription;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description:'**
  String get description;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time:'**
  String get time;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status:'**
  String get status;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get inProgress;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @filterTasks.
  ///
  /// In en, this message translates to:
  /// **'Filter Tasks'**
  String get filterTasks;

  /// No description provided for @sortTasks.
  ///
  /// In en, this message translates to:
  /// **'Sort Tasks'**
  String get sortTasks;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @searchFunctionality.
  ///
  /// In en, this message translates to:
  /// **'Search functionality coming soon'**
  String get searchFunctionality;

  /// No description provided for @filterFunctionality.
  ///
  /// In en, this message translates to:
  /// **'Filter functionality coming soon'**
  String get filterFunctionality;

  /// No description provided for @sortFunctionality.
  ///
  /// In en, this message translates to:
  /// **'Sort functionality coming soon'**
  String get sortFunctionality;

  /// No description provided for @settingsFunctionality.
  ///
  /// In en, this message translates to:
  /// **'Settings functionality coming soon'**
  String get settingsFunctionality;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Get Stated'**
  String get start;

  /// No description provided for @pleaseEnterValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid email'**
  String get pleaseEnterValidEmail;

  /// No description provided for @titleOne.
  ///
  /// In en, this message translates to:
  /// **'All your daily tasks organized and completely under your control'**
  String get titleOne;

  /// No description provided for @titleTwo.
  ///
  /// In en, this message translates to:
  /// **'Instant and effective communication with your colleagues and team'**
  String get titleTwo;

  /// No description provided for @titleThree.
  ///
  /// In en, this message translates to:
  /// **'Complete your tasks easily from your mobile'**
  String get titleThree;

  /// No description provided for @descOne.
  ///
  /// In en, this message translates to:
  /// **'Track your daily tasks, set priorities, and stay focused with simple steps that help you get things done'**
  String get descOne;

  /// No description provided for @descTwo.
  ///
  /// In en, this message translates to:
  /// **'Communicate with the team, stay updated with the latest news, and ask about anything related to HR directly — all from within the app itself.'**
  String get descTwo;

  /// No description provided for @descThree.
  ///
  /// In en, this message translates to:
  /// **'Through the Wazen app, you can review and approve all requests and administrative transactions with just one click, anytime and anywhere, officially and securely.'**
  String get descThree;

  /// No description provided for @startDay.
  ///
  /// In en, this message translates to:
  /// **'Start WorkDay'**
  String get startDay;

  /// No description provided for @endDay.
  ///
  /// In en, this message translates to:
  /// **'End WorkDay'**
  String get endDay;

  /// No description provided for @startBreak.
  ///
  /// In en, this message translates to:
  /// **'Start Break'**
  String get startBreak;

  /// No description provided for @endBreak.
  ///
  /// In en, this message translates to:
  /// **'End Break'**
  String get endBreak;

  /// No description provided for @startWork.
  ///
  /// In en, this message translates to:
  /// **'Start Work'**
  String get startWork;

  /// No description provided for @noUpcomingEvents.
  ///
  /// In en, this message translates to:
  /// **'No upcoming events'**
  String get noUpcomingEvents;

  /// No description provided for @todayTasks.
  ///
  /// In en, this message translates to:
  /// **'Today\'s tasks'**
  String get todayTasks;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @latestRequests.
  ///
  /// In en, this message translates to:
  /// **'Latest Requests'**
  String get latestRequests;

  /// No description provided for @priority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priority;

  /// No description provided for @choosePriority.
  ///
  /// In en, this message translates to:
  /// **'Choose a priority'**
  String get choosePriority;

  /// No description provided for @updatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Updated Successfully'**
  String get updatedSuccess;

  /// No description provided for @noTasksRecently.
  ///
  /// In en, this message translates to:
  /// **'No tasks added recently'**
  String get noTasksRecently;

  /// No description provided for @permission.
  ///
  /// In en, this message translates to:
  /// **'Permission'**
  String get permission;

  /// No description provided for @upcomingEvents.
  ///
  /// In en, this message translates to:
  /// **'Upcoming events'**
  String get upcomingEvents;

  /// No description provided for @upComingEvents.
  ///
  /// In en, this message translates to:
  /// **'UpComing Events'**
  String get upComingEvents;

  /// No description provided for @startAt.
  ///
  /// In en, this message translates to:
  /// **'Start at : '**
  String get startAt;

  /// No description provided for @allRequests.
  ///
  /// In en, this message translates to:
  /// **'All Requests'**
  String get allRequests;

  /// No description provided for @pendingRequests.
  ///
  /// In en, this message translates to:
  /// **'Pending Requests'**
  String get pendingRequests;

  /// No description provided for @createRequest.
  ///
  /// In en, this message translates to:
  /// **'Create Request'**
  String get createRequest;

  /// No description provided for @noPendingRequests.
  ///
  /// In en, this message translates to:
  /// **'There are no pending requests.'**
  String get noPendingRequests;

  /// No description provided for @noAcceptedRequests.
  ///
  /// In en, this message translates to:
  /// **'There are no accepted requests.'**
  String get noAcceptedRequests;

  /// No description provided for @noRejectedRequests.
  ///
  /// In en, this message translates to:
  /// **'There are no rejected requests.'**
  String get noRejectedRequests;

  /// No description provided for @earlyExit.
  ///
  /// In en, this message translates to:
  /// **'Early Exit'**
  String get earlyExit;

  /// No description provided for @lateAttendance.
  ///
  /// In en, this message translates to:
  /// **'Late Attendance'**
  String get lateAttendance;

  /// No description provided for @workErrand.
  ///
  /// In en, this message translates to:
  /// **'Work Errand'**
  String get workErrand;

  /// No description provided for @exitAndReturn.
  ///
  /// In en, this message translates to:
  /// **'Exit and return during the working hours'**
  String get exitAndReturn;

  /// No description provided for @absence.
  ///
  /// In en, this message translates to:
  /// **'Absence'**
  String get absence;

  /// No description provided for @requestType.
  ///
  /// In en, this message translates to:
  /// **'Request Type'**
  String get requestType;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @fromTime.
  ///
  /// In en, this message translates to:
  /// **'From Time'**
  String get fromTime;

  /// No description provided for @toTime.
  ///
  /// In en, this message translates to:
  /// **'To Time'**
  String get toTime;

  /// No description provided for @fromDate.
  ///
  /// In en, this message translates to:
  /// **'From '**
  String get fromDate;

  /// No description provided for @toDate.
  ///
  /// In en, this message translates to:
  /// **'To '**
  String get toDate;

  /// No description provided for @desc.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get desc;

  /// No description provided for @descHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the request description'**
  String get descHint;

  /// No description provided for @chooseRequestType.
  ///
  /// In en, this message translates to:
  /// **'Choose Request Type'**
  String get chooseRequestType;

  /// No description provided for @biometricAuthentication.
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication'**
  String get biometricAuthentication;

  /// No description provided for @successfullyEnableBiometric.
  ///
  /// In en, this message translates to:
  /// **'successfully enable biometric'**
  String get successfullyEnableBiometric;

  /// No description provided for @successfullyDisableBiometric.
  ///
  /// In en, this message translates to:
  /// **'successfully disable biometric'**
  String get successfullyDisableBiometric;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @selectTime.
  ///
  /// In en, this message translates to:
  /// **'Select Time'**
  String get selectTime;

  /// No description provided for @vacationType.
  ///
  /// In en, this message translates to:
  /// **'Vacation Type'**
  String get vacationType;

  /// No description provided for @chooseVacationType.
  ///
  /// In en, this message translates to:
  /// **'Choose Vacation Type'**
  String get chooseVacationType;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @enterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter Amount'**
  String get enterAmount;

  /// No description provided for @attendanceType.
  ///
  /// In en, this message translates to:
  /// **'Attendance Type'**
  String get attendanceType;

  /// No description provided for @chooseAttendanceType.
  ///
  /// In en, this message translates to:
  /// **'Choose Attendance type'**
  String get chooseAttendanceType;

  /// No description provided for @vacation.
  ///
  /// In en, this message translates to:
  /// **'Vacation'**
  String get vacation;

  /// No description provided for @custody.
  ///
  /// In en, this message translates to:
  /// **'Custody'**
  String get custody;

  /// No description provided for @advance.
  ///
  /// In en, this message translates to:
  /// **'Advance'**
  String get advance;

  /// No description provided for @fingerprint.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint'**
  String get fingerprint;

  /// No description provided for @firstShiftAttendance.
  ///
  /// In en, this message translates to:
  /// **'First Shift Attendance'**
  String get firstShiftAttendance;

  /// No description provided for @firstShiftDeparture.
  ///
  /// In en, this message translates to:
  /// **'First Shift Departure'**
  String get firstShiftDeparture;

  /// No description provided for @secondShiftAttendance.
  ///
  /// In en, this message translates to:
  /// **'Second Shift Attendance'**
  String get secondShiftAttendance;

  /// No description provided for @secondShiftDeparture.
  ///
  /// In en, this message translates to:
  /// **'Second Shift Departure'**
  String get secondShiftDeparture;

  /// No description provided for @annual.
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get annual;

  /// No description provided for @emergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get emergency;

  /// No description provided for @sick.
  ///
  /// In en, this message translates to:
  /// **'Sick'**
  String get sick;

  /// No description provided for @exceptional.
  ///
  /// In en, this message translates to:
  /// **'Exceptional'**
  String get exceptional;

  /// No description provided for @withoutSalary.
  ///
  /// In en, this message translates to:
  /// **'Without Salary'**
  String get withoutSalary;

  /// No description provided for @maternityLeave.
  ///
  /// In en, this message translates to:
  /// **'Maternity Leave'**
  String get maternityLeave;

  /// No description provided for @paternityLeave.
  ///
  /// In en, this message translates to:
  /// **'Paternity Leave'**
  String get paternityLeave;

  /// No description provided for @bereavementLeave.
  ///
  /// In en, this message translates to:
  /// **'Bereavement Leave'**
  String get bereavementLeave;

  /// No description provided for @approvalRequests.
  ///
  /// In en, this message translates to:
  /// **'Approval'**
  String get approvalRequests;

  /// No description provided for @acceptedRequests.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get acceptedRequests;

  /// No description provided for @declinedRequests.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get declinedRequests;

  /// No description provided for @detailsFound.
  ///
  /// In en, this message translates to:
  /// **'No Report Details Found'**
  String get detailsFound;

  /// No description provided for @enterCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password'**
  String get enterCurrentPassword;

  /// No description provided for @enterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your new password'**
  String get enterNewPassword;

  /// No description provided for @enterConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm your new password'**
  String get enterConfirmPassword;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @validationMsg1.
  ///
  /// In en, this message translates to:
  /// **'Length: 8 characters or more.'**
  String get validationMsg1;

  /// No description provided for @validationMsg2.
  ///
  /// In en, this message translates to:
  /// **'At least one capital letter (A–Z).'**
  String get validationMsg2;

  /// No description provided for @validationMsg3.
  ///
  /// In en, this message translates to:
  /// **'At least one lowercase English letter (a–z).'**
  String get validationMsg3;

  /// No description provided for @validationMsg4.
  ///
  /// In en, this message translates to:
  /// **'Number presence: At least one number (0–9).'**
  String get validationMsg4;

  /// No description provided for @validationMsg5.
  ///
  /// In en, this message translates to:
  /// **'The presence of a special symbol: such as !@#%^&*()_+.'**
  String get validationMsg5;

  /// No description provided for @validationMsg6.
  ///
  /// In en, this message translates to:
  /// **'Password match'**
  String get validationMsg6;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Personal Info'**
  String get profile;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @nationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get nationality;

  /// No description provided for @nationalId.
  ///
  /// In en, this message translates to:
  /// **'National Id'**
  String get nationalId;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @monthJanuary.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get monthJanuary;

  /// No description provided for @monthFebruary.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get monthFebruary;

  /// No description provided for @monthMarch.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get monthMarch;

  /// No description provided for @monthApril.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get monthApril;

  /// No description provided for @monthMay.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get monthMay;

  /// No description provided for @monthJune.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get monthJune;

  /// No description provided for @monthJuly.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get monthJuly;

  /// No description provided for @monthAugust.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get monthAugust;

  /// No description provided for @monthSeptember.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get monthSeptember;

  /// No description provided for @monthOctober.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get monthOctober;

  /// No description provided for @monthNovember.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get monthNovember;

  /// No description provided for @monthDecember.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get monthDecember;

  /// No description provided for @netSalary.
  ///
  /// In en, this message translates to:
  /// **'Net Salary'**
  String get netSalary;

  /// No description provided for @insuranceDeduct.
  ///
  /// In en, this message translates to:
  /// **'Insurance Deduction'**
  String get insuranceDeduct;

  /// No description provided for @taxDeduct.
  ///
  /// In en, this message translates to:
  /// **'Tax Deduction'**
  String get taxDeduct;

  /// No description provided for @totalSalary.
  ///
  /// In en, this message translates to:
  /// **'Total Salary'**
  String get totalSalary;

  /// No description provided for @newProject.
  ///
  /// In en, this message translates to:
  /// **'New Project'**
  String get newProject;

  /// No description provided for @projectName.
  ///
  /// In en, this message translates to:
  /// **'Project name'**
  String get projectName;

  /// No description provided for @projectDescription.
  ///
  /// In en, this message translates to:
  /// **'Project description'**
  String get projectDescription;

  /// No description provided for @projectStatus.
  ///
  /// In en, this message translates to:
  /// **'Project status'**
  String get projectStatus;

  /// No description provided for @durationOfProjectCompletion.
  ///
  /// In en, this message translates to:
  /// **'Duration of project completion'**
  String get durationOfProjectCompletion;

  /// No description provided for @initialBudget.
  ///
  /// In en, this message translates to:
  /// **'Initial budget'**
  String get initialBudget;

  /// No description provided for @team.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get team;

  /// No description provided for @startFirstPeriod.
  ///
  /// In en, this message translates to:
  /// **'Start of first period'**
  String get startFirstPeriod;

  /// No description provided for @startSecondPeriod.
  ///
  /// In en, this message translates to:
  /// **'Start of second period'**
  String get startSecondPeriod;

  /// No description provided for @breakFirstPeriod.
  ///
  /// In en, this message translates to:
  /// **'First period break'**
  String get breakFirstPeriod;

  /// No description provided for @breakSecondPeriod.
  ///
  /// In en, this message translates to:
  /// **'Second period break'**
  String get breakSecondPeriod;

  /// No description provided for @endFirstPeriod.
  ///
  /// In en, this message translates to:
  /// **'End of first period'**
  String get endFirstPeriod;

  /// No description provided for @endSecondPeriod.
  ///
  /// In en, this message translates to:
  /// **'End of second period'**
  String get endSecondPeriod;

  /// No description provided for @wazenSystemDesc.
  ///
  /// In en, this message translates to:
  /// **'An intelligent system aimed at facilitating and organizing personnel operations in companies, to manage attendance and leave, vacations, salaries, and personal files.'**
  String get wazenSystemDesc;

  /// No description provided for @contactUsCreateTicket.
  ///
  /// In en, this message translates to:
  /// **'Contact Us / Create Ticket'**
  String get contactUsCreateTicket;

  /// No description provided for @followSocialMedia.
  ///
  /// In en, this message translates to:
  /// **'Follow Our Social Media'**
  String get followSocialMedia;

  /// No description provided for @sendEmailToUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us on our Official Email'**
  String get sendEmailToUs;

  /// No description provided for @forgetText.
  ///
  /// In en, this message translates to:
  /// **'If you have forgotten your password, you can request a new one below. Simply enter your email address to receive a one-time verification code.'**
  String get forgetText;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @sr.
  ///
  /// In en, this message translates to:
  /// **'SAR'**
  String get sr;

  /// No description provided for @settingProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get settingProfile;

  /// No description provided for @personalInfo.
  ///
  /// In en, this message translates to:
  /// **'My Personal Information'**
  String get personalInfo;

  /// No description provided for @personalTitle.
  ///
  /// In en, this message translates to:
  /// **'(Name, Email, Phone Number, Job...)'**
  String get personalTitle;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Security'**
  String get security;

  /// No description provided for @securityTitle.
  ///
  /// In en, this message translates to:
  /// **'Change Password, Privacy Policy'**
  String get securityTitle;

  /// No description provided for @favourite.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get favourite;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get appLanguage;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'App Display Language'**
  String get languageTitle;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @darkTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable or Disable Dark Mode'**
  String get darkTitle;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notification;

  /// No description provided for @notificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable or Disable App Alerts'**
  String get notificationTitle;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get support;

  /// No description provided for @commonTitle.
  ///
  /// In en, this message translates to:
  /// **'Most Frequently Asked Questions in the App'**
  String get commonTitle;

  /// No description provided for @contact.
  ///
  /// In en, this message translates to:
  /// **'Contact Us / Submit a Ticket'**
  String get contact;

  /// No description provided for @contactTitle.
  ///
  /// In en, this message translates to:
  /// **'Report an Issue Directly to the Support Team'**
  String get contactTitle;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logOut;

  /// No description provided for @noFaq.
  ///
  /// In en, this message translates to:
  /// **'No FAQs available'**
  String get noFaq;

  /// No description provided for @main.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get main;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// No description provided for @request.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get request;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @employees.
  ///
  /// In en, this message translates to:
  /// **'Employees'**
  String get employees;

  /// No description provided for @projects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get projects;

  /// No description provided for @performance.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get performance;

  /// No description provided for @docType.
  ///
  /// In en, this message translates to:
  /// **'Doc Type:'**
  String get docType;

  /// No description provided for @createdBy.
  ///
  /// In en, this message translates to:
  /// **'Created by:'**
  String get createdBy;

  /// No description provided for @generalAlert.
  ///
  /// In en, this message translates to:
  /// **'Add Event '**
  String get generalAlert;

  /// No description provided for @alertType.
  ///
  /// In en, this message translates to:
  /// **'Alert Type'**
  String get alertType;

  /// No description provided for @selectAlertType.
  ///
  /// In en, this message translates to:
  /// **'Select Alert Type'**
  String get selectAlertType;

  /// No description provided for @alertTitle.
  ///
  /// In en, this message translates to:
  /// **'Alert Title'**
  String get alertTitle;

  /// No description provided for @shortDescription.
  ///
  /// In en, this message translates to:
  /// **'Short Description'**
  String get shortDescription;

  /// No description provided for @executionDuration.
  ///
  /// In en, this message translates to:
  /// **'Execution Duration'**
  String get executionDuration;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get sending;

  /// No description provided for @pleaseSelectAlertType.
  ///
  /// In en, this message translates to:
  /// **'Please select alert type'**
  String get pleaseSelectAlertType;

  /// No description provided for @pleaseAddAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Please add alert title'**
  String get pleaseAddAlertTitle;

  /// No description provided for @pleaseAddDescription.
  ///
  /// In en, this message translates to:
  /// **'Please add description'**
  String get pleaseAddDescription;

  /// No description provided for @pleaseSelectEmployees.
  ///
  /// In en, this message translates to:
  /// **'Please select employees'**
  String get pleaseSelectEmployees;

  /// No description provided for @alertSentSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Alert sent successfully'**
  String get alertSentSuccessfully;

  /// No description provided for @noDataAvailable.
  ///
  /// In en, this message translates to:
  /// **'No data available yet'**
  String get noDataAvailable;

  /// No description provided for @selectEmployee.
  ///
  /// In en, this message translates to:
  /// **'Select Employee'**
  String get selectEmployee;

  /// No description provided for @selectItems.
  ///
  /// In en, this message translates to:
  /// **'Select Items'**
  String get selectItems;

  /// No description provided for @doneButton.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneButton;

  /// No description provided for @addProject.
  ///
  /// In en, this message translates to:
  /// **'Add Project'**
  String get addProject;

  /// No description provided for @alertDesc.
  ///
  /// In en, this message translates to:
  /// **'Alert Description'**
  String get alertDesc;

  /// No description provided for @descDetails.
  ///
  /// In en, this message translates to:
  /// **'Enter Alert Description'**
  String get descDetails;

  /// No description provided for @projectDesc.
  ///
  /// In en, this message translates to:
  /// **'Project Description'**
  String get projectDesc;

  /// No description provided for @projectDetails.
  ///
  /// In en, this message translates to:
  /// **'Enter Project Description'**
  String get projectDetails;

  /// No description provided for @addTask.
  ///
  /// In en, this message translates to:
  /// **'Add Task'**
  String get addTask;

  /// No description provided for @chooseProject.
  ///
  /// In en, this message translates to:
  /// **'Choose Project'**
  String get chooseProject;

  /// No description provided for @taskDesc.
  ///
  /// In en, this message translates to:
  /// **'Task Description'**
  String get taskDesc;

  /// No description provided for @chooseStage.
  ///
  /// In en, this message translates to:
  /// **'Choose Status'**
  String get chooseStage;

  /// No description provided for @users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// No description provided for @statue.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statue;

  /// No description provided for @enterTaskDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter Task Description'**
  String get enterTaskDesc;

  /// No description provided for @selectProject.
  ///
  /// In en, this message translates to:
  /// **'Please select a project'**
  String get selectProject;

  /// No description provided for @enterTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter a task title'**
  String get enterTaskTitle;

  /// No description provided for @selectUsers.
  ///
  /// In en, this message translates to:
  /// **'Please select users'**
  String get selectUsers;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @quarterly.
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get quarterly;

  /// No description provided for @halfYearly.
  ///
  /// In en, this message translates to:
  /// **'Half Yearly'**
  String get halfYearly;

  /// No description provided for @yearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get yearly;

  /// No description provided for @employee.
  ///
  /// In en, this message translates to:
  /// **'Employee'**
  String get employee;

  /// No description provided for @totalEmployees.
  ///
  /// In en, this message translates to:
  /// **'Total Employees'**
  String get totalEmployees;

  /// No description provided for @activeToday.
  ///
  /// In en, this message translates to:
  /// **'Active Today'**
  String get activeToday;

  /// No description provided for @attendanceRate.
  ///
  /// In en, this message translates to:
  /// **'Attendance Rate'**
  String get attendanceRate;

  /// No description provided for @averagePerformance.
  ///
  /// In en, this message translates to:
  /// **'Average Performance'**
  String get averagePerformance;

  /// No description provided for @attendanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance Rate'**
  String get attendanceTitle;

  /// No description provided for @attendanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Excellent attendance and clear commitment'**
  String get attendanceSubtitle;

  /// No description provided for @employeesListTitle.
  ///
  /// In en, this message translates to:
  /// **'Employees List'**
  String get employeesListTitle;

  /// No description provided for @employeesListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep recognizing top performers,the impact is always great'**
  String get employeesListSubtitle;

  /// No description provided for @attenders.
  ///
  /// In en, this message translates to:
  /// **'Attendence'**
  String get attenders;

  /// No description provided for @vacations.
  ///
  /// In en, this message translates to:
  /// **'Vacations'**
  String get vacations;

  /// No description provided for @employeeDetail.
  ///
  /// In en, this message translates to:
  /// **'Employee Details'**
  String get employeeDetail;

  /// No description provided for @generalInfo.
  ///
  /// In en, this message translates to:
  /// **'General Info'**
  String get generalInfo;

  /// No description provided for @employmentInfo.
  ///
  /// In en, this message translates to:
  /// **'Employment Info'**
  String get employmentInfo;

  /// No description provided for @jobPerformance.
  ///
  /// In en, this message translates to:
  /// **'Job Performance'**
  String get jobPerformance;

  /// No description provided for @company.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get company;

  /// No description provided for @employmentType.
  ///
  /// In en, this message translates to:
  /// **'Work Hours'**
  String get employmentType;

  /// No description provided for @salary.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get salary;

  /// No description provided for @employmentNo.
  ///
  /// In en, this message translates to:
  /// **'Employment No'**
  String get employmentNo;

  /// No description provided for @workPeriod.
  ///
  /// In en, this message translates to:
  /// **'Work Period'**
  String get workPeriod;

  /// No description provided for @generalPerformanceSummary.
  ///
  /// In en, this message translates to:
  /// **'Overall Performance Summary'**
  String get generalPerformanceSummary;

  /// No description provided for @documentsAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted Documents'**
  String get documentsAccepted;

  /// No description provided for @documentsPending.
  ///
  /// In en, this message translates to:
  /// **'Pending Documents'**
  String get documentsPending;

  /// No description provided for @documentsRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected Documents'**
  String get documentsRejected;

  /// No description provided for @tasksCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get tasksCompleted;

  /// No description provided for @tasksInProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get tasksInProgress;

  /// No description provided for @tasksDelayed.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get tasksDelayed;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// No description provided for @searchNoOrLetter.
  ///
  /// In en, this message translates to:
  /// **'write a number or letter'**
  String get searchNoOrLetter;

  /// No description provided for @project.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get project;

  /// No description provided for @currentProjects.
  ///
  /// In en, this message translates to:
  /// **'Current Projects'**
  String get currentProjects;

  /// No description provided for @employeesCount.
  ///
  /// In en, this message translates to:
  /// **'Employees'**
  String get employeesCount;

  /// No description provided for @sales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get sales;

  /// No description provided for @latestUpdates.
  ///
  /// In en, this message translates to:
  /// **'Latest Updates'**
  String get latestUpdates;

  /// No description provided for @followKeyEvents.
  ///
  /// In en, this message translates to:
  /// **'Follow the key points and events'**
  String get followKeyEvents;

  /// No description provided for @closedProjects.
  ///
  /// In en, this message translates to:
  /// **'Closed Projects'**
  String get closedProjects;

  /// No description provided for @activeProjects.
  ///
  /// In en, this message translates to:
  /// **'Active Projects'**
  String get activeProjects;

  /// No description provided for @trackCurrentProjects.
  ///
  /// In en, this message translates to:
  /// **'You can track the status of current projects'**
  String get trackCurrentProjects;

  /// No description provided for @generalActivity.
  ///
  /// In en, this message translates to:
  /// **'General Activity'**
  String get generalActivity;

  /// No description provided for @teamOverallProgress.
  ///
  /// In en, this message translates to:
  /// **'View your team’s overall progress clearly'**
  String get teamOverallProgress;

  /// No description provided for @totalTasks.
  ///
  /// In en, this message translates to:
  /// **'Total Tasks'**
  String get totalTasks;

  /// No description provided for @completedTasks.
  ///
  /// In en, this message translates to:
  /// **'Completed Tasks'**
  String get completedTasks;

  /// No description provided for @discoverCompanyProjectsDetails.
  ///
  /// In en, this message translates to:
  /// **'Explore your company’s project details'**
  String get discoverCompanyProjectsDetails;

  /// No description provided for @createReport.
  ///
  /// In en, this message translates to:
  /// **'Create Report'**
  String get createReport;

  /// No description provided for @reportType.
  ///
  /// In en, this message translates to:
  /// **'Report Type'**
  String get reportType;

  /// No description provided for @pleaseSelectReportType.
  ///
  /// In en, this message translates to:
  /// **'Please select a report type'**
  String get pleaseSelectReportType;

  /// No description provided for @period.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get period;

  /// No description provided for @todayLabel.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayLabel;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get thisMonth;

  /// No description provided for @credits.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get credits;

  /// No description provided for @noDocuments.
  ///
  /// In en, this message translates to:
  /// **'No Documents Found'**
  String get noDocuments;

  /// No description provided for @latestDocumentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Latest Documents'**
  String get latestDocumentsTitle;

  /// No description provided for @latestDocumentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore the latest reviews'**
  String get latestDocumentsSubtitle;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get sortBy;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @sortByDate.
  ///
  /// In en, this message translates to:
  /// **'Newest to Oldest'**
  String get sortByDate;

  /// No description provided for @totalSales.
  ///
  /// In en, this message translates to:
  /// **'Total Sales'**
  String get totalSales;

  /// No description provided for @totalPurchases.
  ///
  /// In en, this message translates to:
  /// **'Total Purchases'**
  String get totalPurchases;

  /// No description provided for @purchases.
  ///
  /// In en, this message translates to:
  /// **'Purchases'**
  String get purchases;

  /// No description provided for @completedProject.
  ///
  /// In en, this message translates to:
  /// **'Completed Projects'**
  String get completedProject;

  /// No description provided for @overdueProjects.
  ///
  /// In en, this message translates to:
  /// **'Overdue Projects'**
  String get overdueProjects;

  /// No description provided for @employeeAccount.
  ///
  /// In en, this message translates to:
  /// **'Employee Account'**
  String get employeeAccount;

  /// No description provided for @ownerAccount.
  ///
  /// In en, this message translates to:
  /// **'Owner Account'**
  String get ownerAccount;

  /// No description provided for @totalRevenue.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get totalRevenue;

  /// No description provided for @totalExpense.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get totalExpense;

  /// No description provided for @netProfit.
  ///
  /// In en, this message translates to:
  /// **'Net Profit'**
  String get netProfit;

  /// No description provided for @lastLogin.
  ///
  /// In en, this message translates to:
  /// **'Last login'**
  String get lastLogin;

  /// No description provided for @companyPhone.
  ///
  /// In en, this message translates to:
  /// **'Company Phone'**
  String get companyPhone;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @chooseAction.
  ///
  /// In en, this message translates to:
  /// **'Choose Action'**
  String get chooseAction;

  /// No description provided for @selectUser.
  ///
  /// In en, this message translates to:
  /// **'Choose Users'**
  String get selectUser;

  /// No description provided for @alertDuration.
  ///
  /// In en, this message translates to:
  /// **'Alert Duration'**
  String get alertDuration;

  /// No description provided for @chooseTimeDate.
  ///
  /// In en, this message translates to:
  /// **'Choose Date and Time'**
  String get chooseTimeDate;

  /// No description provided for @resetB.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetB;

  /// No description provided for @selectItemB.
  ///
  /// In en, this message translates to:
  /// **'Select item'**
  String get selectItemB;

  /// No description provided for @noItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get noItemsFound;

  /// No description provided for @errorLoadingFilters1.
  ///
  /// In en, this message translates to:
  /// **'Error loading filters'**
  String get errorLoadingFilters1;

  /// No description provided for @pleaseSelectDateRange.
  ///
  /// In en, this message translates to:
  /// **'Please select a date rang'**
  String get pleaseSelectDateRange;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No Data'**
  String get noData;

  /// No description provided for @noSalesFound.
  ///
  /// In en, this message translates to:
  /// **'No Sales found'**
  String get noSalesFound;

  /// No description provided for @noAccountStatementFound.
  ///
  /// In en, this message translates to:
  /// **'No Account Statement found'**
  String get noAccountStatementFound;

  /// No description provided for @noAccountBalancesFound.
  ///
  /// In en, this message translates to:
  /// **'No Account Balances found'**
  String get noAccountBalancesFound;

  /// No description provided for @noLabel.
  ///
  /// In en, this message translates to:
  /// **'No label'**
  String get noLabel;

  /// No description provided for @noBranchesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No branches available'**
  String get noBranchesAvailable;

  /// No description provided for @noAccountTypesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No Account Types available'**
  String get noAccountTypesAvailable;

  /// No description provided for @noAccountsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No Accounts available'**
  String get noAccountsAvailable;

  /// No description provided for @noNatureOfAccountAvailable.
  ///
  /// In en, this message translates to:
  /// **'No Nature of account available'**
  String get noNatureOfAccountAvailable;

  /// No description provided for @pleaseSelectLevel.
  ///
  /// In en, this message translates to:
  /// **'Please select a level'**
  String get pleaseSelectLevel;

  /// No description provided for @pleaseSelectFromAccount.
  ///
  /// In en, this message translates to:
  /// **'Please select a from account'**
  String get pleaseSelectFromAccount;

  /// No description provided for @pleaseSelectToAccount.
  ///
  /// In en, this message translates to:
  /// **'Please select a to account'**
  String get pleaseSelectToAccount;

  /// No description provided for @generalLedger.
  ///
  /// In en, this message translates to:
  /// **'General Ledger'**
  String get generalLedger;

  /// No description provided for @allowAnalyticAccounts.
  ///
  /// In en, this message translates to:
  /// **'Allow Analytic Accounts'**
  String get allowAnalyticAccounts;

  /// No description provided for @hideBeginningBalance.
  ///
  /// In en, this message translates to:
  /// **'Hide Beginning Balance'**
  String get hideBeginningBalance;

  /// No description provided for @branches.
  ///
  /// In en, this message translates to:
  /// **'Branches'**
  String get branches;

  /// No description provided for @accounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get accounts;

  /// No description provided for @costCenters.
  ///
  /// In en, this message translates to:
  /// **'Cost Centers'**
  String get costCenters;

  /// No description provided for @analyticAccounts.
  ///
  /// In en, this message translates to:
  /// **'Analytic Accounts'**
  String get analyticAccounts;

  /// No description provided for @noCostCentersAvailable.
  ///
  /// In en, this message translates to:
  /// **'No cost centers available'**
  String get noCostCentersAvailable;

  /// No description provided for @pleaseSelectAccount.
  ///
  /// In en, this message translates to:
  /// **'Please select an account'**
  String get pleaseSelectAccount;

  /// No description provided for @generalReports.
  ///
  /// In en, this message translates to:
  /// **'General Reports'**
  String get generalReports;

  /// No description provided for @generalReportsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A list of specialized report cards'**
  String get generalReportsSubtitle;

  /// No description provided for @noFilteredReportsFound.
  ///
  /// In en, this message translates to:
  /// **'No filtered reports found'**
  String get noFilteredReportsFound;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @noItemsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No items available'**
  String get noItemsAvailable;

  /// No description provided for @levels.
  ///
  /// In en, this message translates to:
  /// **'Levels'**
  String get levels;

  /// No description provided for @fromAccount.
  ///
  /// In en, this message translates to:
  /// **'From Account'**
  String get fromAccount;

  /// No description provided for @toAccount.
  ///
  /// In en, this message translates to:
  /// **'To Account'**
  String get toAccount;

  /// No description provided for @accountTypes.
  ///
  /// In en, this message translates to:
  /// **'Account Types'**
  String get accountTypes;

  /// No description provided for @accountNature.
  ///
  /// In en, this message translates to:
  /// **'Nature of Account'**
  String get accountNature;

  /// No description provided for @pendingR.
  ///
  /// In en, this message translates to:
  /// **'Pending '**
  String get pendingR;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAll;

  /// No description provided for @invoiceDate.
  ///
  /// In en, this message translates to:
  /// **'Invoice Date'**
  String get invoiceDate;

  /// No description provided for @customerName.
  ///
  /// In en, this message translates to:
  /// **'Customer Name'**
  String get customerName;

  /// No description provided for @salesmanName.
  ///
  /// In en, this message translates to:
  /// **'Salesman Name'**
  String get salesmanName;

  /// No description provided for @totalSale.
  ///
  /// In en, this message translates to:
  /// **'Total Sales'**
  String get totalSale;

  /// No description provided for @totalDiscount.
  ///
  /// In en, this message translates to:
  /// **'Total Discount'**
  String get totalDiscount;

  /// No description provided for @netAmount.
  ///
  /// In en, this message translates to:
  /// **'Net Amount'**
  String get netAmount;

  /// No description provided for @accountStatement.
  ///
  /// In en, this message translates to:
  /// **'Account Statement'**
  String get accountStatement;

  /// No description provided for @statementDate.
  ///
  /// In en, this message translates to:
  /// **'Statement Date'**
  String get statementDate;

  /// No description provided for @entryNumber.
  ///
  /// In en, this message translates to:
  /// **'Entry Number'**
  String get entryNumber;

  /// No description provided for @entryType.
  ///
  /// In en, this message translates to:
  /// **'Entry Type'**
  String get entryType;

  /// No description provided for @debit.
  ///
  /// In en, this message translates to:
  /// **'Debit'**
  String get debit;

  /// No description provided for @credit.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get credit;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @accountBalance.
  ///
  /// In en, this message translates to:
  /// **'Account Balance'**
  String get accountBalance;

  /// No description provided for @accountName.
  ///
  /// In en, this message translates to:
  /// **'Account Name'**
  String get accountName;

  /// No description provided for @accountNumber.
  ///
  /// In en, this message translates to:
  /// **'Account Number'**
  String get accountNumber;

  /// No description provided for @debitBeginningBalance.
  ///
  /// In en, this message translates to:
  /// **'Beginning Debit Balance'**
  String get debitBeginningBalance;

  /// No description provided for @debitMovement.
  ///
  /// In en, this message translates to:
  /// **'Debit Movement'**
  String get debitMovement;

  /// No description provided for @debitEndingBalance.
  ///
  /// In en, this message translates to:
  /// **'Ending Debit Balance'**
  String get debitEndingBalance;

  /// No description provided for @creditBeginningBalance.
  ///
  /// In en, this message translates to:
  /// **'Beginning Credit Balance'**
  String get creditBeginningBalance;

  /// No description provided for @creditMovement.
  ///
  /// In en, this message translates to:
  /// **'Credit Movement'**
  String get creditMovement;

  /// No description provided for @creditEndingBalance.
  ///
  /// In en, this message translates to:
  /// **'Ending Credit Balance'**
  String get creditEndingBalance;

  /// No description provided for @companies.
  ///
  /// In en, this message translates to:
  /// **'Companies'**
  String get companies;

  /// No description provided for @changeCompany.
  ///
  /// In en, this message translates to:
  /// **'Change Current Company'**
  String get changeCompany;

  /// No description provided for @noCompanies.
  ///
  /// In en, this message translates to:
  /// **'No Companies Found'**
  String get noCompanies;

  /// No description provided for @customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customer;

  /// No description provided for @salesman.
  ///
  /// In en, this message translates to:
  /// **'Salesman'**
  String get salesman;

  /// No description provided for @natureOfPayment.
  ///
  /// In en, this message translates to:
  /// **'Nature of Payment'**
  String get natureOfPayment;

  /// No description provided for @sortNewestFirst.
  ///
  /// In en, this message translates to:
  /// **'From new to old (new first)'**
  String get sortNewestFirst;

  /// No description provided for @sortOldestFirst.
  ///
  /// In en, this message translates to:
  /// **'From old to new (old first)'**
  String get sortOldestFirst;

  /// No description provided for @cannotSelectCurrentCompany.
  ///
  /// In en, this message translates to:
  /// **'You can\'t select your current company'**
  String get cannotSelectCurrentCompany;

  /// No description provided for @totalSalesCash.
  ///
  /// In en, this message translates to:
  /// **'Total Sales Cash'**
  String get totalSalesCash;

  /// No description provided for @totalSalesCredit.
  ///
  /// In en, this message translates to:
  /// **'Total Sales Credit'**
  String get totalSalesCredit;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'en',
    'hi',
    'ne',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'ne':
      return AppLocalizationsNe();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
