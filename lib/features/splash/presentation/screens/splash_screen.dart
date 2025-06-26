import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/splash/splash.dart';
import 'package:hr_wazen/shared/shared.dart';

part 'splash_screen_content.dart';

@RoutePage()
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SplashCubit>()..getAppVersion(),
      child: BlocConsumer<SplashCubit, SplashState>(
        listener: (context, state) {
          state.whenOrNull(
            error: (AppExceptions error) {},
            getAppVersionSuccess: (data, routeName) {
              context.router.replaceNamed(routeName);
            },
          );
        },
        builder: (context, state) {
          return const _SplashScreenContent();
        },
      ),
    );
  }
}
