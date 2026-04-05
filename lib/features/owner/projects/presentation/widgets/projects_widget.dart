import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/bottom_sheet_content_widget.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/two_text_row_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/active_closed_projects_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/cubits/owner_timeline_cubit.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/cubits/owner_timeline_state.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/achievment_card_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/alert_department_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/empty_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/projects_content_widget.dart';
import 'package:hr_wazen/features/owner/projects/presentation/widgets/custom_progress_bar_card.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProjectsWidget extends StatefulWidget {
  const ProjectsWidget({super.key});

  @override
  State<ProjectsWidget> createState() => _ProjectsWidgetState();
}

class _ProjectsWidgetState extends State<ProjectsWidget> {
  String selectedValue = "Active";
  final List<String> technicalOptions = ["Active", "Closed"];
  String _translate(BuildContext context, String key) {
    if (key == "Active") return context.l10n.activeProjects;
    if (key == "Closed") return context.l10n.closedProjects;
    return key;
  }
  String _reverseTranslate(BuildContext context, String translated) {
    if (translated == context.l10n.activeProjects) return "Active";
    if (translated == context.l10n.closedProjects) return "Closed";
    return "Active";
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OwnerTimelineCubit, OwnerTimelineState>(
      builder: (context, state) {
        final isLoading = state.isActiveClosedLoading || state.isFiltering;
        final projects = isLoading
            ? List.generate(
          3,
              (_) => const ActiveClosedProjectsModelDataList(
            id: 0, name: '', status: '',
            totalTasks: 0, completedTasks: 0, completionPercentage: 0,
          ),
        )
            : state.filteredProjects;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          //  const AchievementCard(),
            //const SizedBox(height: AppDimens.f5XL),

            SectionTitleContainerHeader(
              title: context.l10n.projects,
              subtitle: context.l10n.trackCurrentProjects,
              widget: Row(
                children: [
                  InkWell(
                    onTap: () {
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        builder: (context) {
                          return FractionallySizedBox(
                            heightFactor: 0.83, // 80% of screen height
                            child: BlocProvider.value(
                              value: context.read<ProjectsCubit>(),

                              child: BlocBuilder<OwnerTimelineCubit,
                                  OwnerTimelineState>(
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
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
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
                                              margin: const EdgeInsets.only(
                                                left: 5,
                                              ),
                                              width: 40,
                                              height: 40,
                                              decoration: BoxDecoration(
                                                color: context
                                                    .adaptiveContainerIconColor,
                                                //border: Border.all(color
                                                // : context.shimmerBase),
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
                                        const SizedBox(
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
                                                    child: ProjectListContent(
                                                      list: state
                                                          .filteredProjects,
                                                      length: state
                                                          .filteredProjects
                                                          .length,
                                                      isLoading: state
                                                          .isActiveClosedLoading,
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
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: context.adaptiveBackground,
                        border: Border.all(color: context.shimmerBase),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Assets.svg.icSearch.svg(
                          width: 24,
                          height: 24,
                          colorFilter: ColorFilter.mode(
                            context.onSurface,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  InkWell(
                    onTap: () {
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        builder: (context) {
                          return StatefulBuilder(
                            builder:
                                (
                                  BuildContext context,
                                  StateSetter setModalState,
                                ) {
                                  return FractionallySizedBox(
                                    heightFactor: 0.35,
                                    child: Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: Column(
                                        children: [
                                          TwoTextRowWidget(
                                            firstText:context.l10n.sortBy,
                                            secondText: context.l10n.reset,
                                            onTapSecond: () {
                                              context.read<OwnerTimelineCubit>().filterProjectsByStatus("All");
                                              setState(() => selectedValue = "Active");
                                              Navigator.pop(context);
                                            },
                                          ),
                                          const SizedBox(height: 10),
                                          CustomDepartmentWidget(
                                            selectedValue: _translate(context, selectedValue),
                                            title: '',
                                            onChanged: (val) {
                                              if (val != null) {
                                                final technicalKey = _reverseTranslate(context, val);
                                                setModalState(() => selectedValue = technicalKey);
                                                setState(() => selectedValue = technicalKey);
                                              }
                                            },
                                            options: technicalOptions.map((opt) => _translate(context, opt)).toList(),
                                          ),
                                          const Spacer(),
                                          PrimaryButton(
                                            onPressed: () {

                                              context.read<OwnerTimelineCubit>().filterProjectsByStatus(selectedValue);
                                              Navigator.pop(context);
                                            },
                                            text:context.l10n.apply,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                          );
                        },
                      );
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: context.adaptiveBackground,
                        border: Border.all(color: context.shimmerBase),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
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
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimens.f5XL),

            // ProjectListContent(
            //   isLoading: state.isActiveClosedLoading || state.isFiltering,
            //   list: (state.isActiveClosedLoading || state.isFiltering)
            //       ? List.generate(3, (_) => const ActiveClosedProjectsModelDataList(
            //       id: 0, name: '', status: '',
            //       totalTasks: 0, completedTasks: 0, completionPercentage: 0))
            //       : state.filteredProjects,
            //   length: (state.isActiveClosedLoading || state.isFiltering)
            //       ? 3
            //       : state.filteredProjects.length,
            // ),
            Column(
              children: projects.map((project) => Skeletonizer(
                enabled: isLoading,
                child: CustomProgressBarCard(
                  key: ValueKey(project?.id),
                  value: '${project?.completionPercentage}',
                  totalSteps: project?.totalTasks ?? 0,
                  currentStep: project?.completedTasks ?? 0,
                  loading: isLoading,
                  img: '',
                  progressGradient: const LinearGradient(
                    colors: [Color(0xFF2FEA9B), Color(0xFF7FDD53)],
                  ),
                  backgroundColor: const Color(0xFFF4F4F5),
                  name: project?.name ?? '',
                  status: project?.status ?? '',
                  onTap: () {
                    context.router.push(
                     ProjectDetailsRoute(project: project),
                        //TasksBoardRoute()
                    );
                  },
                ),
              )).toList(),
            ),

          ],
        );
      },
      listener: (BuildContext context, OwnerTimelineState state) {},
    );
  }
}
class ProjectListItemWidget extends StatelessWidget {
  const ProjectListItemWidget({
    required this.list,
    this.isLoading = false,
    this.length = 1,
    super.key,
  });

  final List<ActiveClosedProjectsModelDataList> list;
  final bool isLoading;
  final int length;

  @override
  Widget build(BuildContext context) {
    if (!isLoading && list.isEmpty) {
      return const EmptyWidget();
    }

    // ✅ Column بدل ListView
    return Column(
      children: List.generate(length, (index) {
        final project = list[index];
        return Skeletonizer(
          enabled: isLoading,
          child: CustomProgressBarCard(
            value: '${project.completionPercentage}',
            totalSteps: project.totalTasks!,
            currentStep: project.completedTasks!,
            loading: false,
            img: '',
            progressGradient: const LinearGradient(
              colors: [Color(0xFF2FEA9B), Color(0xFF7FDD53)],
            ),
            backgroundColor: const Color(0xFFF4F4F5),
            name: project.name!,
            status: project.status!,
            onTap: () {
              context.router.push(
                ProjectDetailsRoute(project: project),
              );
            },
          ),
        );
      }),
    );
  }
}
