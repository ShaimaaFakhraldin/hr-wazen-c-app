import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/two_text_row_widget.dart';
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
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class TasksWidget extends StatelessWidget {
  const TasksWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final projectCubit = context.read<ProjectsCubit>();

    return BlocConsumer<ProjectsCubit, ProjectsState>(
        builder: (context, state) {
          final tasksCount = state.tasksCount;
          final allTasks = state.ownerTasks;
          return Column(
        children: [
            Skeletonizer(
            enabled: state.isLoadingTaskcount,
            child:_taskCountSection(tasksCount:tasksCount)),
          const SizedBox(
            height: 30,
          ),
          SectionTitleContainerHeader(
            title: context.l10n.tasks,
            subtitle: context.l10n.discoverCompanyProjectsDetails,
            widget: Row(
              children: [
                InkWell(
                  onTap: projectCubit.toggleCalendar
                  ,child: Container(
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
                ),
                const SizedBox(
                  width: 10,
                ),
                InkWell(
                  onTap:(){
                    //show filter bottomsheet
                    _showBottomSheetMenu(context,projectCubit);
                  },
                  child: Container(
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
                ),

              ],
            ),
          ),
          const SizedBox(
            height: 19,
          ),
          if (state.showCalendar)
            _showCalender(context, projectCubit),

          // TaskItemsWidget(
          //   tasks: state.isLoadingTasksList
          //       ? List.generate(2, (_) => const TaskModel(
          //     id: 0,
          //     name: '',
          //     description: '',
          //     startDate: '',
          //     endDate: '',
          //     comments: [],
          //     attachments: [],
          //     project: ProjectModel(name: ''),
          //   ))
          //       : _allTasks,
          //   loading: state.isLoadingTasksList,
          // ),
          if (state.isLoadingTasksList)
            Column(
              children: List.generate(2, (_) => const Skeletonizer(
                child: _TaskItemCard(task: TaskModel(
                  project: ProjectModel(),), loading: true),
              )),
            )
          else if (allTasks.isEmpty)
            const EmptyTasksView()
          else
            Column(
              children: allTasks.map((task) => _TaskItemCard(
                key: ValueKey(task.id),
                task: task,
                loading: false,
              )).toList(),
            ),


        ],
      ) ;},
    listener: ( context,  state) {  },);
  }
void _showBottomSheetMenu(BuildContext context,ProjectsCubit projectCubit) {
   // final cubit = context.read<ProjectsCubit>();

    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: context.surface, // Ensure it matches your theme
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Wrap content height
              children: [
                // Drag Handle
                Container(
                  width: 32, height: 4,
                  decoration: BoxDecoration(
                    color: context.shimmerBase,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                // Text(
                //   context.l10n.chooseAction,
                //   style: context.labelMedium?.copyWith(fontWeight: FontWeight.bold),
                // ),
                // const SizedBox(height: 10),
                TwoTextRowWidget(
                  firstText: context.l10n.sortBy,
                  secondText: context.l10n.reset,
                  onTapSecond: () {
                    projectCubit.onDateSelected(
                        projectCubit.selectedDate,'');
                  //  cubit.applyFilter(null, perPage);
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 10),
                ListTile(
                  leading: const Icon(Icons.check_circle_outline, color: Colors.green),
                  title: Text(context.l10n.tasksCompleted),
                  onTap: () {
                    projectCubit.onDateSelected(
                        projectCubit.selectedDate,'closed');
                    // cubit.updateDocumentStatus(DocumentForm(id: documentId, action: 'reject'));
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.check_circle_outline,
                      color: Color(0xFFFFA726)),
                  title: Text(context.l10n.tasksInProgress),
                  onTap: () {
                    projectCubit.onDateSelected(
                        projectCubit.selectedDate,'active');
                    // cubit.updateDocumentStatus(DocumentForm(id: documentId, action: 'approve'));
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.check_circle_outline,
                      color: Color(0xFFE57373)),
                  title: Text(context.l10n.tasksDelayed),
                  onTap: () {
                    projectCubit.onDateSelected(
                        projectCubit.selectedDate,'not_started');
                    // cubit.updateDocumentStatus(DocumentForm(id: documentId, action: 'approve'));
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
 Widget _showCalender(BuildContext context, ProjectsCubit projectCubit
  ){
    return DateSelectorWidget(
      selectedDate: projectCubit.selectedDate,
      onDateSelected: (date, focusedDay) {
        projectCubit.onDateSelected(date,"");
      },
      backgroundColor: context.primary,
      textColor: Colors.white,
      lange: context.l10n.localeName,
      events: TaskModel.getEventsMap(projectCubit.allTasks),
      eventDateKey: 'startDate',
      eventsColorList: TaskModel.getStatusColorList(
          projectCubit.allTasks),
    );
 }
}
class _TaskItemCard extends StatelessWidget {
  const _TaskItemCard({
    required this.task, required this.loading, super.key,
  });

  final TaskModel task;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap:(){
        //show filter bottomsheet
      //  _showBottomSheetMenu(context,projectCubit);

      },
      child: Container(
        margin: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: context.adaptiveBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xff9B9B9B).withValues(alpha: 0.15),
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppDimens.x3s),
          onTap: () {
            context.router.push(
              TaskDetailsWidgetRoute(taskId: task.id),
            );
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Header: Project name + Stage tag ---
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 4, horizontal: 5),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.transparent,
                            child: Assets.images.profile.image(),
                          ),
                          const SizedBox(width: 2),
                          Expanded( // ✅ منع overflow في اسم المشروع
                            child: Text(
                              task.project?.name.isNotEmpty == true
                                  ? task.project!.name
                                  : context.l10n.noNameFound,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: context.labelMedium?.copyWith(
                                fontSize: 14,
                                fontFamily: 'Rubik-Medium',
                                fontWeight: FontWeight.w600,
                                height: 1.71,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    width: 93,
                    height: 30,
                    decoration: BoxDecoration(
                      color: colorFromHex(task.stage?.color ?? '#ffffff'),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(13),
                        bottomRight: Radius.circular(16),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        task.stage?.name ?? '',
                        style: const TextStyle(
                            color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppDimens.x5s),

              // --- Start Date ---
              Padding(
                padding:
                const EdgeInsets.symmetric(vertical: 4, horizontal: 5),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      Assets.svg.icAlert.path,
                      width: AppDimens.f2XL,
                      height: AppDimens.f2XL,
                      colorFilter: ColorFilter.mode(
                        loading
                            ? context.shimmerColor
                            : const Color(0xFFFF6969),
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 2),
                    Text(
                      task.startDate,
                      style: context.labelMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        fontFamily: 'Rubik-Medium',
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppDimens.x5s),

              // --- Task Title ---
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 4, horizontal: 5),
                    child: DirectionalSvg(
                      assetName: Assets.svg.icHighLight.path,
                      size: 19,
                      colorFilter: loading
                          ? ColorFilter.mode(
                          context.shimmerColor, BlendMode.srcIn)
                          : null,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      task.name.isNotEmpty
                          ? task.name
                          : context.l10n.noNameFound,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.labelMedium?.copyWith(fontSize: 14),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppDimens.x5s),

              // --- Description ---
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 5),
                child: Text(
                  task.description.isNotEmpty
                      ? task.description
                      : context.l10n.noDateFound,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: context.labelMedium?.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    height: 1.60,
                  ),
                ),
              ),

              const SizedBox(height: AppDimens.x5s),

              // --- Assigned Users ---
              // ✅ مفيش Flexible جوا Padding - ده كان سبب الـ crash
              Padding(
                padding: const EdgeInsets.symmetric(
                    vertical: 5, horizontal: 5),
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
                        maxVisibleAvatars:
                        task.assignedUsers.length > 3
                            ? 3
                            : task.assignedUsers.length,
                        avatars: task.assignedUsers
                            .map(
                              (user) => AvatarModel(
                            id: '${user.id}',
                            name: user.firstName ?? 'Wazen',
                            imageUrl: user.avatar,
                          ),
                        )
                            .toList(),
                        onAddUser: () {},
                        onMoreAvatarTap: () {},
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// class TaskItemsWidget extends StatelessWidget {
//   const TaskItemsWidget({
//     required this.tasks,
//    // required this.onChangedStage,
//     this.loading = false,
//     super.key,
//   //  this.onStatusChanged,
//   });
//
//    final List<TaskModel>  tasks;
//   final bool loading;
//   // final void Function(AssignedUsersModel)? onStatusChanged;
//   // final void Function(StagesTaskModel stage) onChangedStage;
//
//   @override
//   Widget build(BuildContext context) {
//     if (tasks.isEmpty) {
//       return const EmptyTasksView();
//     }
//     return  ListView.builder(
//           padding: const EdgeInsets.symmetric(
//             vertical: AppDimens.x4s,
//             horizontal: AppDimens.x4s,
//           ),
//           itemCount: tasks.length,
//           physics: const NeverScrollableScrollPhysics(),
//           shrinkWrap: true,
//           itemBuilder: (context, index) {
//             final task = tasks[index];
//             return Skeletonizer(
//                 enabled: loading,
//                 child: Container(
//                   margin: const EdgeInsets.all(5),
//                     decoration: BoxDecoration(
//                       color: context.adaptiveBackground,
//                       borderRadius: BorderRadius.circular(16),
//                       border: Border.all(
//                         color: const Color(0xff9B9B9B).withValues(alpha: 0.15),
//                       ),
//                     ),
//                     child: InkWell(
//                 borderRadius: BorderRadius.circular(AppDimens.x3s),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Expanded(
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(
//                               vertical: 4,
//                               horizontal: 5,
//                             ),
//                             child: Row(
//                               children: [
//                                 CircleAvatar(
//                                   radius: 15,
//                                   backgroundColor: Colors.transparent,
//                                   child: Assets.images.profile.image(),
//                                 ),
//                                 const SizedBox(width: 2,),
//                                 Text(
//                                   task.project!.name.isNotEmpty ? task.project!.name : context.l10n
//                                       .noNameFound,
//                                   textAlign: TextAlign.start,
//                                   overflow: TextOverflow.ellipsis,
//                                   maxLines: 1,
//                                   style: context.labelMedium?.copyWith(
//                                     fontSize: 14,
//                                     fontFamily: 'Rubik-Medium',
//                                     //  color: const Color(0xFF222222),
//                                     fontWeight: FontWeight.w600,
//                                     height: 1.71,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                         Container(
//                           width: 93,
//                           height: 30,
//                           decoration: BoxDecoration(
//                             color: colorFromHex(task.stage?.color ?? '#ffffff') ,
//                             borderRadius: const BorderRadius.only(
//                               topLeft: Radius.circular(13),
//                               bottomRight: Radius.circular(16),
//                             ),
//                           ),
//                           child: Center(
//                             child: Text(
//                               task.stage?.name ??'',
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     /// Header Row
//                     // Row(
//                     //   children: [
//                     //     Row(
//                     //       children: [
//                     //         CircleAvatar(
//                     //           radius: 15,
//                     //           backgroundColor: Colors.transparent,
//                     //           child: Assets.images.profile.image(),
//                     //         ),
//                     //         SizedBox(width: 2,),
//                     //         Text(
//                     //           task.project!.name.isNotEmpty ? task.project!.name : context.l10n
//                     //               .noNameFound,
//                     //           textAlign: TextAlign.start,
//                     //           overflow: TextOverflow.ellipsis,
//                     //           maxLines: 1,
//                     //           style: context.labelMedium?.copyWith(
//                     //             fontSize: 14,
//                     //             fontFamily: 'Rubik-Medium',
//                     //             //  color: const Color(0xFF222222),
//                     //             fontWeight: FontWeight.w600,
//                     //             height: 1.71,
//                     //           ),
//                     //         ),
//                     //       ],
//                     //     ),
//                     //     // SizedBox(width: 5,),
//                     //     Spacer(),
//                     //         _buildTypeTag(task.stage?.name,
//                     //         colorFromHex(task.stage?.color ?? '#ffffff')),
//                     //     // Row(
//                     //     //   children: [
//                     //     //     SvgPicture.asset(
//                     //     //       Assets.svg.icAlert.path, width: AppDimens.f2XL,
//                     //     //       height: AppDimens.f2XL,
//                     //     //       colorFilter: ColorFilter.mode(
//                     //     //         loading ? context.shimmerColor : const Color(
//                     //     //             0xFFFF6969),
//                     //     //         BlendMode.srcIn,
//                     //     //       ),),
//                     //     //     SizedBox(width: 2,),
//                     //     //     Text(task.startDate,
//                     //     //       style: context.labelMedium!.copyWith(
//                     //     //         fontWeight: FontWeight.w400,
//                     //     //         fontSize: 12,
//                     //     //         fontFamily: 'Rubik-Medium',
//                     //     //       ),
//                     //     //     ),
//                     //     //   ],
//                     //     // )
//                     //
//                     //   ],
//                     // ),
//
//                     const SizedBox(height: AppDimens.x5s),
//                        Padding(
//                         padding: const EdgeInsets.symmetric(
//                           vertical: 4,
//                           horizontal: 5,
//                         ),child:Row(
//                       children: [
//                         SvgPicture.asset(
//                           Assets.svg.icAlert.path, width: AppDimens.f2XL,
//                           height: AppDimens.f2XL,
//                           colorFilter: ColorFilter.mode(
//                             loading ? context.shimmerColor : const Color(
//                                 0xFFFF6969),
//                             BlendMode.srcIn,
//                           ),),
//                         SizedBox(width: 2,),
//                         Text(task.startDate,
//                           style: context.labelMedium!.copyWith(
//                             fontWeight: FontWeight.w400,
//                             fontSize: 12,
//                             fontFamily: 'Rubik-Medium',
//                           ),
//                         ),
//                       ],
//                     )),
//                     const SizedBox(height: AppDimens.x5s),
//                     /// Title Row
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                        Padding(
//                           padding: const EdgeInsets.symmetric(
//                             vertical: 4,
//                             horizontal: 5,
//                           ),
//                           child: DirectionalSvg(
//                             assetName: Assets.svg.icHighLight.path,
//                             size: 19,
//                             colorFilter: loading
//                                 ? ColorFilter.mode(
//                               context.shimmerColor,
//                               BlendMode.srcIn,
//                             )
//                                 : null,
//                           ),
//                         ),
//                         Expanded(
//                           child: Text(
//                             task.name.isNotEmpty ? task.name : context.l10n
//                                 .noNameFound,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             textAlign: TextAlign.start,
//                             style: context.labelMedium?.copyWith(
//                               fontSize: 14,
//                               //   color: Colors.black
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     const SizedBox(height: AppDimens.x5s),
//
//                     /// Description
//                     Text(
//                       task.description.isNotEmpty
//                           ? task.description
//                           : context.l10n.noDateFound, textAlign: TextAlign.start,
//                       overflow: TextOverflow.ellipsis,
//                       maxLines: 2,
//                       style: context.labelMedium?.copyWith(
//                         fontSize: 10,
//                         // color: Colors.black,
//                         fontWeight: FontWeight.w500,
//                         height: 1.60,
//                       ),
//                     ),
//
//                     const SizedBox(height: AppDimens.x5s),
//
//                     Padding(
//                           padding: const EdgeInsets.symmetric(
//                             vertical: 5,
//                             horizontal: 5,
//                           ),
//                       child: Row(
//                         children: [
//                           Expanded(
//                             child: AvatarSectionWidget(
//                               addButtonColor: Colors.white,
//                               borderWidth: 1.2,
//                               avatarSize: 28,
//                               addButtonBoarderColor: context.primary,
//                               moreAvatarColor: context.primary,
//                               moreBorderColor: context.primary,
//                               userBorderColor: Colors.transparent,
//                               maxVisibleAvatars: task.assignedUsers.length > 3
//                                   ? 3
//                                   : task.assignedUsers.length,
//                               avatars: task.assignedUsers
//                                   .map(
//                                     (user) =>
//                                     AvatarModel(
//                                       id: '${user.id}',
//                                       name: user.firstName ?? 'Wazen',
//                                       imageUrl: user.avatar,
//                                     ),
//                               )
//                                   .toList(),
//                               onAddUser: () {},
//                               onMoreAvatarTap: () {},
//                             ),
//                           ),
//                           // Row(
//                           //   children: [
//                           //     Assets.svg.icLink.svg(
//                           //       width: AppDimens.f2XL,
//                           //       height: AppDimens.f2XL,
//                           //       colorFilter: loading
//                           //           ? ColorFilter.mode(
//                           //         context.shimmerColor,
//                           //         BlendMode.srcIn,
//                           //       )
//                           //           : null,
//                           //     ),
//                           //     const SizedBox(width: AppDimens.x5s),
//                           //     Text(
//                           //       task.attachments.length.toString(),
//                           //       style: context.labelMedium?.copyWith(
//                           //         fontSize: 14,
//                           //         color: context.labelMedium?.color?.withValues(
//                           //           alpha: .5,
//                           //         ),
//                           //         fontWeight: FontWeight.w500,
//                           //       ),
//                           //     ),
//                           //   ],
//                           // ),
//                           // const SizedBox(width: AppDimens.x6s),
//                           // Row(
//                           //   children: [
//                           //     Assets.svg.icChat.svg(
//                           //       width: AppDimens.f2XL,
//                           //       height: AppDimens.f2XL,
//                           //       colorFilter: loading
//                           //           ? ColorFilter.mode(
//                           //         context.shimmerColor,
//                           //         BlendMode.srcIn,
//                           //       )
//                           //           : null,
//                           //     ),
//                           //     const SizedBox(width: AppDimens.x5s),
//                           //     Text(
//                           //       task.comments.length.toString(),
//                           //       style: context.labelMedium?.copyWith(
//                           //         fontSize: 14,
//                           //         color: context.labelMedium?.color?.withValues(
//                           //           alpha: .5,
//                           //         ),
//                           //         fontWeight: FontWeight.w500,
//                           //       ),
//                           //     ),
//                           //   ],
//                           // ),
//
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ));
//           });
//   }
//   Widget _buildTypeTag(String? Shipment,Color color) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.end,
//       children: <Widget>[
//         Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//             decoration:  BoxDecoration(
//               color: color,
//               borderRadius: const BorderRadiusDirectional.only(
//                 topEnd: Radius.circular(16),
//                 bottomStart: Radius.circular(16),
//               ),
//             ),
//             child: Text("$Shipment",
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             )
//         ),
//       ],
//     );
//   }
// }
class _taskCountSection extends StatelessWidget {
   _taskCountSection({ required this.tasksCount, super.key});
  TasksCountModelData? tasksCount;

  @override
  Widget build(BuildContext context) {
    final closed = tasksCount?.closed ?? 0;
    final active = tasksCount?.active ?? 0;
    final lateTasks = tasksCount?.notStarted ?? 0;
    final closedPercentage = tasksCount?.closePercent ?? 0;
    final activePercentage = tasksCount?.activePercent ?? 0;
    final lateTasksPercentage = tasksCount?.notStartedPercent ?? 0;
    final maxValue = [closedPercentage, activePercentage, lateTasksPercentage].reduce((a, b) => a > b ? a : b);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IndicatorChart(
              color: Color(0xFF3CBAB3),
              title: context.l10n.tasksCompleted,
              value: '$closed',
            ),
            SizedBox(
              height: 20,
            ),
            IndicatorChart(
              color: Color(0xFFFFA726),
              title: context.l10n.tasksInProgress,
              value: '$active',
            ),
            SizedBox(
              height: 20,
            ),
            IndicatorChart(
              color: Color(0xFFE57373),
              title: context.l10n.tasksDelayed,
              value: '$lateTasks',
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
                  double.parse(closed.toString()),
                  Color(0xFF3CBAB3)),
              ChartData('قيد التنفيذ',
                  double.parse(active.toString()),
                  Color(0xFFFFA726)),
              ChartData('متأخرة',
                  double.parse(lateTasks.toString())
                  , Color(0xFFE57373)),
            ],
            centerText: "${maxValue.toStringAsFixed(0)}%",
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
    );
  }

}
