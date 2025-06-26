// ignore_for_file: deprecated_member_use

import 'package:bot_toast/bot_toast.dart';
import 'package:device_preview/device_preview.dart'; // Import the package
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/l10n/arb/app_localizations.dart';
import 'package:hr_wazen/features/language/language.dart';
import 'package:hr_wazen/features/settings/settings.dart';
import 'package:hr_wazen/shared/shared.dart';

class AppMock extends StatelessWidget {
  const AppMock({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(
          create: (_) => getIt<ThemeCubit>()..getThemeMode(),
        ),
        BlocProvider<SettingCubit>(create: (_) => getIt<SettingCubit>()),
        BlocProvider(
          create: (_) => getIt<LanguageCubit>()..loadLanguage(context: context),
        ),
      ],
      child: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return BlocBuilder<LanguageCubit, LanguageState>(
              builder: (context, state) {
                return DevicePreview(
                  builder: (context) {
                    return MaterialApp.router(
                      useInheritedMediaQuery: true,
                      locale: context.read<LanguageCubit>().appLanguage,
                      builder: (context, child) {
                        return InactivityWrapper(
                          child: DevicePreview.appBuilder(
                            context,
                            BotToastInit()(context, child),
                          ),
                        );
                      },
                      theme: lightTheme(),
                      darkTheme: darkTheme(),
                      themeMode: themeMode,
                      debugShowCheckedModeBanner: false,
                      supportedLocales: AppLocalizations.supportedLocales,
                      localizationsDelegates: const [
                        ...AppLocalizations.localizationsDelegates,
                      ],
                      routerConfig: getIt<AppRouter>().config(),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
