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
    }
    return context.l10n.english;
  }

  String langFlag() {
    switch (languageCode) {
      case 'en':
        return Assets.svg.icUsdFlag.path;
      case 'ar':
        return Assets.svg.icFlagOfSaud.path;
    }
    return Assets.svg.icEnFlag.path;
  }
}
