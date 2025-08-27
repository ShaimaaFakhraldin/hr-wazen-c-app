import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/profile_data/domain/use_cases/edit_employee_image_use_case.dart';
import 'package:hr_wazen/features/profile_data/domain/use_cases/get_profile_data_use_case.dart';
import 'package:hr_wazen/features/profile_data/presentation/cubit/profile_data_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProfileDataCubit extends Cubit<ProfileDataState> {
  ProfileDataCubit(this.getProfileDataUseCase, this.editEmployeeImageUseCase)
    : super(const ProfileDataState.initial());

  final ImagePicker _picker = ImagePicker();
  final GetProfileDataUseCase getProfileDataUseCase;
  final EditEmployeeImageUseCase editEmployeeImageUseCase;
  String? localAvatarPath;

  Future<void> getProfileData(bool isLoading) async {
    emit( ProfileDataState.loading(isLoading));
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

    if (pickedFile != null) {
      final file = File(pickedFile.path);
      // state.maybeWhen(
      //   loadProfileData: (profile) {
      //     final updated = profile.copyWith(
      //       data: profile.data?.copyWith(image: pickedFile.path),
      //     );
      //    // emit(ProfileDataState.loadProfileData(updated));
      //   },
      //   orElse: () {},
      // );
      await updateImage(file);
    }
  }



  Future<void> updateImage(File file) async {
    emit(const ProfileDataState.imageUpdateLoading());
    try {
       localAvatarPath = file.path;
      final response = await editEmployeeImageUseCase.execute(file);
      response.fold(
            (failure) => emit(ProfileDataState.error(failure.message!)),
            (success) async {
              localAvatarPath = null;
              emit(ProfileDataState.imageUpdated(success.messages!));
              await getProfileData(true);
            }
      );
    } catch (e) {
      emit(ProfileDataState.error(e.toString()));
    }
  }
}

