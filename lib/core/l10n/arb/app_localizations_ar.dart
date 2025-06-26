// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get welcome => 'Welcome';

  @override
  String get loginWithBiometric => 'Login with biometric';

  @override
  String get notReceivedOTP => 'Not received OTP?';

  @override
  String get successfullyResetMPIN => 'Successfully reset MPIN';

  @override
  String get successfullySendOTP => 'Successfully send OTP';

  @override
  String get enterYourADIDToResetYourMPIN =>
      'Enter your AD ID to reset your MPIN';

  @override
  String get biometricIsDisabled => 'Biometric is disabled !';

  @override
  String get english => 'English';

  @override
  String get arabic => 'اللغة العربية';
}
