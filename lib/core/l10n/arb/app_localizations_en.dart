// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get welcomMsg => 'Welcome to Wazen';

  @override
  String get email => 'Email';

  @override
  String get loginTitle => 'LogIn';

  @override
  String get loginSuccess => 'Login Success';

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
  String get password => 'Password';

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
  String get emailValidation => 'Email field is required';

  @override
  String get passwordValidation => 'Password field is required';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get buttonProcessingText => 'Processing...';

  @override
  String get forgetPassword => 'Forget Password';

  @override
  String get enterYourPassword => 'Enter your password';

  @override
  String get enterYourEmail => 'Enter your email';

  @override
  String get unexpectedError => 'Unexpected error';

  @override
  String get attendance => 'Attendance';

  @override
  String get permissions => 'Permissions';

  @override
  String get files => 'Files';

  @override
  String get overTime => 'Overtime';

  @override
  String get finance => 'Finance';

  @override
  String get holidays => 'Holidays';

  @override
  String get details => 'Details';

  @override
  String get chooseItem => 'Please select an item';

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
  String get search => 'search';

  @override
  String get delay => 'Delay';

  @override
  String get absenceTitle => 'Absence';

  @override
  String get overTimeRate => 'Overtime rate';

  @override
  String get netOverTime => 'Net overtime';

  @override
  String get totalOverTime => 'Total overtime';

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
  String get appTitle => 'Tasks';

  @override
  String get task => 'task';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get taskDetails => 'Task details';

  @override
  String get delete => 'Delete';

  @override
  String get days => 'Days';

  @override
  String get hours => 'Hrs';

  @override
  String get late => 'Late';

  @override
  String get early => 'Early';

  @override
  String get absent => 'Absence';

  @override
  String get noNameFound => 'No name found';

  @override
  String get addComment => 'Add Comment';

  @override
  String get noDateFound => 'No date found';

  @override
  String get comments => 'Comments';

  @override
  String get updates => 'Updates';

  @override
  String get attachments => 'Attachments';

  @override
  String get taskDuration => 'Task Duration';

  @override
  String get startsAt => 'Starts at';

  @override
  String get endsAt => 'Ends at';

  @override
  String get none => 'None';

  @override
  String get taskTitle => 'Task Title';

  @override
  String get taskStatus => 'Task Status';

  @override
  String get noUpdates => 'No updates';

  @override
  String get noAttachments => 'No attachments';

  @override
  String get noCommentsYet => 'No comments yet';

  @override
  String get editCommentTitle => 'Edit Comment';

  @override
  String get addReplyTitle => 'Add Reply';

  @override
  String get writeYourReplyHere => 'Write your reply here...';

  @override
  String get deleteCommentConfirmation =>
      'Are you sure you want to delete this comment?';

  @override
  String get deleteCommentTitle => 'Delete Comment';

  @override
  String get replyToCommentTitle => 'Reply to comment ';

  @override
  String get taskDescriptionTitle => 'Task Description';

  @override
  String get updateDescriptionTitle => 'Update Description';

  @override
  String get chooseAStatus => 'Choose a status';

  @override
  String get noDescription => 'There is no description';

  @override
  String get tasks => 'Tasks';

  @override
  String get noTasksForDate => 'No tasks for this date';

  @override
  String get addTaskHint => 'Tap the + button to add a new task';

  @override
  String get addNewTask => 'Add New Task';

  @override
  String get addTaskDescription =>
      'Add task functionality will be implemented here.';

  @override
  String get cancel => 'Cancel';

  @override
  String get add => 'Add';

  @override
  String get close => 'Close';

  @override
  String get description => 'Description:';

  @override
  String get time => 'Time:';

  @override
  String get status => 'Status:';

  @override
  String get pending => 'Pending';

  @override
  String get inProgress => 'In Progress';

  @override
  String get done => 'Done';

  @override
  String get filterTasks => 'Filter Tasks';

  @override
  String get sortTasks => 'Sort Tasks';

  @override
  String get settings => 'Settings';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get searchFunctionality => 'Search functionality coming soon';

  @override
  String get filterFunctionality => 'Filter functionality coming soon';

  @override
  String get sortFunctionality => 'Sort functionality coming soon';

  @override
  String get settingsFunctionality => 'Settings functionality coming soon';

  @override
  String get next => 'Next';

  @override
  String get start => 'Get Stated';

  @override
  String get pleaseEnterValidEmail => 'Please enter valid email';

  @override
  String get titleOne =>
      'All your daily tasks organized and completely under your control';

  @override
  String get titleTwo =>
      'Instant and effective communication with your colleagues and team';

  @override
  String get titleThree => 'Complete your tasks easily from your mobile';

  @override
  String get descOne =>
      'Track your daily tasks, set priorities, and stay focused with simple steps that help you get things done';

  @override
  String get descTwo =>
      'Communicate with the team, stay updated with the latest news, and ask about anything related to HR directly — all from within the app itself.';

  @override
  String get descThree =>
      'Through the Wazen app, you can review and approve all requests and administrative transactions with just one click, anytime and anywhere, officially and securely.';

  @override
  String get startDay => 'Start WorkDay';

  @override
  String get endDay => 'End WorkDay';

  @override
  String get startBreak => 'Start Break';

  @override
  String get endBreak => 'End Break';

  @override
  String get startWork => 'Start Work';

  @override
  String get noUpcomingEvents => 'No upcoming events';

  @override
  String get todayTasks => 'Today\'s tasks';

  @override
  String get viewAll => 'View All';

  @override
  String get latestRequests => 'Latest Requests';

  @override
  String get priority => 'Priority';

  @override
  String get choosePriority => 'Choose a priority';

  @override
  String get updatedSuccess => 'Updated Successfully';

  @override
  String get noTasksRecently => 'No tasks added recently';

  @override
  String get permission => 'Permission';

  @override
  String get upcomingEvents => 'Upcoming events';

  @override
  String get upComingEvents => 'UpComing Events';

  @override
  String get startAt => 'Start at : ';

  @override
  String get allRequests => 'All Requests';

  @override
  String get pendingRequests => 'Pending Requests';

  @override
  String get createRequest => 'Create Request';

  @override
  String get noPendingRequests => 'There are no pending requests.';

  @override
  String get noAcceptedRequests => 'There are no accepted requests.';

  @override
  String get noRejectedRequests => 'There are no rejected requests.';

  @override
  String get earlyExit => 'Early Exit';

  @override
  String get lateAttendance => 'Late Attendance';

  @override
  String get workErrand => 'Work Errand';

  @override
  String get exitAndReturn => 'Exit and return during the working hours';

  @override
  String get absence => 'Absence';

  @override
  String get requestType => 'Request Type';

  @override
  String get date => 'Date';

  @override
  String get fromTime => 'From Time';

  @override
  String get toTime => 'To Time';

  @override
  String get fromDate => 'From ';

  @override
  String get toDate => 'To ';

  @override
  String get desc => 'Description';

  @override
  String get descHint => 'Enter the request description';

  @override
  String get chooseRequestType => 'Choose Request Type';

  @override
  String get biometricAuthentication => 'Biometric authentication';

  @override
  String get successfullyEnableBiometric => 'successfully enable biometric';

  @override
  String get successfullyDisableBiometric => 'successfully disable biometric';

  @override
  String get send => 'Send';

  @override
  String get selectTime => 'Select Time';

  @override
  String get vacationType => 'Vacation Type';

  @override
  String get chooseVacationType => 'Choose Vacation Type';

  @override
  String get amount => 'Amount';

  @override
  String get enterAmount => 'Enter Amount';

  @override
  String get attendanceType => 'Attendance Type';

  @override
  String get chooseAttendanceType => 'Choose Attendance type';

  @override
  String get vacation => 'Vacation';

  @override
  String get custody => 'Custody';

  @override
  String get advance => 'Advance';

  @override
  String get fingerprint => 'Fingerprint';

  @override
  String get firstShiftAttendance => 'First Shift Attendance';

  @override
  String get firstShiftDeparture => 'First Shift Departure';

  @override
  String get secondShiftAttendance => 'Second Shift Attendance';

  @override
  String get secondShiftDeparture => 'Second Shift Departure';

  @override
  String get annual => 'Annual';

  @override
  String get emergency => 'Emergency';

  @override
  String get sick => 'Sick';

  @override
  String get exceptional => 'Exceptional';

  @override
  String get withoutSalary => 'Without Salary';

  @override
  String get maternityLeave => 'Maternity Leave';

  @override
  String get paternityLeave => 'Paternity Leave';

  @override
  String get bereavementLeave => 'Bereavement Leave';

  @override
  String get approvalRequests => 'Approval';

  @override
  String get acceptedRequests => 'Accepted';

  @override
  String get declinedRequests => 'Declined';

  @override
  String get detailsFound => 'No Report Details Found';

  @override
  String get enterCurrentPassword => 'Enter your current password';

  @override
  String get enterNewPassword => 'Enter your new password';

  @override
  String get enterConfirmPassword => 'Confirm your new password';

  @override
  String get confirm => 'Confirm';

  @override
  String get validationMsg1 => 'Length: 8 characters or more.';

  @override
  String get validationMsg2 => 'At least one capital letter (A–Z).';

  @override
  String get validationMsg3 => 'At least one lowercase English letter (a–z).';

  @override
  String get validationMsg4 => 'Number presence: At least one number (0–9).';

  @override
  String get validationMsg5 =>
      'The presence of a special symbol: such as !@#%^&*()_+.';

  @override
  String get validationMsg6 => 'Password match';

  @override
  String get profile => 'Personal Info';

  @override
  String get phone => 'Phone';

  @override
  String get nationality => 'Nationality';

  @override
  String get nationalId => 'National Id';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get monthJanuary => 'January';

  @override
  String get monthFebruary => 'February';

  @override
  String get monthMarch => 'March';

  @override
  String get monthApril => 'April';

  @override
  String get monthMay => 'May';

  @override
  String get monthJune => 'June';

  @override
  String get monthJuly => 'July';

  @override
  String get monthAugust => 'August';

  @override
  String get monthSeptember => 'September';

  @override
  String get monthOctober => 'October';

  @override
  String get monthNovember => 'November';

  @override
  String get monthDecember => 'December';

  @override
  String get netSalary => 'Net Salary';

  @override
  String get insuranceDeduct => 'Insurance Deduction';

  @override
  String get taxDeduct => 'Tax Deduction';

  @override
  String get totalSalary => 'Total Salary';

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
  String get startFirstPeriod => 'Start of first period';

  @override
  String get startSecondPeriod => 'Start of second period';

  @override
  String get breakFirstPeriod => 'First period break';

  @override
  String get breakSecondPeriod => 'Second period break';

  @override
  String get endFirstPeriod => 'End of first period';

  @override
  String get endSecondPeriod => 'End of second period';

  @override
  String get wazenSystemDesc =>
      'An intelligent system aimed at facilitating and organizing personnel operations in companies, to manage attendance and leave, vacations, salaries, and personal files.';

  @override
  String get contactUsCreateTicket => 'Contact Us / Create Ticket';

  @override
  String get followSocialMedia => 'Follow Our Social Media';

  @override
  String get sendEmailToUs => 'Contact us on our Official Email';

  @override
  String get forgetText =>
      'If you have forgotten your password, you can request a new one below. Simply enter your email address to receive a one-time verification code.';

  @override
  String get faq => 'FAQ';

  @override
  String get sr => 'SAR';

  @override
  String get settingProfile => 'Profile';

  @override
  String get personalInfo => 'My Personal Information';

  @override
  String get personalTitle => '(Name, Email, Phone Number, Job...)';

  @override
  String get security => 'Privacy & Security';

  @override
  String get securityTitle => 'Change Password, Privacy Policy';

  @override
  String get favourite => 'Preferences';

  @override
  String get appLanguage => 'Language';

  @override
  String get languageTitle => 'App Display Language';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get darkTitle => 'Enable or Disable Dark Mode';

  @override
  String get notification => 'Notifications';

  @override
  String get notificationTitle => 'Enable or Disable App Alerts';

  @override
  String get support => 'Help & Support';

  @override
  String get commonTitle => 'Most Frequently Asked Questions in the App';

  @override
  String get contact => 'Contact Us / Submit a Ticket';

  @override
  String get contactTitle => 'Report an Issue Directly to the Support Team';

  @override
  String get logOut => 'Log Out';

  @override
  String get noFaq => 'No FAQs available';

  @override
  String get main => 'Home';

  @override
  String get reports => 'Reports';

  @override
  String get request => 'Requests';

  @override
  String get more => 'More';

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
  String get generalAlert => 'Add Event ';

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
  String get employmentType => 'Work Hours';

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
  String get employeesCount => 'Employees';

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
