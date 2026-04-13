part of 'permission_cubit.dart';

@freezed
sealed class PermissionState with _$PermissionState {
  const factory PermissionState.initial() = _Initial;
  const factory PermissionState.loading() = _Loading;
  const factory PermissionState.setPermissionRequest(
      PermissionResponse permissionResponse) = _SetPermissionRequest;
  const factory PermissionState.errorResponse(
      String message) = _ErrorResponse;

}
