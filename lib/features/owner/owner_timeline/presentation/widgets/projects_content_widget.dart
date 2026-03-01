import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/config/constants/route_paths.dart';
import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/theme/theme_colors.dart';
import 'package:hr_wazen/features/owner/owner_dashboard/presentation/cubits/owner_bottom_nav_cubit.dart';
import 'package:hr_wazen/features/owner/owner_dashboard/presentation/widgets/owner_bottom_nav.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:hr_wazen/features/owner/projects/presentation/cubit/projects_cubit.dart';
import 'package:hr_wazen/features/owner/projects/presentation/widgets/custom_progress_bar_card.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/progress_bar_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/owner_chart/summary_card.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';


class ProjectsContent extends StatelessWidget {
  const ProjectsContent({super.key});

  @override
  Widget build(BuildContext context) {
    final color =
            (context.isDarkMode ? const Color(0xff0D0D0D) : context.cardColor);
    return  BlocConsumer<OwnerTimelineCubit, OwnerTimelineState>(
        builder: (context, state) {
          final activeCloseData = state.activeCloseData;
          final projectsProgressList = state.projectProgressData;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             // const AchievementCard(),
            //  const SizedBox(height: AppDimens.f5XL),
               SectionTitleContainerHeader(
                title: context.l10n.generalActivity,
                subtitle:context.l10n.teamOverallProgress,
                 widget:  InkWell(
                   onTap: () {
                     showModalBottomSheet<void>(
                       context: context,
                       isScrollControlled: true,
                       builder: (context) {
                         return FractionallySizedBox(
                           heightFactor: 0.83, // 80% of screen height
                           child: BlocProvider.value(
                             value: context.read<ProjectsCubit>(),

                             child: BlocBuilder<OwnerTimelineCubit, OwnerTimelineState>(
                               builder: (context, state) {
                                 return Padding(
                                   padding: const EdgeInsets.only(
                                     top: 20,
                                     left: 20,
                                     right: 20,
                                   ),
                                   child: Column(
                                     crossAxisAlignment:
                                     CrossAxisAlignment.start,
                                     children: [
                                       Center(
                                         child: Text(
                                           context.l10n.search,
                                           style: TextStyle(
                                             fontWeight: FontWeight.w600,
                                           ),
                                         ),
                                       ),
                                       SizedBox(
                                         height: 10,
                                       ),
                                       InputField(
                                         hint: context.l10n.searchNoOrLetter,
                                         onChanged: (value) {
                                           context
                                               .read<OwnerTimelineCubit>()
                                               .searchProjects(value);
                                         },
                                         suffixIconConstraints:
                                         const BoxConstraints(
                                           minWidth: 40,
                                           minHeight: 40,
                                         ),
                                         suffix: InkWell(
                                           onTap: () {},
                                           child: Container(
                                             margin: EdgeInsets.only(
                                               left: 5,
                                             ),
                                             width: 40,
                                             height: 40,
                                             decoration: BoxDecoration(
                                               color: context
                                                   .adaptiveContainerIconColor,
                                               //border: Border.all(color: context.shimmerBase),
                                               borderRadius:
                                               BorderRadius.circular(
                                                 10,
                                               ),
                                             ),
                                             child: Center(
                                               child: SvgPicture.asset(
                                                 Assets.svg.icSearch.path,
                                                 width: 24,
                                                 height: 24,
                                               ),
                                             ),
                                           ),
                                         ),
                                         floatingLabelBehavior:
                                         FloatingLabelBehavior.always,
                                         //controller: controller,
                                       ),
                                       SizedBox(
                                         height: 10,
                                       ),
                                       const Divider(
                                         color: ThemeColors.multiDropDownColor,
                                       ),
                                       Expanded(
                                         child:
                                         BlocBuilder<
                                             OwnerTimelineCubit,
                                             OwnerTimelineState
                                         >(
                                           builder: (context, state) {
                                             return SingleChildScrollView(
                                               child: ProjectListProgressContent(
                                                 list:state.isProjectProgressLoading
                                                     ?List.generate(3, (_) => const ProjectsProgressModelData
                                                   (
                                                   id: 0,
                                                   name: '',
                                                   description: '',
                                                   totalTasks: 0,
                                                   completedTasks: 0,
                                                   completionPercentage: 0,
                                                 ))
                                                     :projectsProgressList ?? [],
                                                 isLoading: state.isActiveClosedLoading,
                                               ),
                                             );
                                           },
                                         ),
                                       ),
                                     ],
                                   ),
                                 );
                               },
                             ),
                           ),
                         );
                       },
                     );
                   },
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
              Container(
                height: context.screenHeight*.2,
                margin: const EdgeInsets.all(5),
                padding:
                    const EdgeInsets.symmetric(
                      horizontal: AppDimens.fXS,
                      vertical: AppDimens.fXS,
                    ),
                decoration: ShapeDecoration(
                  color: color,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  shadows: const [
                    BoxShadow(
                      color: Color(0x269B9B9B),
                      blurRadius: 5,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: ProjectProgressContent(
                  list: state.isProjectProgressLoading
                  ?List.generate(3, (_) => const ProjectsProgressModelData
                     (
                      id: 0,
                      name: '',
                      description: '',
                      totalTasks: 0,
                      completedTasks: 0,
                      completionPercentage: 0,
                  ))
                      :projectsProgressList ?? [],
                  isLoading: state.isActiveClosedLoading,),
              ),
              const SizedBox(height: AppDimens.f5XL),
              SectionTitleContainerHeader(
                title: context.l10n.projects,
                subtitle: context.l10n.trackCurrentProjects,
                widget: InkWell(
                  onTap: () {
                    context.read<OwnerBottomNavCubit>().changePage(page: 1);
                    context.read<ProjectsCubit>()
                        .changeTab(1);
                  },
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
                        title: context.l10n.activeProjects,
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
                        title: context.l10n.closedProjects,
                        value: '${activeCloseData?.closedCount ??''}',
                        color: context.primary,
                        svgPic: false,
                        context: context
                    ),
                  ),
                ],
              ),
             // const SizedBox(height: AppDimens.eXL),
             //  ProjectListContent(
             //    list: state.isActiveClosedLoading
             //    ?List.generate(2, (_) =>  const ActiveClosedProjectsModelDataList
             //    (
             //    id: 0,
             //    name: '',
             //    description: '',
             //    totalTasks: 0,
             //    completedTasks: 0,
             //    completionPercentage: 0,
             //     status: ''
             //  ))
             //    :activeCloseData?.list ?? [],
             //  isLoading: state.isActiveClosedLoading,)

            ],
          );
        }, listener: (BuildContext context, OwnerTimelineState state) {  },);
  }
}
class ProjectListContent extends StatelessWidget {
  const ProjectListContent(
      {required this.list,
    this.isLoading = false,
    this.length=1,
    super.key});
 final List<ActiveClosedProjectsModelDataList> list;
 final bool isLoading;
 final int length;

