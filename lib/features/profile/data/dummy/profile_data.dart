import 'package:hr_wazen/features/profile/data/model/profile_model.dart';

class ProfileData {
  static ProfileModel getProfileData() {
    // Future.delayed(const Duration(seconds: 1));
    return const ProfileModel(
      id: '2',
      name: 'حسام محمد عبد العزيز ',
      jobTitle: "مصمم تجربة المستخدم",
      email: "Hossam@wazen.sa",
      phone: "+93123135",
      nationality: "سعودي",
      nationalId: "624086565556",
    );
  }
}
