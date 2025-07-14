import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:hr_wazen/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:hr_wazen/features/onboarding/presentation/widgets/boarding_content_widget.dart';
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
