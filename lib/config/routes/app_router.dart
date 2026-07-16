import 'package:auto_route/auto_route.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/features/add_project/presentation/screens/add_project_screen.dart';
import 'package:hr_wazen/features/chang_password/presentation/screens/change_password_screen.dart';
import 'package:hr_wazen/features/contact/presentation/screens/contact_screen.dart';
import 'package:hr_wazen/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:hr_wazen/features/events/presentation/screens/events_screen.dart';
import 'package:hr_wazen/features/language/language.dart';
import 'package:hr_wazen/features/login/presentation/screens/forget_password_screen.dart';
import 'package:hr_wazen/features/login/presentation/screens/login_scene.dart';
import 'package:hr_wazen/features/notification/presentation/screens/notification_screen.dart';
import 'package:hr_wazen/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:hr_wazen/features/owner/add_tasks/presentation/screens/add_task_screen.dart';
import 'package:hr_wazen/features/owner/companies/presentation/screens/company_screen.dart';
import 'package:hr_wazen/features/owner/employees/presentation/screens/employee_details_screen.dart';
import 'package:hr_wazen/features/owner/employees/presentation/screens/employee_screen.dart';
import 'package:hr_wazen/features/owner/owner_dashboard/presentation/screens/owner_dashboard_screen.dart';
import 'package:hr_wazen/features/owner/owner_notification/presentation/screens/owner_notification_screen.dart';
import 'package:hr_wazen/features/owner/owner_reports/domain/enum/enum_reports_screens.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/screens/anther_reports_screen.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/screens/general_reports_screen.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/screens/owner_report_screen.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/active_closed_projects_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/screens/owner_timeline_screen.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/general_alert.dart';
import 'package:hr_wazen/features/owner/projects/presentation/screens/projects_screen.dart';
import 'package:hr_wazen/features/owner/projects/presentation/widgets/project_details.dart';
import 'package:hr_wazen/features/owner/projects/presentation/widgets/task_details_widgets.dart';
import 'package:hr_wazen/features/owner/projects/presentation/widgets/task_test.dart';
import 'package:hr_wazen/features/permission/presentation/screens/permission_screen.dart';
import 'package:hr_wazen/features/profile/presentation/screens/owner_profile_data_screen.dart';
import 'package:hr_wazen/features/profile/presentation/screens/profile_data_screen.dart';
import 'package:hr_wazen/features/reports/presentation/screens/reports_scene.dart';
import 'package:hr_wazen/features/reports_details/presentation/screen/attendance/attendance_report_details_screen.dart';
import 'package:hr_wazen/features/reports_details/presentation/screen/financial/financial_details_screen.dart';
import 'package:hr_wazen/features/reports_details/presentation/screen/holidays/holidays_details_screen.dart';
import 'package:hr_wazen/features/reports_details/presentation/screen/over_time/over_time_details_screen.dart';
import 'package:hr_wazen/features/reports_details/presentation/screen/permission/permission_details_screen.dart';
import 'package:hr_wazen/features/requests/presentation/screens/requests_screen.dart';
import 'package:hr_wazen/features/settings/presentation/screens/faq_screen.dart';
import 'package:hr_wazen/features/settings/presentation/screens/setting_screen.dart';
import 'package:hr_wazen/features/splash/splash.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/features/timeline/presentation/screens/timeline_screen.dart';
import 'package:hr_wazen/features/vacation_loan_request/presentation/screens/vacation_loan_screen.dart';
import 'package:hr_wazen/shared/shared.dart';
import 'package:injectable/injectable.dart';

part 'app_router.gr.dart';

@Singleton()
@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(path: RoutePaths.splash, page: SplashRoute.page, initial: true),
    AutoRoute(
      path: RoutePaths.generalReportsRoute,
      page: GeneralReportsRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.anotherReportsRoute,
      page: AnotherReportsRoute.page,
    ),
    AutoRoute(path: RoutePaths.onBoardingRoute, page: OnBoardingRoute.page),
    AutoRoute(
      path: RoutePaths.requestDetailsRoute,
      page: TaskDetailsRoute.page,
    ),
    AutoRoute(path: RoutePaths.language, page: LanguageRoute.page),
    AutoRoute(
      path: RoutePaths.reportDetails,
      page: AttendanceReportDetailsRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.reportHolidayDetails,
      page: HolidaysDetailsRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.notificationScreen,
      page: NotificationRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.ownerNotificationScreen,
      page: OwnerNotificationRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.timelineScreen,
      page: TimelineRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.reportfinanceDetails,
      page: FinancialDetailsRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.addProjectScreen,
      page: AddProjectRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.adTaskScreen,
      page: AddTaskRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.reportOverTimeDetails,
      page: OverTimeDetailsRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.reportPermissionDetails,
      page: PermissionDetailsRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.changePasswordScreen,
      page: ChangePasswordRoute.page,
    ),
    AutoRoute(path: RoutePaths.loginRoute, page: LoginRoute.page),
    AutoRoute(path: RoutePaths.profile, page: ProfileDataRoute.page),
    AutoRoute(path: RoutePaths.requests, page: RequestsRoute.page),
    AutoRoute(path: RoutePaths.permission, page: PermissionRoute.page),
    AutoRoute(
      path: RoutePaths.vacationLoan,
      page: VacationLoanRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.newEvents,
      page: EventsRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.faqData,
      page: FAQRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.contactUs,
      page: ContactRoute.page,
    ),
    AutoRoute(path: RoutePaths.homeEmployee, page: DashboardRoute.page),
    AutoRoute(path: RoutePaths.ownerHome, page: OwnerDashboardRoute.page),
    AutoRoute(
      path: RoutePaths.ownerTimeLine,
      page: OwnerTimelineRoute.page,
    ),
    AutoRoute(path: RoutePaths.reportsRoute, page: ReportsRoute.page),
    AutoRoute(path: RoutePaths.forgetPassword, page: ForgetPasswordRoute.page),
    AutoRoute(
      path: RoutePaths.employeeScreen,
      page: EmployeeRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.projectScreen,
      page: ProjectsRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.ownerReportScreen,
      page: OwnerReportRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.generalAlertScreen,
      page: GeneralAlertRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.projectDetails,
      page: ProjectDetailsRoute.page,
    ),
    AutoRoute(
      path: RoutePaths.emplyeeDetailsRoute,
      page:EmployeeDetailsRoute.page ,
    ),
    AutoRoute(
      path: RoutePaths.ownerProfile,
      page: OwnerProfileDataRoute.page,
    ),
  AutoRoute(
  path: RoutePaths.ownerCompanies,
  page: OwnerCompanyRoute.page,
  ),
    AutoRoute(
      path: RoutePaths.taskDetails,
      page: TaskDetailsWidgetRoute.page,
    ),
  ];

  @override
  late final List<AutoRouteGuard> guards = [getIt.get<AuthGuard>()];
}
