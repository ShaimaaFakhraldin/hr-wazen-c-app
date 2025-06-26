import 'package:flutter/widgets.dart';
import 'package:hr_wazen/core/l10n/arb/app_localizations.dart';

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  bool get isArabic => AppLocalizations.of(this).localeName == 'ar';

  AppLocalizations switchLanguage(Locale local) =>
      lookupAppLocalizations(local);
}
