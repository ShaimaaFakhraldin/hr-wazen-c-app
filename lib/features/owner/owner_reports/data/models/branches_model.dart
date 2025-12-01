import 'package:freezed_annotation/freezed_annotation.dart';

part 'branches_model.freezed.dart';

part 'branches_model.g.dart';

@freezed
abstract class BranchesModel with _$BranchesModel {
  const factory BranchesModel({
    @JsonKey(name: 'name') @Default('') String name,
    @JsonKey(name: 'account_no') @Default(0) int accountNo,
  }) = _BranchesModel;

  factory BranchesModel.fromJson(Map<String, Object?> json) =>
      _$BranchesModelFromJson(json);
}
