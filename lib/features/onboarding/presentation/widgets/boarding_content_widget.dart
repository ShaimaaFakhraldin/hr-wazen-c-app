import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/features/onboarding/presentation/widgets/boarding_button_widget.dart';
import 'package:hr_wazen/features/onboarding/presentation/widgets/page_indicator_widget.dart';

class BoardingContentWidget extends StatelessWidget {

  const BoardingContentWidget({
    required this.pages, required this.currentPage, required this.index,
    required this.pageController, super.key,
    this.onFinish,
  });
  final List<Map<String, String>> pages;
  final int currentPage;
  final int index;
  final PageController pageController;
  final VoidCallback? onFinish;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  pages[index]['title']!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: AppDimens.x2s,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  pages[index]['description']!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: AppDimens.x7s,
                    color: Color(0xFF9E9E9E), // example color
                  ),
                ),
                BoardingPageIndicator(
                  currentPage: currentPage,
                  pagesLength: pages.length,
                ),
                BoardingPageButton(
                  currentPage: currentPage,
                  pagesLength: pages.length,
                  pageController: pageController,
                  onFinish: onFinish,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
