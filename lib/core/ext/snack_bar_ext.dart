import 'package:flutter/material.dart';

extension SnackbarExtension on BuildContext {
  void showSnackBar(
      String message, {
        Color backgroundColor = Colors.black,
        Duration duration = const Duration(seconds: 3),
      }) {
    ScaffoldMessenger.of(this).hideCurrentSnackBar();
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white, fontSize: 14),
        ),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.fixed,
        //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(10),
            topLeft: Radius.circular(10),
          ),
        ),
        duration: duration,
      ),
    );
  }

  void showSnackBarSuccess(String message) {
    showSnackBar(message, backgroundColor: Colors.green);
  }

  void showSnackBarError(String message) {
    showSnackBar(message, backgroundColor: Colors.red);
  }

  void showSnackBarWarning(String message) {
    showSnackBar(message, backgroundColor: Colors.orange);
  }
}
