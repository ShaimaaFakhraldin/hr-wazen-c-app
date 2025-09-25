import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_constants.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';

import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/avatar/avatar_section_widget.dart';
import 'package:hr_wazen/shared/project/directional_svg.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/widgets/GenericDropdownWidget.dart';

class TaskItem extends StatefulWidget {
  const TaskItem({
    required this.task,
    this.loading = false,
    super.key,
    this.onStatusChanged,
  });

  final TaskModel task;
  final bool loading;
  final void Function(AssignedUsersModel)? onStatusChanged;

  @override
  State<TaskItem> createState() => _TaskItemState();
}

class _TaskItemState extends State<TaskItem> {
  late StagesTaskModel _currentStatus;

  @override
  void initState() {
    super.initState();
    _currentStatus = widget.task.project!.stages.firstWhere((stage) {
      return stage.id == widget.task.stageId;
    }, orElse: () => widget.task.project!.stages.first);
  }

  @override
  Widget build(BuildContext context) {
    return MainCardWidget(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppDimens.x3s),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: DateSection(
                    data: widget.task.startDate.toFormattedDate(
                      AppConstants.timeDateFormatPattern,
                    ),
                    loading: widget.loading,
                  ),
                ),
                Expanded(
                  child: GenericDropdownWidget<StagesTaskModel>(
                    label: context.l10n.status,
                    currentValue: _currentStatus,
                    items: widget.task.project!.stages,
                    showLabel: false,
                    hint: context.l10n.chooseAStatus,
                    backgroundColor: colorFromHex(_currentStatus.color),
                    textColorOnBackground: Colors.white,
                    labelIcon: const Icon(Icons.flag, size: AppDimens.x3s),
                    itemBuilder: (StagesTaskModel status) {
                      return Text(
                        status.name,
                        style: const TextStyle(
                          color: Color(0xFF666666),
                          fontSize: 13,
                          fontFamily: 'Bahij TheSansArabic',
                          fontWeight: FontWeight.w500,
                          height: 1.60,
                        ),
                      );
                    },
                    selectedItemBuilder: (StagesTaskModel status) {
                      return Text(
                        status.name,
                        style: const TextStyle(
                          color: Color(0xFFFFFFFF),
                          fontSize: 13,
                          fontFamily: 'Bahij TheSansArabic',
                          fontWeight: FontWeight.w500,
                          height: 1.60,
                        ),
                      );
                    },
                    onChanged: (value) {
                      ///TODO send to backEnd
                      setState(() {
                        _currentStatus = value!;
                      });
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppDimens.x5s),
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
                    colorFilter: widget.loading
                        ? ColorFilter.mode(
                            context.shimmerColor,
                            BlendMode.srcIn,
                          )
                        : null,
                  ),
                ),

                // const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      widget.task.name,
                      textAlign: TextAlign.start,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Bahij TheSansArabic',
                        fontWeight: FontWeight.w500,
                        height: 1.50,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppDimens.x5s),

            Text(
              widget.task.description ?? context.l10n.noDescription,
              textAlign: TextAlign.start,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 10,
                fontFamily: 'Bahij TheSansArabic',
                fontWeight: FontWeight.w500,
                height: 1.60,
              ),
            ),

            const SizedBox(height: AppDimens.x5s),

            Row(
              children: [
                AvatarSectionWidget(
                  addButtonColor: Colors.white,
                  borderWidth: 1.2,
                  avatarSize: 28,
                  addButtonBoarderColor: context.primary,
                  moreAvatarColor: context.primary,
                  moreBorderColor: context.primary,
                  userBorderColor: Colors.transparent,
                  avatars: AssignedUsersModel.convertUsersToAvatars(
                    widget.task.assignedUsers,
                  ),
                  onAddUser: () {},
                  onMoreAvatarTap: () {},
                ),
                const Spacer(),

                Row(
                  children: [
                    Assets.svg.icLink.svg(
                      width: AppDimens.x8s,
                      height: AppDimens.x8s,
                      colorFilter: widget.loading
                          ? ColorFilter.mode(
                              context.shimmerColor,
                              BlendMode.srcIn,
                            )
                          : null,
                    ),
                    const SizedBox(width: AppDimens.x5s),
                    Text(
                      widget.task.attachments.length.toString(),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: AppDimens.x6s),
                Row(
                  children: [
                    Assets.svg.icChat.svg(
                      width: AppDimens.x8s,
                      height: AppDimens.x8s,
                      colorFilter: widget.loading
                          ? ColorFilter.mode(
                              context.shimmerColor,
                              BlendMode.srcIn,
                            )
                          : null,
                    ),
                    const SizedBox(width: AppDimens.x5s),
                    Text(
                      widget.task.comments.length.toString(),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }


}
