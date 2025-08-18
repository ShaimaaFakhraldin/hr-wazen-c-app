import 'package:hr_wazen/features/profile_data/data/model/profile_model.dart';

class ProfileData
{
static Future<ProfileModel> getProfileData() async{
  await Future.delayed(const Duration(seconds: 1));
  return const ProfileModel(
    id: '2',
    name: 'حسام محمد عبد العزيز ',
    jobTitle: "مصمم تجربة المستخدم",
    email: "Hossam@wazen.sa",
    phone: "+93123135",
    nationality: "سعودي",
    nationalId: "624086565556"

  );
}
}