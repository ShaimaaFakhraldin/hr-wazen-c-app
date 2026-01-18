import 'dart:io';

import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/profile/data/model/employee_data_entity.dart';
import 'package:hr_wazen/features/profile/data/model/owner_data_info.dart';

abstract class ProfileSource {
  Future<EmployeeDataEntity> getProfileData();
  Future<OwnerDataInfo> getOwnerProfileData();
  Future<GeneralApiResponseEntity> updateEmployeeImage(File photo);
}
