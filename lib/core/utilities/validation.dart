import 'dart:math';

import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';

class Validation {
  /// Validates if the given phone number matches Kuwait mobile number format.
  /// - Total string length: 12
  /// - Starts with: +965
  /// - Fifth character: 5, 6, or 9,
  /// - Followed by exactly 7 digits
  static String? validateKuwaitBusinessLandlineNumber({
    required String? value,
    required BuildContext context,
  }) {
    final regex = RegExp(r'^(?:\+?965)?[569]\d{7}$');
    if (value == null || value.isEmpty) {
      return context.l10n.english;
    } else if (!regex.hasMatch(value)) {
      return context.l10n.english;
    }
    return null;
  }

  static String? validateKuwaitMobileNumber({
    required String? value,
    required BuildContext context,
  }) {
    final regex = RegExp(r'^(?:\+?965)?[569]\d{7}$');
    if (value == null || value.isEmpty) {
      return context.l10n.english;
    } else if (!regex.hasMatch(value)) {
      return context.l10n.english;
    }
    return null;
  }

  static String? isNotEmpty({
    required String? value,
    required String? fieldName,
    required BuildContext context,
  }) {
    if (value == null || value.isEmpty) {
      return '$fieldName ${context.l10n.english}';
    }
    return null; // Return null if the string is not empty
  }

  /// Validates if the given string is not empty
  static String? validateExt({
    required String? value,
    required String? fieldName,
    required BuildContext context,
  }) {
    if (value == null || value.isEmpty) {
      return '$fieldName ${context.l10n.english}';
    } else if (value.isNumeric()) {
      return '$fieldName ${context.l10n.english}';
    } else if (value.length != 4) {
      return '$fieldName ${context.l10n.english}';
    }
    return null; // Return null if the string is not empty
  }

  static String? validateEmail({
    required String? value,
    required BuildContext context,
  }) {
    if (value == null || value.trim().isEmpty) {
      return context.l10n.emailValidation;
    }

    final emailRegExp = RegExp(
      r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?)*$",
    );

    if (value.trim().isNotEmpty && !emailRegExp.hasMatch(value)) {
      return context.l10n.emailValidation;
    }
    return null;
  }

  static String? civilIdValidation({
    required String? value,
    required BuildContext context,
  }) {
    if (value != null && value.isNotEmpty && value.length < 12) {
      return context.l10n.english;
    }
    return Validation.isNotEmpty(
      value: value,
      fieldName: context.l10n.english,
      context: context,
    );
  }

  static String? validateEmpty(String? value, String textField,BuildContext context) {
    if (value == null || value.trim().isEmpty || value=='') {
      return '$textField ${context.l10n.passwordValidation}';
    }
    return null;
  }
}
