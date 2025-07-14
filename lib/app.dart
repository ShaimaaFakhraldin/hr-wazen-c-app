import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/l10n/arb/app_localizations.dart';
import 'package:hr_wazen/features/language/language.dart';
import 'package:hr_wazen/features/login/presentation/screens/login_scene.dart';
import 'package:hr_wazen/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:hr_wazen/features/settings/settings.dart';
import 'package:hr_wazen/shared/shared.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(
          create: (_) => getIt<ThemeCubit>()..getThemeMode(),
          lazy: false,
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
                return MaterialApp(
                  title: 'Flutter Demo',
                  debugShowCheckedModeBanner: false,
                  locale: const Locale('ar'),
                  supportedLocales: AppLocalizations.supportedLocales,
                    localizationsDelegates: const [
                      ...AppLocalizations.localizationsDelegates,
                    ],
                  theme: ThemeData(
                    colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
                  ),
                  home: const OnboardingScreen(),
                );
                // return MaterialApp.router(
                //   locale: context.read<LanguageCubit>().appLanguage,
                //   builder: (context, child) {
                //     return InactivityWrapper(
                //       child: BotToastInit()(context, child),
                //     );
                //   },
                //   theme: lightTheme(),
                //   darkTheme: darkTheme(),
                //   themeMode: themeMode,
                //   debugShowCheckedModeBanner: false,
                //   supportedLocales: AppLocalizations.supportedLocales,
                //   localizationsDelegates: const [
                //     ...AppLocalizations.localizationsDelegates,
                //   ],
                //   routerConfig: getIt<AppRouter>().config(),
                // );
              },
            );
          },
        ),
      ),
    );
  }
}
