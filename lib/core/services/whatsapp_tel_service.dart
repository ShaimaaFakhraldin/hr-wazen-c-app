import 'package:flutter/cupertino.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> launchWhatsApp(String phone) async {
  if (phone.isEmpty) return;

  // 1. Remove all non-numeric characters (removes +, spaces, dashes, etc.)
  String cleanNumber = phone.replaceAll(RegExp(r'[^0-9]'), '');

  // 2. Remove leading zeros.
  // Many people save numbers as 0044... or 055...
  // WhatsApp needs the 44... or 9665... format.
  if (cleanNumber.startsWith('00')) {
    cleanNumber = cleanNumber.substring(2);
  } else if (cleanNumber.startsWith('0')) {
    // Note: If the number starts with a single '0', it's usually a local number.
    // WhatsApp REQUIRES a country code. If your API doesn't provide it,
    // you might want to add a default one here.
    // cleanNumber = '966' + cleanNumber.substring(1);
  }

  final Uri url = Uri.parse("https://wa.me/$cleanNumber");

  try {
    // externalApplication is key: it tells the OS to look for the WhatsApp app
    await launchUrl(url, mode: LaunchMode.externalApplication);
  } catch (e) {
    // Fallback: If the app isn't installed, try opening the web version
    await launchUrl(url, mode: LaunchMode.platformDefault);
  }
}


Future<void> launchCall(String phone) async {
  if (phone.isEmpty) return;

  // tel: scheme works best with the raw string including the + sign
  final Uri url = Uri.parse("tel:${phone.replaceAll(' ', '')}");

  if (await canLaunchUrl(url)) {
    await launchUrl(url);
  }
}