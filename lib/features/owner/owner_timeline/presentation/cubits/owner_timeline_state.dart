import 'package:freezed_annotation/freezed_annotation.dart';

part 'owner_timeline_state.freezed.dart';


@freezed
class OwnerTimelineState with _$OwnerTimelineState {
  const factory OwnerTimelineState({
    @Default(0) int selectedIndex,
    @Default(false) bool isLoading,
  }) = _OwnerTimelineState;
}