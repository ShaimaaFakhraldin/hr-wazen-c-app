import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:injectable/injectable.dart';
@injectable
class OwnerTimelineCubit extends Cubit<OwnerTimelineState> {
  OwnerTimelineCubit() : super(const OwnerTimelineState());

  void changeTab(int index) {
    emit(state.copyWith(selectedIndex: index));
  }

  void setLoading(bool value) {
    emit(state.copyWith(isLoading: value));
  }
}
