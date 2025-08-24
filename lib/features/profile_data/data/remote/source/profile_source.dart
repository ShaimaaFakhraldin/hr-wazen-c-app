import 'package:hr_wazen/features/profile_data/data/model/employee_data_entity.dart';

abstract class ProfileSource {
  Future<EmployeeDataEntity> getProfileData();
}