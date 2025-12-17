import 'dart:ui';

import 'package:awesome_datetime_picker/awesome_datetime_picker.dart';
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

String getMonthName(int month) {
  const months = [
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
  return months[month - 1];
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

DateTime convertAwesomeDateTime(AwesomeDateTime awesome) {
  final year = awesome.date.year;
  final month = awesome.date.month;
  final day = awesome.date.day;
  final hour = awesome.time.hour;
  final minute = awesome.time.minute;

  return DateTime(
    year,
    month,
    day,
    hour,
    minute,
  );
}

AwesomeDateTime? convertDateTimeToAwesomeDateTime(DateTime? dateTime) {
  if (dateTime == null) return null;
  final year = dateTime.year;
  final month = dateTime.month;
  final day = dateTime.day;
  final hour = dateTime.hour;
  final minute = dateTime.minute;

  return AwesomeDateTime(
    date: AwesomeDate(year: year, month: month, day: day),
    time: AwesomeTime(hour: hour, minute: minute),
  );
}

String formatDate(AwesomeDateTime awesomeDateTime) {
  final date = awesomeDateTime.date;
  return '${date.day} ${getMonthName(date.month)},${date.year}';
}

String formatNumber(dynamic value) {
  if (value == null) return '-';

  final number = double.tryParse(value.toString());
  if (number == null) return '-';

  return number
      .toStringAsFixed(2)
      .replaceAll(RegExp(r'\.00$'), '');
}
