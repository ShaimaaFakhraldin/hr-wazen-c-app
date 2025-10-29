import 'package:freezed_annotation/freezed_annotation.dart';

part  'owner_reports_state.freezed.dart';

@freezed
class OwnerReportsState with _$OwnerReportsState {
  const factory OwnerReportsState({
    @Default(0) int selectedIndex,
    @Default(false) bool isLoading,
  }) = _OwnerReportsState;
}
