import 'package:freezed_annotation/freezed_annotation.dart';

part 'bottom_nav_state.freezed.dart';

@freezed
class BottomNavState with _$BottomNavState {
  const factory BottomNavState.initial() = _Initial;

  const factory BottomNavState.pageChanged({required int index}) = _PageChanged;
}
