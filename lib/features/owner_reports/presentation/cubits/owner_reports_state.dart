import 'package:freezed_annotation/freezed_annotation.dart';

part  'owner_reports_state.freezed.dart';

@freezed
class OwnerReportsState with _$OwnerReportsState {
  const factory OwnerReportsState.initial() = _Initial;
}
