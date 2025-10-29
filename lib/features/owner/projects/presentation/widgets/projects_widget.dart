
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/theme/theme_colors.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/achievment_card_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/finance_container_header.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/projects_content_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/summary_card.dart';
import 'package:hr_wazen/features/owner/projects/presentation/widgets/custom_progress_bar_card.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
class ProjectsWidget extends StatelessWidget {
  const ProjectsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AchievementCard(),
        const SizedBox(height: AppDimens.f5XL),

        FinancialContainerHeader(
          title: 'المشاريع',
          subtitle: 'تقدر تتابع حالة المشاريع الحالية',
          widget: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xffCBCBDC)),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child:
                    Assets.svg.icSearch.svg(
                    width: 24,
                    height: 24,
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xffCBCBDC)),
                  borderRadius:  BorderRadius.circular(10),
                ),
                child:  Center(
                  child: Assets.svg.icSort.svg(
                    width: 24,
                    height: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height:AppDimens.f5XL),

        const CustomProgressBarCard(value: '%56',
          totalSteps: 100,
           currentStep: 65,
          loading: false,
          img: '',
          progressGradient: LinearGradient(
            colors: [Color(0xFF2FEA9B), Color(0xFF7FDD53)],
          ),
          backgroundColor: Color(0xFFE8F5E9),)

      ],
    );
  }
}
