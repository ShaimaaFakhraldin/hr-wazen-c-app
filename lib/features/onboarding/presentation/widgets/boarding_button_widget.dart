import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';

class BoardingPageButton extends StatelessWidget {
  const BoardingPageButton({
    required this.currentPage,
    required this.pagesLength,
    required this.pageController,
    super.key,
    this.onFinish,
  });
  final int currentPage;
  final int pagesLength;
  final PageController pageController;
  final VoidCallback? onFinish;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.x3s,
      ),
        child: PrimaryButton(
          height: 40,
        onPressed: () {
          if (currentPage == pagesLength - 1) {
            if (onFinish != null) onFinish!();
          } else {
            pageController.nextPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }
        }, text: currentPage == pagesLength - 1
            ? context.l10n.start
            : context.l10n.next,)
    );
  }

}
