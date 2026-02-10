import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/settings/domain/use_cases/sign_out_use_case.dart';
import 'package:hr_wazen/features/settings/domain/use_cases/un_register_push_notifications_use_case.dart';
import 'package:hr_wazen/features/settings/presentation/cubits/setting_state.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';

@injectable
class SettingCubit extends Cubit<SettingState> {
  SettingCubit(
    this.localStorage,
    this.packageInfo,
    this.deviceInfoService,
    this.signOutUseCase,
    this.unRegisterPushNotificationsUseCase,
  ) : super(const SettingState.initial());

  final LocalStorage localStorage;
  final PackageInfo packageInfo;
  final DeviceInfoService deviceInfoService;
  final SignOutUseCase signOutUseCase;
  bool isNotificationsEnabled = false;
  bool allowToggle = false;
  final UnRegisterPushNotificationsUseCase unRegisterPushNotificationsUseCase;

  // Future<void> logout() async {
  //   emit(const SettingState.loading());
  //   final role = await localStorage.get(StorageKeys.userRole);
  //   final response = await signOutUseCase.execute(role!);
  //   response.fold((failure) => emit(SettingState.logoutError(failure)), (
  //     _,
  //   ) async {
  //     await localStorage.logout();
  //     emit(const SettingState.navigateToSplash());
  //   });
  // }


  Future<void> logout() async {
    emit(const SettingState.loading());
    try {
      final role = await localStorage.get(StorageKeys.userRole);
      // If role is null, skip the API call and just clear local
      if (role != null) {
        await signOutUseCase.execute(role);
      }

      // Clear everything from storage (Token, User JSON, Role, etc.)
      await localStorage.logout();

      emit(const SettingState.navigateToSplash());
    } catch (e) {
      emit(SettingState.logoutError(AppExceptions(message: e.toString())));
    }
  }

  // ================= LOAD PERMISSIONS =================

  Future<void> allowToggleEnabled() async {
    final value = await localStorage.get(StorageKeys.allowToggle);
    allowToggle = value == 'true';
    emit(SettingState.allowToggle(allowToggle));

  }
  // ================= SWITCH ROLE =================



  // Future<void> allowToggleEnabled() async {
  //   final isEnabled = await localStorage.get(
  //     StorageKeys.allowToggle,
  //   );
  //   allowToggle = isEnabled == null || isEnabled == 'true';
  //   emit(SettingState.allowToggle(allowToggle));
  // }
  //
  // Future<void> saveToggleEnabled(bool isEnabled) async {
  //   allowToggle = isEnabled;
  //   await localStorage.save(
  //     StorageKeys.allowToggle,
  //     '$isEnabled',
  //   );
  //   emit(SettingState.saveIsToggleEnabled(allowToggle));
  // }
  Future<void> loadIsNotificationsEnabled() async {
    final isEnabled = await localStorage.get(
      StorageKeys.isNotificationsEnabled,
    );
    isNotificationsEnabled = isEnabled == null || isEnabled == 'true';
    emit(SettingState.saveIsNotificationsEnabled(isNotificationsEnabled));
  }

  Future<void> saveIsNotificationsEnabled(bool isEnabled) async {
    isNotificationsEnabled = isEnabled;
    await localStorage.save(
      StorageKeys.isNotificationsEnabled,
      '$isEnabled',
    );
    emit(SettingState.saveIsNotificationsEnabled(isNotificationsEnabled));
  }

  Future<String> _getDeviceToken() async {
    // TODO: Replace with actual Firebase messaging logic
    return 'fetchPushNotificationToken()';
  }

  @override
  void emit(SettingState state) {
    if (isClosed) return;
    super.emit(state);
  }
}
