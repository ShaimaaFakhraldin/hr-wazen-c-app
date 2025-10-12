import 'package:flutter/material.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:lottie/lottie.dart';
// import 'package:lottie/lottie.dart';

class DialogLoading {
  static final GlobalKey<State<StatefulWidget>> dialogKey = GlobalKey();

  static void showLoading({
    required BuildContext context,
  }) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => PopScope(
        canPop: false,
        child: Dialog(
          key: dialogKey,
          backgroundColor: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 100),
                child: Lottie.asset(
                  Assets.lottie.animationLoading,
                  repeat: true,
                  animate: true,
                  width: 150,
                  height: 150,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void hideLoading() {
    if (dialogKey.currentContext != null) {
      Navigator.of(dialogKey.currentContext!).pop();
    }
  }
}
