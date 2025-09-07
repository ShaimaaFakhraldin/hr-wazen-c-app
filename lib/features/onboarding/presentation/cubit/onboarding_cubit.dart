import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(const OnboardingState.initial());
  void loadPages(List<Map<String, String>> pages) {
    emit(OnboardingState.loaded(pages: pages, currentPage: 0));
  }

  void setCurrentPage(int index) {
    state.maybeWhen(
      loaded: (pages, _) {
        emit(OnboardingState.loaded(pages: pages, currentPage: index));
      },
      orElse: () {},
    );
  }

  finished() async {
    // await localStorage.save(StorageKeys.viewOnboarding, 'viewOnboarding');
  }
}
