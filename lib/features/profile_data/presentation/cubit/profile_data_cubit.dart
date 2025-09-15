import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/profile_data/data/model/employee_data_entity.dart';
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
  EmployeeDataEntity? profile;
  String? localAvatarPath;

  Future<void> getProfileData(bool isLoading) async {
    if (isLoading) {
      emit(const ProfileDataState.loading(true));
    }
  try{
    final response = await getProfileDataUseCase.execute();
    response.fold(
          (failure) {
        emit(ProfileDataState.error(failure.message!));
      },
          (success) {
            profile=success;
        emit(ProfileDataState.loadProfileData(success));
      },
    );
  }catch(e){
    emit(ProfileDataState.error(e.toString()));
  }
  }

  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);

    if (pickedFile != null) {
      final file = File(pickedFile.path);
     // localAvatarPath = file.path; // show immediately
    //  emit(const ProfileDataState.imageUpdateLoading());
      await updateImage(file);
    }

  }



  Future<void> updateImage(File file) async {
    emit(const ProfileDataState.imageUpdateLoading());
    try {
       localAvatarPath = file.path;
      final response = await editEmployeeImageUseCase.execute(file);
      response.fold(
            (failure)  async {emit(ProfileDataState.error(failure.message!));
            localAvatarPath = null;
            //await getProfileData(false);
            },
            (success) async {
              emit(ProfileDataState.imageUpdated(success.message!));
              await getProfileData(false);
              localAvatarPath = null;
            }
      );
    } catch (e) {
      localAvatarPath = null;
      emit(ProfileDataState.error(e.toString()));
    }
  }

}

