import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/dashboard/presentation/cubits/bottom_nav_cubit.dart';
import 'package:hr_wazen/features/dashboard/presentation/widgets/home_bottom_nav.dart';
import 'package:hr_wazen/features/employees/presentation/screens/employee_screen.dart';
import 'package:hr_wazen/features/notification/presentation/cubits/notification_cubit.dart';
import 'package:hr_wazen/features/owner_reports/presentation/screens/owner_report_screen.dart';
import 'package:hr_wazen/features/reports/presentation/screens/reports_scene.dart';
import 'package:hr_wazen/features/requests/requests.dart';
import 'package:hr_wazen/features/settings/settings.dart';
import 'package:hr_wazen/features/tasks/presentation/screens/tasks_screen.dart';
import 'package:hr_wazen/features/timeline/presentation/screens/timeline_screen.dart';

@RoutePage()
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, this.isFromLogin = false});

  final bool isFromLogin;

  @override
  State<DashboardScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<DashboardScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (widget.isFromLogin) {
      context.read<AttendanceCubit>().getAttendSummary(false);
      context.read<AttendanceCubit>().loadCurrentUserModel();
      context.read<AttendanceCubit>().getCurrentLocation();
     // context.read<NotificationCubit>().loadNotificationList();
      context.read<NotificationCubit>().initializeNotifications();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomNavCubit = context.read<BottomNavCubit>();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.lightPrimary,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light,
      ),
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) return;
          if (bottomNavCubit.currentPage != 0) {
            bottomNavCubit.changePage(page: 0);
            return;
          }
          SystemNavigator.pop();
        },
        child: Scaffold(
          bottomNavigationBar: const HomeBottomNav(),
          body: PageView(
            physics: const NeverScrollableScrollPhysics(),
            controller: bottomNavCubit.pageController,
            onPageChanged: (value) {
              bottomNavCubit.onPageChanged(page: value);
            },
            children: const [
              TimelineScreen(),
              TasksScreen(),
              EmployeeScreen(),
              //ReportsScreen(),
             // RequestsScreen(),
              OwnerReportScreen(),
              SettingScreen(),
            ],
          ),
        ),
      ),
    );
  }
}
