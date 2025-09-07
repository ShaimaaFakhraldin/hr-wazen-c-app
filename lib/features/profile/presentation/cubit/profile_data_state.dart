import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/profile/data/model/profile_model.dart';

part 'profile_data_state.freezed.dart';

@freezed
class ProfileDataState with _$ProfileDataState {
  const factory ProfileDataState.initial() = _Initial;
  const factory ProfileDataState.loading() = _Loading;
  const factory ProfileDataState.loadProfileData(ProfileModel profileModel) =
      _LoadProfileData;
  const factory ProfileDataState.error(String message) = _Error;
}
