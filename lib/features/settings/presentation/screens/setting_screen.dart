import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/dashboard/presentation/cubits/bottom_nav_cubit.dart';
import 'package:hr_wazen/features/language/presentation/widgets/language_widget.dart';
import 'package:hr_wazen/features/owner/owner_dashboard/owner_dashboard.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/cubits/owner_reports_cubit.dart';
import 'package:hr_wazen/features/settings/settings.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/biometric/biometric_cubit.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/biometric/biometric_state.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/flutter_advanced_switch.dart';
import 'package:hr_wazen/shared/project/directional_svg.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/shared.dart';

part 'setting_content.dart';

@RoutePage()
class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<SettingCubit, SettingState>(
          listener: (context, state) {
            state.whenOrNull(
              loading: () {
                DialogLoading.showLoading(context: context);
              },
              navigateToSplash: () {
                DialogLoading.hideLoading();

                print('ENTERChANGEPAGE');
                final user=context.read<AttendanceCubit>().userModel;
                if (user.role == 'employee') {
                  final employeeNav = context.read<BottomNavCubit>();
                  if (employeeNav.pageController.hasClients) {
                    employeeNav.changePage(page: 0);
                  }
                } else {
                  final ownerNav = context.read<OwnerBottomNavCubit>();
                  if (ownerNav.pageController.hasClients) {
                    ownerNav.changePage(page: 0);
                  }
                }
                context.read<AttendanceCubit>().reset();
                context.read<OwnerReportsCubit>().clearSavedReportFilters();
                context.router.pushAndPopUntil(
                  const SplashRoute(),
                  predicate: (route) => false,
                );
              },
              unRegisterPushError: (AppExceptions error) {
                DialogLoading.hideLoading();
              },
                switchLoading: () {
                  DialogLoading.showLoading(context: context);
                },
              success: (data) async {
                DialogLoading.hideLoading();
                if (data.loginType == 'owner') {
                  await context.read<AttendanceCubit>().loadCurrentUserModel();
                  context.router.replace(OwnerDashboardRoute(isFromLogin: true));
                  context.read<OwnerBottomNavCubit>().changePage(page: 0);
                } else {
                  await context.read<AttendanceCubit>().loadCurrentUserModel();
                  context.router.replace(DashboardRoute(isFromLogin: true));
                  context.read<BottomNavCubit>().changePage(page: 0);

                }
              },
              switchRoleError: (message) {
                DialogLoading.hideLoading();
                context.errorToast(
                  message: message.message ?? context.l10n.unexpectedError,
                );
              }
            );
          },
        ),
        BlocListener<BiometricCubit, BiometricState>(
          listener: (context, state) {
            state.whenOrNull(
              changeEnabledBiometrics: (bool isEnabledBiometrics) {
                if (isEnabledBiometrics) {
                  context.infoToast(
                    message: context.l10n.successfullyEnableBiometric,
                  );
                } else {
                  context.infoToast(
                    message: context.l10n.successfullyDisableBiometric,
                  );
                }
              },
              errorBiometricAuth: (AppExceptions error) {
                context.errorToast(
                  message: error.message ?? context.l10n.someErrorOccurred,
                );
              },
              errorNotEnableFromDevice: () {
                HelperDialog.openSettingAlert(context);
              },
              errorInvalid: () {
                context.errorToast(message: context.l10n.invalid);
              },
              errorNotEnabled: () {
                context.errorToast(
                  message: context.l10n.biometricsNotEnableFromSetting,
                );
              },
            );
          },
        ),
      ],
      child: const _SettingContent(),
    );
  }
}
