import 'dart:ui';

import 'package:intl/intl.dart';

String formatTimestamp(DateTime timestamp) {
  final now = DateTime.now();
  final difference = now.difference(timestamp);

  if (difference.inDays > 0) {
    return '${difference.inDays} ${difference.inDays == 1 ? 'يوم' : 'أيام'} مضت';
  } else if (difference.inHours > 0) {
    return '${difference.inHours} ${difference.inHours == 1 ? 'ساعة' : 'ساعات'} مضت';
  } else if (difference.inMinutes > 0) {
    return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'دقيقة' : 'دقائق'} مضت';
  } else {
    return 'الآن';
  }
}

String formatUpdateTimestamp(DateTime timestamp) {
  final months = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  final day = timestamp.day;
  final month = months[timestamp.month - 1];
  final year = timestamp.year;
  final hour = timestamp.hour.toString().padLeft(2, '0');
  final minute = timestamp.minute.toString().padLeft(2, '0');

  return '$day $month $year - $hour:$minute';
}

Color colorFromHex(String hexColor) {
  var hex = hexColor.replaceAll('#', '');
  if (hex.length == 6) hex = 'FF$hex';
  return Color(int.parse(hex, radix: 16));
}

String colorToHexString(Color color) {
  return '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
}

DateTime? parseFlexibleDate(
  String input, {
  List<String>? customFormats,
  bool useUtc = true,
}) {
  final defaultFormats = [
    'yMd',
    'y/MM/dd',
    'y-MM-dd',
    'dd/MM/yyyy',
    'dd-MM-yyyy',
    'MM/dd/yyyy',
    'MMM d, yyyy',
    'MMMM d, yyyy',
    'EEE, MMM d, yyyy',
    'EEEE, MMMM d, yyyy',
    'yyyy-MM-ddTHH:mm:ss',
    'yyyy-MM-ddTHH:mm:ssZ',
    'yyyy-MM-ddTHH:mm:ss.SSSZ',
    'yyyy-MM-ddTHH:mm:ss.SSSSSSZ',
    'HH:mm',
    'HH:mm:ss',
    'hh:mm a',
    'hh:mm:ss a',
  ];

  final formats = [...defaultFormats, ...?customFormats];

  for (final format in formats) {
    try {
      return useUtc
          ? DateFormat(format).parseUtc(input)
          : DateFormat(format).parse(input);
    } catch (_) {
      // try next format
    }
  }

  // Try Dart's built-in ISO parser
  try {
    return DateTime.parse(input);
  } catch (_) {}

  return null; // Failed to parse
}
