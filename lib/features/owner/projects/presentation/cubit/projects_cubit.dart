import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'projects_state.dart';
part 'projects_cubit.freezed.dart';
@injectable
class ProjectsCubit extends Cubit<ProjectsState> {
  ProjectsCubit() : super(const ProjectsState.initial());

  void changeTab(int index) {
    emit(state.copyWith(selectedIndex: index));
  }

  void setLoading(bool value) {
    emit(state.copyWith(isLoading: value));
  }
}
