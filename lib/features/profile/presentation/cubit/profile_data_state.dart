import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/profile/data/model/employee_data_entity.dart';
import 'package:hr_wazen/features/profile/data/model/owner_data_info.dart';

part  'profile_data_state.freezed.dart';

@freezed
sealed class ProfileDataState with _$ProfileDataState {
  const factory ProfileDataState.initial() = _Initial;
  const factory ProfileDataState.loading(bool isLoading) = _Loading;
  const factory ProfileDataState.loadProfileData(EmployeeDataEntity profileModel) = _LoadProfileData;
  const factory ProfileDataState.loadOwnerProfileData(OwnerDataInfo ownerInfo) = _LoadOwnerProfileData;
  const factory ProfileDataState.error(String message) = _Error;
  const factory ProfileDataState.imageUpdated(String message) = _ImageUpdated;
  const factory ProfileDataState.imageUpdateLoading() = _ImageUpdateLoading;

}
