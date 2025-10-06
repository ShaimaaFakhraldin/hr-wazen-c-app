import 'dart:io';

import 'package:dio/dio.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/profile_data/data/model/employee_data_entity.dart';

abstract class ProfileSource {
  Future<EmployeeDataEntity> getProfileData();
  Future<GeneralApiResponseEntity> updateEmployeeImage(File photo);
}