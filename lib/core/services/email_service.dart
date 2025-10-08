import 'package:url_launcher/url_launcher.dart';

Future<void> openEmailApp() async {
  final Uri emailUri = Uri(
    scheme: 'mailto',
    path: 'info@wazen.sa',
    queryParameters: {
      'subject': '',
      'body': '',
    },
  );

  if (await canLaunchUrl(emailUri)) {
    await launchUrl(emailUri);
  } else {
    // Optional: try Gmail app directly
    const gmailUrl = 'googlegmail://';
    if (await canLaunchUrl(Uri.parse(gmailUrl))) {
      await launchUrl(Uri.parse(gmailUrl));
    } else {
      // fallback to Gmail web
      await launchUrl(Uri.parse('https://mail.google.com/mail/?view=cm&fs=1&to=info@wazen.sa'));
    }
  }
}
