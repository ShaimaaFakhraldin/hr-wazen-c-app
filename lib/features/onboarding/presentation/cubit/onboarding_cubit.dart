import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/onboarding/data/models/onboarding_model.dart';
import 'package:hr_wazen/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:injectable/injectable.dart';

@injectable
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(const OnboardingState.initial());

  void loadPages(BuildContext context) {
    final pages = [
      OnboardingModel(
        image: Assets.lottie.clockInAndOut,
        title: context.l10n.titleOne,
        description: context.l10n.descOne,
      ),
      OnboardingModel(
        image: Assets.lottie.completedTaskFiles,
        title: context.l10n.titleTwo,
        description: context.l10n.descTwo,
      ),
      OnboardingModel(
        image: Assets.lottie.humanReosources,
        title: context.l10n.titleThree,
        description: context.l10n.descThree,
      ),
    ];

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
}
