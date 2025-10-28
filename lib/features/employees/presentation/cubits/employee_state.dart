
import 'package:freezed_annotation/freezed_annotation.dart';

part 'employee_state.freezed.dart';
@freezed
class EmployeeState with _$EmployeeState {
  const factory EmployeeState.initial() = _Initial;
}
