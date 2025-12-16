
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/achievment_card_widget.dart';
import 'package:hr_wazen/features/owner/projects/presentation/widgets/custom_progress_bar_card.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
class ProjectsWidget extends StatelessWidget {
  const ProjectsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AchievementCard(),
        const SizedBox(height: AppDimens.f5XL),

        SectionTitleContainerHeader(
          title: 'المشاريع',
          subtitle: 'تقدر تتابع حالة المشاريع الحالية',
          widget: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                    color: context.adaptiveBackground,
                    border: Border.all(color: context.shimmerBase),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child:
                    Assets.svg.icSearch.svg(
                    width: 24,
                    height: 24,
                      colorFilter: ColorFilter.mode(
                        context.onSurface,
                        BlendMode.srcIn,
                      ),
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
                color: context.adaptiveBackground,
                border: Border.all(color: context.shimmerBase),
                  borderRadius:  BorderRadius.circular(10),
                ),
                child:  Center(
                  child: Assets.svg.icSort.svg(
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      context.onSurface,
                      BlendMode.srcIn,
                    ),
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
          backgroundColor: Color(0xFFE8F5E9), name: '', status: '',)

      ],
    );
  }
}
