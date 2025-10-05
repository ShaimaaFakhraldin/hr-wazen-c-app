import 'dart:io';

import 'package:dio/dio.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/profile_data/data/model/employee_data_entity.dart';
import 'package:hr_wazen/features/profile_data/data/remote/endpoints/employee_data_endpoint.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'profile_service.g.dart';

@RestApi()
@injectable
abstract class ProfileService {
  @factoryMethod
  factory ProfileService(Dio dio) = _ProfileService;

  @GET(EmployeeDataEndPoint.getEmployeeInfo)
  Future<EmployeeDataEntity> getProfileData();

  @MultiPart()
  @POST(EmployeeDataEndPoint.updateEmployeeImage)
  Future<GeneralApiResponseEntity> updateEmployeeImage(
      @Part(name: "photo") File file);

}
