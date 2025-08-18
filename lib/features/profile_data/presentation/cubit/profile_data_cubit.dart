import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/profile_data/data/dummy/profile_data.dart';
import 'package:hr_wazen/features/profile_data/presentation/cubit/profile_data_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProfileDataCubit extends Cubit<ProfileDataState> {
  ProfileDataCubit() : super(const ProfileDataState.initial());
  final ImagePicker _picker = ImagePicker();

  Future<void> getProfileData() async {
   emit(const ProfileDataState.loading());
   try{
     final profileDetails = await ProfileData.getProfileData();
     emit(ProfileDataState.loadProfileData(profileDetails));
   }catch(e){
     print('Error Getting profile Data');
   }
  }

  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);

    state.maybeWhen(
      loadProfileData: (profile) {
        if (pickedFile != null) {
          final updated = profile.copyWith(image: pickedFile.path);
          emit(ProfileDataState.loadProfileData(updated));
        }
      },
      orElse: () {},
    );
  }



}


