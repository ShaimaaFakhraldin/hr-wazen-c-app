import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/theme/theme_colors.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:hr_wazen/features/owner/projects/presentation/widgets/custom_progress_bar_card.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/progress_bar_widget.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/section_title_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/owner_chart/summary_card.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';


class ProjectsContent extends StatelessWidget {
  const ProjectsContent({super.key});

  @override
  Widget build(BuildContext context) {
    return  BlocConsumer<OwnerTimelineCubit, OwnerTimelineState>(
        builder: (context, state) {
          final activeCloseData = state.activeCloseData;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AchievementCard(),
              const SizedBox(height: AppDimens.f5XL),
              const SectionTitleContainerHeader(
                title: 'النشاط العام',
                subtitle: 'شوف التقدم العام لفريقك بكل وضوح',
              ),
              const SizedBox(height: AppDimens.f5XL),
              MainCardWidget(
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
              SectionTitleContainerHeader(
                title: 'المشاريع',
                subtitle: 'تقدر تتابع حالة المشاريع الحالية',
                widget: InkWell(
                  onTap: () {},
                  child: Text(
                    context.l10n.viewAll,
                    style: context.labelLarge?.copyWith(
                      color: context.primary,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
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
                        title: 'المشاريع النشطة',
                        value: '${activeCloseData?.activeCount ??''}',
                        color: context.primary,
                        svgPic: false,
                        context: context
                    ),
                  ),
                  const SizedBox(
                    width: 9,
                  ),
                  Expanded(
                    child: buildSummaryCard(
                        title: 'المشاريع المغلقة',
                        value: '${activeCloseData?.closedCount ??''}',
                        color: context.primary,
                        svgPic: false,
                        context: context
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimens.fXS),

              ProjectListContent(
                list: state.isActiveClosedLoading
                ?List.generate(2, (_) =>  const ActiveClosedProjectsModelDataList
                (
                id: 0,
                name: '',
                description: '',
                totalTasks: 0,
                completedTasks: 0,
                completionPercentage: 0,
                 status: ''
              ))
                :activeCloseData?.list ?? [],
              isLoading: state.isActiveClosedLoading,)

            ],
          );
        }, listener: (BuildContext context, OwnerTimelineState state) {  },);
  }
}
class ProjectListContent extends StatelessWidget {
  const ProjectListContent({required this.list,
    this.isLoading = false,
    super.key});
 final List<ActiveClosedProjectsModelDataList> list;
 final bool isLoading;

  @override
  Widget build(BuildContext context) {
    if (list.isEmpty) {
      return const EmptyWidget();
    }
    return ListView.builder(
        itemCount: list.length,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) {
          final project = list[index];
          return Skeletonizer(
              enabled: isLoading,
              child: CustomProgressBarCard(
                value:'${project.completionPercentage}',
                totalSteps: project.totalTasks!,
                currentStep: project.completedTasks!,
                loading: false,
                img: '',
                progressGradient: const LinearGradient(
                  colors: [Color(0xFF2FEA9B), Color(0xFF7FDD53)],
                ),
                backgroundColor: Color(0xFFF4F4F5),
                name: project.name!,
                status: project.status!,
              ));
        });
  }
}
