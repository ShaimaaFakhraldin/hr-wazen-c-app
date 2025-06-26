import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/language/presentation/widgets/language_widget.dart';
import 'package:hr_wazen/features/settings/settings.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/shared.dart';

part 'setting_content.dart';

@RoutePage()
class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<SettingCubit, SettingState>(
          listener: (context, state) {
            state.whenOrNull(
              loading: () {
                DialogLoading.showLoading(context: context);
              },
              navigateToSplash: () {
                DialogLoading.hideLoading();
                context.router.pushAndPopUntil(
                  const SplashRoute(),
                  predicate: (route) => false,
                );
              },
              unRegisterPushError: (AppExceptions error) {
                DialogLoading.hideLoading();
              },
            );
          },
        ),
      ],
      child: const PageContainer(child: _SettingContent()),
    );
  }
}