  @override
  Widget build(BuildContext context) {
    if (list.isEmpty) {
      return const EmptyWidget();
    }
    return ListView.builder(
        itemCount: length,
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
                onTap: (){
                  print('HELLLLO');
                  print(project);
                  context.router.push(
                    ProjectDetailsRoute(project: project),
                  );
                },
              ));
        });
  }
}
class ProjectProgressContent extends StatelessWidget {
  const ProjectProgressContent({
    required this.list,
    this.isLoading = false,
    super.key});
  final List<ProjectsProgressModelData> list;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    if (list.isEmpty) {
      return const EmptyWidget();
    }
    return ListView.separated(
        padding: EdgeInsets.zero,
        itemCount:list.length,
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        separatorBuilder: (context, index) =>
        const SizedBox(height: 20),
        itemBuilder: (context, index) {
          final project = list[index];
          return Skeletonizer(
              enabled: isLoading,
              child: ProgressbarWidget(
                loading: false,
                label: '${project.name}',
                img: '',
                value: '${project.completionPercentage}',
                totalSteps: project.totalTasks!,
                currentStep: project.completedTasks!,
              ),);
        });
  }
}
class ProjectListProgressContent extends StatelessWidget {
  const ProjectListProgressContent(
      {required this.list,
        this.isLoading = false,
        super.key});
  final List<ProjectsProgressModelData> list;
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
              child: MainCardWidget(
                child: ProgressbarWidget(
                  loading: false,
                  label: '${project.name}',
                  img: '',
                  value: '${project.completionPercentage}',
                  totalSteps: project.totalTasks!,
                  currentStep: project.completedTasks!,
                ),
              ));
        });
  }
}