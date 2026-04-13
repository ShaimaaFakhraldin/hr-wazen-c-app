import 'package:freezed_annotation/freezed_annotation.dart';

part 'set_attendence_form.freezed.dart';

part 'set_attendence_form.g.dart';

@freezed
abstract class SetAttendenceForm with _$SetAttendenceForm {
  const factory SetAttendenceForm({
    String? date,
    String? time,
    String? deviceIp,
    String? longitude,
    String? latitude,
    String? lang,
  }) = _SetAttendenceForm;

  factory SetAttendenceForm.fromJson(Map<String, dynamic> json) =>
      _$SetAttendenceFormFromJson(json);
}
