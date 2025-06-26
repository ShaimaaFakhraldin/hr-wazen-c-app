import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/l10n/arb/app_localizations.dart';
import 'package:hr_wazen/features/language/language.dart';
import 'package:injectable/injectable.dart';

@injectable
class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit(this.localStorage) : super(const LanguageState.initial());
  LocalStorage localStorage;

  Locale selectedLanguage = Locale(LanguageEnum.en.value);
  Locale appLanguage = Locale(LanguageEnum.en.value);
  List<LocalizationModel> appLocales = [];

  void loadListLanguage(BuildContext context) {
    appLocales = AppLocalizations.supportedLocales.reversed
        .map(
          (Locale locale) => LocalizationModel(
            language: locale.languageName(context),
            code: locale.languageCode,
            flag: locale.langFlag(),
          ),
        )
        .toList();
    // return appLocales;
  }

  Future<void> loadLanguage({required BuildContext context}) async {
    final defaultLocale = Platform.localeName;
    final localLanguage = await localStorage.get(StorageKeys.currentLanguage);
    final code = localLanguage != null && localLanguage.isNotEmpty
        ? localLanguage
        : (defaultLocale.contains(LanguageEnum.ar.value))
        ? LanguageEnum.ar.value
        : LanguageEnum.en.value;

    appLanguage = Locale(code);
    languageChanged(code: code);
  }

  void languageChanged({required String code}) {
    selectedLanguage = Locale(code);
    emit(LanguageState.languageChanged(Locale(code)));
  }

  Future<void> saveLanguage() async {
    appLanguage = selectedLanguage;
    await localStorage.save(StorageKeys.currentLanguage, selectedLanguage);
    emit(const LanguageState.successSaveLanguage());
  }

  bool isArabic() {
    return selectedLanguage.languageCode == LanguageEnum.ar.value;
  }

  @override
  void emit(LanguageState state) {
    if (isClosed) return;
    super.emit(state);
  }
}
