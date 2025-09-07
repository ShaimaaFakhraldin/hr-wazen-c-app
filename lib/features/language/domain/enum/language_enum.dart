import 'package:hr_wazen/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

enum LanguageEnum {
  en('en'),
  ar('ar');

  const LanguageEnum(this.value);

  final String value;

  String languageName(BuildContext context) {
    switch (this) {
      case LanguageEnum.en:
        return context.l10n.english;
      case LanguageEnum.ar:
        return context.l10n.arabic;
    }
  }

  static LanguageEnum languageEnum(String value) {
    switch (value) {
      case 'ar':
        return LanguageEnum.ar;
      case 'en':
        return LanguageEnum.en;
      default:
        return LanguageEnum.en;
    }
  }
}
