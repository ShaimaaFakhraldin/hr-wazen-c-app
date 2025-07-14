import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/features/onboarding/presentation/cubit/onboarding_cubit.dart';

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
            context.read<OnboardingCubit>().setCurrentPage(currentPage + 1);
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
          currentPage == pagesLength - 1 ? 'Get Started' : 'Next',
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
