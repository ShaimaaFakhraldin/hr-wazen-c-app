import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/onboarding/data/models/onboarding_model.dart';
import 'package:hr_wazen/features/onboarding/presentation/widgets/boarding_button_widget.dart';
import 'package:hr_wazen/features/onboarding/presentation/widgets/page_indicator_widget.dart';

class BoardingContentWidget extends StatelessWidget {
  const BoardingContentWidget({
    required this.pages,
    required this.currentPage,
    required this.index,
    required this.pageController,
    super.key,
    this.onFinish,
  });

  final List<OnboardingModel> pages;
  final int currentPage;
  final int index;
  final PageController pageController;
  final VoidCallback? onFinish;

  @override
  Widget build(BuildContext context) {
    final page = pages[index];
    final isLastPage = currentPage == pages.length - 1;
    return Container(
      margin: const EdgeInsets.all(AppDimens.x3s),
      padding: const EdgeInsets.all(AppDimens.x2s),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: AppBorders.borderRadiusRounded,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: AppDimens.x2s,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          Text(
            page.description,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow:  TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: AppDimens.fL,
              color: AppColors.kCommentDateColor,
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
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
        ],
      ),
    );
  }
}
