import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_model.dart';
import 'package:hr_wazen/features/tasks/data/models/stages_task_model.dart';
import 'package:hr_wazen/features/tasks/data/models/task_form_request_model.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/list/task_item.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/timeline_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/avatar/avatar_model.dart';
import 'package:hr_wazen/shared/avatar/avatar_section_widget.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/owner_chart/home_chart_scetion.dart';
import 'package:hr_wazen/shared/project/directional_svg.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class TasksWidget extends StatelessWidget {
  const TasksWidget({super.key});

  @override
  Widget build(BuildContext context) {
   // final timeLineModel = context.watch<TimelineCubit>().timeLineModel;
    return Column(
      children: [
         Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IndicatorChart(
                  color: Color(0xFF3CBAB3),
                  title: 'مكتملة',
                  value: '15,190',
                ),
                SizedBox(
                  height: 20,
                ),
                IndicatorChart(
                  color: Color(0xFFFFA726),
                  title: 'قيد التنفيذ',
                  value: '13,020',
                ),
                SizedBox(
                  height: 20,
                ),
                IndicatorChart(
                  color: Color(0xFFE57373),
                  title: 'معلقة',
                  value: '2,190',
                ),
              ],
            ),
            //  SizedBox(width: 10,),
            SizedBox(
              height: 175,
              width: 175,
              child: CircularChart(
                data: [
                  ChartData('مبيعات', 15190, Color(0xFF3CBAB3)),
                  ChartData('استثمار', 13020, Color(0xFFFFA726)),
                  ChartData('أخرى', 2590, Color(0xFFE57373)),
                ],
                centerText: '65%',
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
        ),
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
        // TaskItemWidget(
        //   task: timeLineModel.task!,
        //   // onChangedStage: (StagesTaskModel stage) {
        //   //   context.read<TimelineCubit>().updateTaskData(
        //   //     TaskFormRequestModel(
        //   //       stageId: stage.id,
        //   //       taskId: timeLineModel.task!.id,
        //   //     ),
        //   //   );
        //   // },
        // ),
        const TaskItemWidget(
          task: TaskModel(
            id: 3,
            companyId: 1895,
            stageId: 1,
            ///stage: [],
            name: "تصميم شاشة \"تفاصيل الطلب\" الموارد البشرية",
            description: "إعداد تصميم UI لشاشة تعرض تفاصيل طلبات الإجازة أو السلف، تشمل: نوع الطلب، حالة الموافقة، المرفقات، وتاريخ الإنشاء.",
            startDate: "2025-09-16",
            endDate: "2025-09-16",
            priority: "منخفض",
            comments: [
              CommentModel(
               id: 6,
    ),


            ],
          ),
        )
      ],
    );
  }
}
class TaskItemWidget extends StatelessWidget {
  const TaskItemWidget({
    required this.task,
   // required this.onChangedStage,
    this.loading = false,
    super.key,
  //  this.onStatusChanged,
  });

   final TaskModel task;
  final bool loading;
  // final void Function(AssignedUsersModel)? onStatusChanged;
  // final void Function(StagesTaskModel stage) onChangedStage;

  @override
  Widget build(BuildContext context) {
    return MainCardWidget(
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
                      'مشروع الملكية الفكرية',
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
                   SvgPicture.asset(Assets.svg.icAlert.path,  width: AppDimens.f2XL,
                     height: AppDimens.f2XL,colorFilter:ColorFilter.mode(
                         loading ? context.shimmerColor : const Color(0xFFFF6969),
                         BlendMode.srcIn,
                       ), ),
                   SizedBox(width: 2,),
                   Text(
                     '15 اغسطس 2025',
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
                    task.name.isNotEmpty ? task.name : context.l10n.noNameFound,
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
              task.description,
              textAlign: TextAlign.start,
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
                            (user) => AvatarModel(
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
    );
  }
}