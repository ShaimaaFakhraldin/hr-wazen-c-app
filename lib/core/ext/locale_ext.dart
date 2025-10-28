import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/core/l10n/l10n.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

extension LocalizationExtensions on Locale {
  bool get isArabic => languageCode == 'ar';
}

extension LocalNameExtensions on Locale {
  String languageName(BuildContext context) {
    switch (languageCode) {
      case 'en':
        return context.l10n.english;
      case 'ar':
        return context.l10n.arabic;
      case 'bn':
        return context.l10n.bengali;
      case 'hi':
        return context.l10n.hindi;
      case 'ne':
        return context.l10n.nepali;
      case 'ur':
        return context.l10n.urdu;
    }
    return context.l10n.english;
  }

  String langFlag() {
    switch (languageCode) {
      case 'en':
        return Assets.svg.icUsdFlag.path;
      case 'ar':
        return Assets.svg.icFlagOfSaud.path;
      case 'bn':
        return Assets.svg.flagOfBangladesh.path;
      case 'hi':
        return Assets.svg.flagOfIndia.path;
      case 'ne':
        return Assets.svg.flagOfNepal.path;
      case 'ur':
        return Assets.svg.flagOfPakistanSvg.path;
    }
    return Assets.svg.icEnFlag.path;
  }
}
