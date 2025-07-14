import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:hr_wazen/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:hr_wazen/features/onboarding/presentation/widgets/boarding_content_widget.dart';
import 'package:hr_wazen/features/onboarding/presentation/widgets/page_indicator_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

part 'onboarding_screen_content.dart';

@RoutePage(name: 'OnBoardingRoute')
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<OnboardingCubit>(),
      child: const _OnBoardingSceneContent() ,
    );
  }
}
