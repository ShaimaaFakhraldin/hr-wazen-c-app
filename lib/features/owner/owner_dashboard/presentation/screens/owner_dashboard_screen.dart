import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/notification/presentation/cubits/notification_cubit.dart';
import 'package:hr_wazen/features/owner/employees/presentation/screens/employee_screen.dart';
import 'package:hr_wazen/features/owner/owner_dashboard/owner_dashboard.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/screens/owner_report_screen.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/screens/owner_timeline_screen.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/general_alert.dart';
import 'package:hr_wazen/features/owner/projects/presentation/cubit/projects_cubit.dart';
import 'package:hr_wazen/features/owner/projects/presentation/screens/projects_screen.dart';
import 'package:hr_wazen/features/settings/settings.dart';

@RoutePage()
class OwnerDashboardScreen extends StatefulWidget {
  const OwnerDashboardScreen({super.key, this.isFromLogin = false});

  final bool isFromLogin;

  @override
  State<OwnerDashboardScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<OwnerDashboardScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (widget.isFromLogin) {
      context.read<ProjectsCubit>().getTasksSummary(false);
      context.read<AttendanceCubit>().loadCurrentUserModel();
      context.read<AttendanceCubit>().getCurrentLocation();
      // context.read<NotificationCubit>().loadNotificationList();
      //context.read<NotificationCubit>().initializeNotifications();
      context.read<OwnerTimelineCubit>().getOwnerDashboardSummary(false);

    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomNavCubit = context.read<OwnerBottomNavCubit>();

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
          bottomNavigationBar: const OwnerHomeBottomNav(),
          body: PageView(
            physics: const NeverScrollableScrollPhysics(),
            controller: bottomNavCubit.pageController,
            onPageChanged: (value) {
              bottomNavCubit.onPageChanged(page: value);
            },
            children: const [
              OwnerTimelineScreen(),
              ProjectsScreen(),
              OwnerReportScreen(),
              EmployeeScreen(),
              SettingScreen(),
            ],
          ),
        ),
      ),
    );
  }

}
