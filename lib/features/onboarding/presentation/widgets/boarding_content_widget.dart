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
      child: LayoutBuilder(
          builder: (context, constraint) {
            return Column(
              children: [
                Expanded(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                        minHeight: constraint.maxHeight),
                    child: SingleChildScrollView(
                      child: IntrinsicHeight(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              page.title,
                              textAlign: TextAlign.center,
                              style: context.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                                  color: Colors.black
                              ),
                            ),
                            const SizedBox(height: 10,),
                            Text(
                              page.description,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: context.titleSmall?.copyWith(
                                color: AppColors.textGrayColor,
                              ),
                            ),

                          ],
                        ),
                      ),
                    ),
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
            );
          }
      ),
    );
  }
}
