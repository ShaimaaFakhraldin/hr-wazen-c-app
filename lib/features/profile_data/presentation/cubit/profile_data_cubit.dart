import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/profile_data/domain/use_cases/get_profile_data_use_case.dart';
import 'package:hr_wazen/features/profile_data/presentation/cubit/profile_data_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProfileDataCubit extends Cubit<ProfileDataState> {
  ProfileDataCubit(this.getProfileDataUseCase)
    : super(const ProfileDataState.initial());

  final ImagePicker _picker = ImagePicker();
  final GetProfileDataUseCase getProfileDataUseCase;


  Future<void> getProfileData() async {
    emit(const ProfileDataState.loading());
  try{
    final response = await getProfileDataUseCase.execute();
    response.fold(
          (failure) {
        emit(ProfileDataState.error(failure.message!));
      },
          (profile) {
        emit(ProfileDataState.loadProfileData(profile));
      },
    );
  }catch(e){
    emit(ProfileDataState.error(e.toString()));
  }
  }

  // Future<void> getProfileData() async {
  //   emit(const ProfileDataState.loading());
  //   try {
  //     final profileDetails = await ProfileData.getProfileData();
  //     emit(ProfileDataState.loadProfileData(profileDetails));
  //   } catch (e) {
  //     print('Error Getting profile Data');
  //   }
  // }

  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);

    state.maybeWhen(
      loadProfileData: (profile) {
        if (pickedFile != null) {
          final updated = profile.copyWith(
            data: profile.data?.copyWith(
              employeeImage: pickedFile.path,
            ),
          );
          emit(ProfileDataState.loadProfileData(updated));
        }
      },
      orElse: () {},
    );
  }


}
