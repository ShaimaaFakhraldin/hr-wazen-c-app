import 'package:freezed_annotation/freezed_annotation.dart';

part 'assigned_users_model.freezed.dart';

part 'assigned_users_model.g.dart';

@freezed
abstract class AssignedUsersModel with _$AssignedUsersModel {
  const factory AssignedUsersModel({
    dynamic id,
   @Default('') String username,
    @Default('') String  email,
    @JsonKey(name: 'first_name') @Default('') String firstName,
    @JsonKey(name: 'last_name') @Default('') String lastName,
    String? avatar,
    @JsonKey(name: 'employee_id') int? employeeId,
    @JsonKey(name: 'user_type') @Default('') String userType,
    @JsonKey(name: 'commentsCount')  int? commentsCount,


  }) = _AssignedUsersModel;

  factory AssignedUsersModel.fromJson(Map<String, dynamic> json) =>
      _$AssignedUsersModelFromJson(json);
}
