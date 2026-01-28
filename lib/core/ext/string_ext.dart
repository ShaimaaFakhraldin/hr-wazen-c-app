import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:intl/intl.dart';

extension StringNullableExtension on String? {
  String toHashUtF8() {
    return sha256.convert(utf8.encode(this ?? '')).toString();
  }

  /// Returns `true` if the string contains any Arabic letters.
  bool get isArabic {
    if (this == null || this!.isEmpty) return false;
    final arabicRegex = RegExp(r'[\u0600-\u06FF]');
    return arabicRegex.hasMatch(this!);
  }

  bool isNumeric() {
    if (this == null || this!.isEmpty) {
      return false;
    }
    return int.tryParse(this!) != null;
  }

  String toFormattedDate([
    String pattern = AppConstants.clientDateFormatPattern,
  ]) {
    if (this == null || this!.isEmpty) {
      return '';
    }
    final dateTime = DateTime.parse(this!);
    return DateFormat(pattern).format(dateTime);
  }

  String mask({String maskChar = '*', int visibleCount = 2}) {
    if (this == null || this!.isEmpty) return this ?? '';
    if (this!.length <= visibleCount) return this!;
    return maskChar * (this!.length - visibleCount) +
        this!.substring(this!.length - visibleCount);
  }
}

extension StringExtension on String {
  String toFormattedDate([
    String pattern = AppConstants.clientDateFormatPattern,
  ]) {
    if (isEmpty) {
      return '';
    }
    final dateTime = DateTime.tryParse(this);

    if (dateTime == null) {
      return '';
    }
    return DateFormat(pattern).format(dateTime);
  }

  String toFormattedServerDate() {
    return toFormattedDate(AppConstants.serverDateFormatPattern);
  }

  Color hexToColor() {
    return Color(int.parse(substring(1, 7), radix: 16) + 0xFF000000);
  }

  bool get isHtml {
    final htmlTagPattern = RegExp('<[^>]+>');
    return htmlTagPattern.hasMatch(this);
  }

  String capitalize() {
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String removeWhiteSpaces() {
    return replaceAll(RegExp(r'\s+'), '');
  }

  String mask({String maskChar = '*', int visibleCount = 2}) {
    if (length <= visibleCount) return this;
    return maskChar * (length - visibleCount) +
        substring(length - visibleCount);
  }
}
