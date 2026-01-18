import 'dart:io';

import 'package:dio/src/multipart_file.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/profile/data/model/employee_data_entity.dart';
import 'package:hr_wazen/features/profile/data/model/owner_data_info.dart';
import 'package:hr_wazen/features/profile/data/remote/services/profile_service.dart';
import 'package:hr_wazen/features/profile/data/remote/source/profile_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileSource)
class ProfileSourceImpl implements ProfileSource {
  ProfileSourceImpl(this._profileService);

  final ProfileService _profileService;
  @override
  Future<EmployeeDataEntity> getProfileData() {
    return _profileService.getProfileData();
  }

  @override
  Future<GeneralApiResponseEntity> updateEmployeeImage(File photo) {
    return _profileService.updateEmployeeImage(photo);
  }

  @override
  Future<OwnerDataInfo> getOwnerProfileData() {
    return _profileService.getOwnerProfileData();
  }
}
