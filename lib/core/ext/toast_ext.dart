import 'package:hr_wazen/shared/shared.dart';
import 'package:flutter/material.dart';

extension ToastExt on BuildContext {
  void simpleToast({
    required String message,
  }) {
    CustomToast.instance.showToast(message);
  }

  void successToast({
    required String message,
  }) {
    CustomToast.instance.showToast(message, type: ToastType.success);
  }

  void errorToast({
    required String message,
  }) {
    CustomToast.instance.showToast(message, type: ToastType.error);
  }

  void warningToast({
    required String message,
  }) {
    CustomToast.instance.showToast(message, type: ToastType.warning);
  }

  void infoToast({
    required String message,
  }) {
    CustomToast.instance.showToast(message, type: ToastType.info);
  }
}
