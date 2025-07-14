import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';

class BoardingPageButton extends StatelessWidget {

  const BoardingPageButton({
    required this.currentPage, required this.pagesLength, required this.pageController, super.key,
    this.onFinish,
  });
  final int currentPage;
  final int pagesLength;
  final PageController pageController;
  final VoidCallback? onFinish;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: ElevatedButton(
        onPressed: () {
          if (currentPage == pagesLength - 1) {
            if (onFinish != null) onFinish!();
          } else {
            pageController.nextPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }
        },
        style: ElevatedButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: AppColors.primary,
        ),
        child: Text(
          currentPage == pagesLength - 1 ? context.l10n.start : context.l10n.next,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}




