part of 'projects_cubit.dart';

@freezed
class ProjectsState with _$ProjectsState {
  const factory ProjectsState.initial({
    @Default(0) int selectedIndex,
    @Default(false) bool isLoading,
}) = _Initial;

}
