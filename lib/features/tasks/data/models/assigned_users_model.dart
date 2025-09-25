import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/shared/avatar/avatar_model.dart';

part 'assigned_users_model.freezed.dart';

part 'assigned_users_model.g.dart';

@freezed
abstract class AssignedUsersModel with _$AssignedUsersModel {
  const factory AssignedUsersModel({
    @JsonKey(name: 'id') @Default('') String id,
    @JsonKey(name: 'name') @Default('') String name,
    @JsonKey(name: 'imageUrl') @Default('') String imageUrl,
    @JsonKey(name: 'backgroundColor') @Default('') String backgroundColor,
  }) = _AssignedUsersModel;

  factory AssignedUsersModel.fromJson(Map<String, Object?> json) =>
      _$AssignedUsersModelFromJson(json);

  static List<AvatarModel> convertUsersToAvatars(
    List<AssignedUsersModel> users,
  ) {
    return users
        .map(
          (user) => AvatarModel(
            id: user.id,
            name: user.name,
            imageUrl: user.imageUrl,
            backgroundColor: colorFromHex(user.backgroundColor),
          ),
        )
        .toList();
  }
}
