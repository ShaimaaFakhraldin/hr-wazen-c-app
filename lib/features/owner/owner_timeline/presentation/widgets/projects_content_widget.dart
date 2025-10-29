import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/theme/theme_colors.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:hr_wazen/features/owner/projects/presentation/widgets/custom_progress_bar_card.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/progress_bar_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/owner_chart/summary_card.dart';


class ProjectsContent extends StatelessWidget {
  const ProjectsContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AchievementCard(),
        const SizedBox(height: AppDimens.f5XL),
        const FinancialContainerHeader(
          title: 'النشاط العام',
          subtitle: 'شوف التقدم العام لفريقك بكل وضوح',
        ),
        const SizedBox(height: AppDimens.f5XL),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.f5XL,
            vertical: AppDimens.fL,
          ),
          decoration: ShapeDecoration(
            color:Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimens.fXL),
            ),
            shadows: const [
              BoxShadow(
                color: Color(0x269B9B9B),
                blurRadius: 5,
                spreadRadius: 1,
              )
            ],
          ),
          child: Column(
            children: [
              ProgressbarWidget(
                loading: false,
                label: 'التسويق',
                img: '',
                value: '60%',
                totalSteps: 100,
                currentStep: 60,
              ),
              const SizedBox(height: AppDimens.f2XL),
              ProgressbarWidget(
                loading: false,
                label: 'المبيعات',
                img: '',
                value: '80%',
                totalSteps: 100,
                currentStep: 80,
              ),
              const SizedBox(height: AppDimens.f2XL),
              ProgressbarWidget(
                loading: false,
                label: 'التقنية',
                img: '',
                value: '90%',
                totalSteps: 100,
                currentStep: 90,
                progressGradient: const LinearGradient(
                  colors: [Color(0xFF2FEA9B), Color(0xFF7FDD53)],
                ),
                backgroundColor: const Color(0xFFE8F5E9),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppDimens.f5XL),
        FinancialContainerHeader(
          title: 'المشاريع',
          subtitle: 'تقدر تتابع حالة المشاريع الحالية',
          widget: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xffCBCBDC)),
              borderRadius:  BorderRadius.circular(10),
            ),
            child: Center(
              child: Assets.svg.icSort.svg(
                width: 24,
                height: 24,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppDimens.f5XL),
        Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: buildSummaryCard(
                title:  'المشاريع النشطة',
                value: '14',
                color: ThemeColors.primary, svgPic: false,
              ),
            ),
            const SizedBox(
              width: 9,
            ),
            Expanded(
              child: buildSummaryCard(
                title: 'المشاريع المغلقة',
                value: '120',
                color: ThemeColors.primary, svgPic: false,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimens.f3XL),
        const CustomProgressBarCard(value: '%56',
            totalSteps: 100,
            currentStep: 65,
            loading: false,
            img: '',
          progressGradient: LinearGradient(
            colors: [Color(0xFF2FEA9B), Color(0xFF7FDD53)],
          ),
          backgroundColor: Color(0xFFF4F4F5),
        )
      ],
    );
  }
}
