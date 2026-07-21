import 'package:bot_toast/bot_toast.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/l10n/arb/app_localizations.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/dashboard/presentation/cubits/bottom_nav_cubit.dart';
import 'package:hr_wazen/features/language/language.dart';
import 'package:hr_wazen/features/login/presentation/cubits/login_cubit.dart';
import 'package:hr_wazen/features/notification/presentation/cubits/notification_cubit.dart';
import 'package:hr_wazen/features/owner/employees/employees.dart';
import 'package:hr_wazen/features/owner/owner_dashboard/presentation/cubits/owner_bottom_nav_cubit.dart';
import 'package:hr_wazen/features/owner/owner_notification/presentation/cubits/owner_notification_cubit.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/cubits/owner_credit_cubit.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/cubits/owner_reports_cubit.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:hr_wazen/features/owner/projects/presentation/cubit/projects_cubit.dart';
import 'package:hr_wazen/features/settings/settings.dart';
import 'package:hr_wazen/features/tasks/presentation/cubits/tasks_cubit.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/biometric/biometric_cubit.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/timeline_cubit.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(
          create: (_) => getIt<ThemeCubit>()..getThemeMode(),
          lazy: false,
        ),
        BlocProvider<TasksCubit>(
          create: (_) => getIt<TasksCubit>(),
          lazy: false,
        ),
        BlocProvider<AttendanceCubit>(
          lazy: false,
          create: (_) => getIt<AttendanceCubit>()
            ..getAttendSummary(true)
            ..getCurrentAttendance()
            ..loadCurrentUserModel()
            ..getCurrentLocation(),
        ),
        BlocProvider<BiometricCubit>(
          lazy: false,
          create: (_) => getIt<BiometricCubit>()..checkBiometricEnabled(),
        ),
        BlocProvider<NotificationCubit>(
          lazy: false,
          create: (_) => getIt<NotificationCubit>()
            ..initializeNotifications()
            ..loadNotificationList(),
        ),
        // Note: intentionally does NOT call initializeNotifications() here —
        // that registers its own FirebaseMessaging.onMessage listener, and
        // NotificationCubit above already registers one app-wide. Calling it
        // on both cubits would fire two local-notification popups per push.
        BlocProvider<OwnerNotificationCubit>(
          lazy: false,
          create: (_) => getIt<OwnerNotificationCubit>()
            ..loadNotificationList(),
        ),
        BlocProvider<SettingCubit>(
          lazy: false,
          create: (_) => getIt<SettingCubit>()..loadIsNotificationsEnabled()
                        //..allowToggleEnabled()
          ,
        ),
        BlocProvider(
          create: (_) => getIt<LanguageCubit>()..loadLanguage(context: context),
        ),
        BlocProvider<BottomNavCubit>(
          create: (context) => getIt.get<BottomNavCubit>(),
        ),
        BlocProvider<OwnerBottomNavCubit>(
          create: (context) => getIt.get<OwnerBottomNavCubit>(),
        ),
        // BlocProvider<ProjectsCubit>(
        //   create: (context) => getIt.get<ProjectsCubit>(),
        //),
        BlocProvider<TimelineCubit>(
          create: (context) => getIt.get<TimelineCubit>(),
        ),
        BlocProvider<ProjectsCubit>(
          lazy: false,
          create: (_) => getIt<ProjectsCubit>()
            ..getTasksSummary(true)
            ..getOwnerTasks()
            ..getTasksCount()
        ),
        BlocProvider<OwnerTimelineCubit>(
            lazy: false,
            create: (_) => getIt<OwnerTimelineCubit>()
              ..getOwnerDashboardSummary(true)
              ..getActiveClosedProjects()

        ),
        BlocProvider<OwnerCreditCubit>(
          create: (context) => getIt.get<OwnerCreditCubit>()
          ..getFinancialTable(true),
        ),
        BlocProvider<OwnerReportsCubit>(
          create: (context) => getIt.get<OwnerReportsCubit>()
            ..loadSavedReportFilters(),
        ),
        BlocProvider<EmployeeCubit>(
          create: (context) => getIt.get<EmployeeCubit>(),
        ),
        BlocProvider<LoginCubit>(
          create: (_) => getIt<LoginCubit>(),
        ),
      ],
      child: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return BlocBuilder<LanguageCubit, LanguageState>(
              builder: (context, state) {
                return MaterialApp.router(
                  locale: context.read<LanguageCubit>().appLanguage,
                  builder: (context, child) {
                    return DevicePreview.appBuilder(
                      context,
                      BotToastInit()(context, child),
                    );
                  },
                  theme: lightTheme(),
                  darkTheme: darkTheme(),
                  themeMode: themeMode,
                  debugShowCheckedModeBanner: false,
                  supportedLocales: AppLocalizations.supportedLocales,
                  localizationsDelegates: const [
                    ...AppLocalizations.localizationsDelegates,
                  ],
                  routerConfig: getIt<AppRouter>().config(),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
