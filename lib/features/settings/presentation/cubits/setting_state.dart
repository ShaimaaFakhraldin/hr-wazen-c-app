import 'package:hr_wazen/core/data/enums/loading_list_type.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/login/data/models/login_model.dart';

part 'setting_state.freezed.dart';

@freezed
abstract class SettingState with _$SettingState {
  const factory SettingState.initial() = _Initial;

  const factory SettingState.logout() = _logout;

  const factory SettingState.loading() = _Loading;

  const factory SettingState.navigateToSplash() = _NavigateToSplash;

  const factory SettingState.saveIsNotificationsEnabled(
    bool isNotificationsEnabled,
  ) = _SaveIsNotificationsEnabled;

  const factory SettingState.unRegisterPushError(AppExceptions error) =
      _UnRegisterPushError;

  const factory SettingState.logoutError(AppExceptions error) = _LogoutError;

  const factory SettingState.allowToggle(bool isAllowed) = _AllowToggle;

  const factory SettingState.roleLoaded(UserRole role) = _RoleLoaded;

  const factory SettingState.roleSwitched(UserRole role) = _RoleSwitched;

  const factory SettingState.switchRoleError(AppExceptions error) =
  _SwitchRoleError;
  const factory SettingState.success({
    required LoginModel data
  }) = _Success;
  const factory SettingState.switchLoading() = _SwitchLoading;



}
