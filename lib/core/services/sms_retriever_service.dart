import 'package:hr_wazen/core/core.dart';
import 'package:pinput/pinput.dart';
import 'package:smart_auth/smart_auth.dart';

/// You, as a developer should implement this interface.
/// You can use any package to retrieve the SMS code.
/// in this example we are using SmartAuth
class SmsRetrieverService implements SmsRetriever {
  const SmsRetrieverService(this.smartAuth);

  final SmartAuth smartAuth;

  @override
  Future<void> dispose() {
    /// Removes the listeners if the SMS code is not received yet
    return smartAuth.removeUserConsentApiListener();
  }

  @override
  Future<String?> getSmsCode() async {
    final signature = await smartAuth.getAppSignature();
    logger.d('App Signature: $signature');
    final res = await smartAuth.getSmsWithUserConsentApi();
    if (res.hasData && res.requireData.code != null) {
      return res.requireData.code;
    }
    return null;
  }

  @override
  bool get listenForMultipleSms => false;
}
