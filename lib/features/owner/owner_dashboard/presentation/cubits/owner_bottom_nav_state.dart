part of 'owner_bottom_nav_cubit.dart';

@freezed
sealed class OwnerBottomNavState with _$OwnerBottomNavState {
  const factory OwnerBottomNavState.initial() = _Initial;
  const factory OwnerBottomNavState.pageChanged({required int index}) = _PageChanged;
}
