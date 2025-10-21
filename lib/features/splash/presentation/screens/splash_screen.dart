import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/splash/splash.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/shared.dart';
import 'package:lottie/lottie.dart';

part 'splash_screen_content.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // context.read<AttendanceCubit>().loadCurrentUserModel();
    // context.read<AttendanceCubit>().getAttendSummary(true);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SplashCubit>()..getAppVersion(),
      child: BlocConsumer<SplashCubit, SplashState>(
        listener: (context, state) {
          state.whenOrNull(
            error: (AppExceptions error) {},
            getAppVersionSuccess: (data, routeName) {
              context.router.replacePath(routeName);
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
