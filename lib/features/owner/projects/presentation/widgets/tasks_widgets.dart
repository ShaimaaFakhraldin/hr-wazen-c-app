import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:hr_wazen/features/tasks/data/models/project_model.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/list/empty_tasks_view.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/avatar/avatar_model.dart';
import 'package:hr_wazen/shared/avatar/avatar_section_widget.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/owner_chart/home_chart_scetion.dart';
import 'package:hr_wazen/shared/project/directional_svg.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class TasksWidget extends StatelessWidget {
  const TasksWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProjectsCubit, ProjectsState>(
        builder: (context, state) {
          final tasksCount = state.tasksCount;
          final allTasks = state.ownerTasks;
          return Column(
        children: [
            Skeletonizer(
            enabled: state.isLoadingTaskcount,
            child:Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IndicatorChart(
                    color: Color(0xFF3CBAB3),
                    title: 'مكتملة',
                    value: '${tasksCount!.closed}',
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  IndicatorChart(
                    color: Color(0xFFFFA726),
                    title: 'قيد التنفيذ',
                    value: '${tasksCount.active}',
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  IndicatorChart(
                    color: Color(0xFFE57373),
                    title: 'متأخرة',
                    value: '${tasksCount.notStarted}',
                  ),
                ],
              ),
              //  SizedBox(width: 10,),
              SizedBox(
                height: 175,
                width: 175,
                child: CircularChart(
                  data: [
                    ChartData('مكتملة',
                        double.parse(tasksCount.closed.toString()),
                        Color(0xFF3CBAB3)),
                    ChartData('قيد التنفيذ',
                        double.parse(tasksCount.active.toString()),
                        Color(0xFFFFA726)),
                    ChartData('متأخرة',
                        double.parse(tasksCount.notStarted.toString())
                        , Color(0xFFE57373)),
                  ],
                  centerText: '',
                  innerRadius: '65%',
                  cornerStyle: CornerStyle.bothFlat,
                  textStyle: context.labelSmall!.copyWith(
                    color: context.adaptiveText,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          )),
          const SizedBox(
            height: 30,
          ),
          SectionTitleContainerHeader(
            title: 'المهام',
            subtitle: 'تعرّف على تفاصيل مشاريع شركتك',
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
                    Assets.svg.calendar.svg(
                      width: 32,
                      height: 32,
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
                  child:   Center(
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
          const SizedBox(
            height: 19,
          ),
          TaskItemsWidget(
            tasks: state.isLoadingTasksList
                ? List.generate(2, (_) => TaskModel(
              id: 0,
              name: '',
              description: '',
              startDate: '',
              endDate: '',
              comments: [],
              attachments: [],
              project: ProjectModel(name: ''),
            )) // عدد السكيليتونز
                : allTasks,
            loading: state.isLoadingTasksList,
          ),
      //     const TaskItemWidget(
      //       task: TaskModel(
      //         id: 3,
      //         companyId: 1895,
      //         stageId: 1,
      //         ///stage: [],
      //         name: "تصميم شاشة \"تفاصيل الطلب\" الموارد البشرية",
      //         description: "إعداد تصميم UI لشاشة تعرض تفاصيل طلبات الإجازة أو السلف، تشمل: نوع الطلب، حالة الموافقة، المرفقات، وتاريخ الإنشاء.",
      //         startDate: "2025-09-16",
      //         endDate: "2025-09-16",
      //         priority: "منخفض",
      //         comments: [
      //           CommentModel(
      //            id: 6,
      // ),
      //
      //
      //         ],
      //       ),
      //     )
        ],
      ) ;},
    listener: (BuildContext context, ProjectsState state) {  },);
  }
  // String safeCount(List<TasksCountModelData?>? list, int index) {
  //   if (list == null || list.length <= index) return "0";
  //   final item = list[index];
  //   return item?.count?.toString() ?? "0";
  // }
}
class TaskItemsWidget extends StatelessWidget {
  const TaskItemsWidget({
    required this.tasks,
   // required this.onChangedStage,
    this.loading = false,
    super.key,
  //  this.onStatusChanged,
  });

   final List<TaskModel>  tasks;
  final bool loading;
  // final void Function(AssignedUsersModel)? onStatusChanged;
  // final void Function(StagesTaskModel stage) onChangedStage;

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const EmptyTasksView();
    }
    return  ListView.builder(
          padding: const EdgeInsets.symmetric(
            vertical: AppDimens.x4s,
            horizontal: AppDimens.x4s,
          ),
          itemCount: tasks.length,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final task = tasks[index];
            return Skeletonizer(
                enabled: loading,
                child: MainCardWidget(
              child: InkWell(
                borderRadius: BorderRadius.circular(AppDimens.x3s),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// Header Row
                    Row(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 15,
                              backgroundColor: Colors.transparent,
                              child: Assets.images.profile.image(),
                            ),
                            SizedBox(width: 2,),
                            Text(
                              task.project!.name.isNotEmpty ? task.project!.name : context.l10n
                                  .noNameFound,
                              textAlign: TextAlign.start,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: context.labelMedium?.copyWith(
                                fontSize: 14,
                                fontFamily: 'Rubik-Medium',
                                //  color: const Color(0xFF222222),
                                fontWeight: FontWeight.w600,
                                height: 1.71,
                              ),
                            ),
                          ],
                        ),
                        // SizedBox(width: 5,),
                        Spacer(),
                        Row(
                          children: [
                            SvgPicture.asset(
                              Assets.svg.icAlert.path, width: AppDimens.f2XL,
                              height: AppDimens.f2XL,
                              colorFilter: ColorFilter.mode(
                                loading ? context.shimmerColor : const Color(
                                    0xFFFF6969),
                                BlendMode.srcIn,
                              ),),
                            SizedBox(width: 2,),
                            Text(task.startDate,
                              style: context.labelMedium!.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                fontFamily: 'Rubik-Medium',
                              ),
                            ),
                          ],
                        )

                      ],
                    ),

                    const SizedBox(height: AppDimens.x5s),

                    /// Title Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsetsDirectional.only(
                            start: AppDimens.x6s,
                            top: AppDimens.x5s,
                            end: AppDimens.x5s,
                          ),
                          child: DirectionalSvg(
                            assetName: Assets.svg.icHighLight.path,
                            size: 19,
                            colorFilter: loading
                                ? ColorFilter.mode(
                              context.shimmerColor,
                              BlendMode.srcIn,
                            )
                                : null,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            task.name.isNotEmpty ? task.name : context.l10n
                                .noNameFound,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.start,
                            style: context.labelMedium?.copyWith(
                              fontSize: 14,
                              //   color: Colors.black
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppDimens.x5s),

                    /// Description
                    Text(
                      task.description.isNotEmpty
                          ? task.description
                          : context.l10n.noDateFound, textAlign: TextAlign.start,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: context.labelMedium?.copyWith(
                        fontSize: 10,
                        // color: Colors.black,
                        fontWeight: FontWeight.w500,
                        height: 1.60,
                      ),
                    ),

                    const SizedBox(height: AppDimens.x5s),

                    Flexible(
                      child: Row(
                        children: [
                          Expanded(
                            child: AvatarSectionWidget(
                              addButtonColor: Colors.white,
                              borderWidth: 1.2,
                              avatarSize: 28,
                              addButtonBoarderColor: context.primary,
                              moreAvatarColor: context.primary,
                              moreBorderColor: context.primary,
                              userBorderColor: Colors.transparent,
                              maxVisibleAvatars: task.comments.length > 3
                                  ? 3
                                  : task.comments.length,
                              avatars: task.comments
                                  .map(
                                    (user) =>
                                    AvatarModel(
                                      id: '${user.auther?.id}',
                                      name: user.auther?.username ?? 'Wazen',
                                      imageUrl: user.auther?.avatarUrl,
                                    ),
                              )
                                  .toList(),
                              onAddUser: () {},
                              onMoreAvatarTap: () {},
                            ),
                          ),
                          Row(
                            children: [
                              Assets.svg.icLink.svg(
                                width: AppDimens.f2XL,
                                height: AppDimens.f2XL,
                                colorFilter: loading
                                    ? ColorFilter.mode(
                                  context.shimmerColor,
                                  BlendMode.srcIn,
                                )
                                    : null,
                              ),
                              const SizedBox(width: AppDimens.x5s),
                              Text(
                                task.attachments.length.toString(),
                                style: context.labelMedium?.copyWith(
                                  fontSize: 14,
                                  color: context.labelMedium?.color?.withValues(
                                    alpha: .5,
                                  ),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: AppDimens.x6s),
                          Row(
                            children: [
                              Assets.svg.icChat.svg(
                                width: AppDimens.f2XL,
                                height: AppDimens.f2XL,
                                colorFilter: loading
                                    ? ColorFilter.mode(
                                  context.shimmerColor,
                                  BlendMode.srcIn,
                                )
                                    : null,
                              ),
                              const SizedBox(width: AppDimens.x5s),
                              Text(
                                task.comments.length.toString(),
                                style: context.labelMedium?.copyWith(
                                  fontSize: 14,
                                  color: context.labelMedium?.color?.withValues(
                                    alpha: .5,
                                  ),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ));
          });
  }
}