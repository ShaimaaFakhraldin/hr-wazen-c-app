import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/permission/permission.dart';
import 'package:injectable/injectable.dart';

part 'permission_state.dart';
part 'permission_cubit.freezed.dart';

@injectable
class PermissionCubit extends Cubit<PermissionState> {
  PermissionCubit(
      this.setPermissionRequestUseCase
      )
      : super(const PermissionState.initial());
  final SetPermissionRequestUseCase setPermissionRequestUseCase;


  sendPermissionRequestsData(SendPermissionData sendPermissionData)
  async {
    emit(const PermissionState.loading());
    try {
      final response = await setPermissionRequestUseCase.execute(
          sendPermissionData: sendPermissionData);
      response.fold(
            (failure) {
          emit(PermissionState.errorResponse(
            failure.message ?? 'Unexpected error',
          ));
        },
            (PermissionResponse permissionResponse) {
              emit(PermissionState.setPermissionRequest(permissionResponse));
        },
      );
    } catch (e) {
      emit(PermissionState.errorResponse(
        e.toString(),
      ));
    }
  }
}
