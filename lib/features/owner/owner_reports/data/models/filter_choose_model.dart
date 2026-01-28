import 'package:freezed_annotation/freezed_annotation.dart';

part 'filter_choose_model.freezed.dart';

part 'filter_choose_model.g.dart';

@freezed
abstract class FilterChooseModel with _$FilterChooseModel {
  const factory FilterChooseModel({
    @JsonKey(name: 'label') required String label,
    @JsonKey(name: 'id') required int? id,
    @JsonKey(name: 'isSelected') @Default(false) bool isSelected,
  }) = _FilterChooseModel;

  factory FilterChooseModel.fromJson(Map<String, Object?> json) =>
      _$FilterChooseModelFromJson(json);
}
