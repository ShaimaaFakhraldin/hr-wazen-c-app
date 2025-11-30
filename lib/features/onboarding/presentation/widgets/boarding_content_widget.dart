import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_auto_size_text/flutter_auto_size_text.dart';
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
      padding: const EdgeInsets.only(
          right: AppDimens.x2s, left: AppDimens.x2s, top: AppDimens.x2s,bottom: AppDimens.x2s ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: AppBorders.borderRadiusRounded,
      ),
      child: LayoutBuilder(
          builder: (context, constraint) {
            return Column(
              children: [


                AutoSizeText(
                  page.title,
                  textAlign: TextAlign.center,
                  style: context.titleLarge?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black
                  ),
                ),
                const SizedBox(height: 10,),
                AutoSizeText(
                  page.description,
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: context.titleSmall?.copyWith(
                    color: AppColors.textGrayColor,
                  ),
                ),
               // const SizedBox(height: 10,),
                BoardingPageIndicator(
                  currentPage: currentPage,
                  pagesLength: pages.length,
                ),
            Spacer(),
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
