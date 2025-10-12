import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_constants.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';

import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/avatar/avatar_model.dart';
import 'package:hr_wazen/shared/avatar/avatar_section_widget.dart';
import 'package:hr_wazen/shared/project/directional_svg.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/widgets/GenericDropdownWidget.dart';

class TaskItem extends StatelessWidget {
  const TaskItem({
    required this.task,
    required this.onChangedStage,
    this.loading = false,
    super.key,
    this.onStatusChanged,
  });

  final TaskModel task;
  final bool loading;
  final void Function(AssignedUsersModel)? onStatusChanged;
  final void Function(StagesTaskModel stage) onChangedStage;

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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: DateSection(
                    data: task.startDate.toFormattedDate(
                      AppConstants.timeDateFormatPattern,
                    ),
                    loading: loading,
                  ),
                ),
                Expanded(
                  child: GenericDropdownWidget<StagesTaskModel>(
                    label: context.l10n.status,
                    currentValue: task.stage,
                    items: task.project!.stages,
                    showLabel: false,
                    hint: context.l10n.chooseAStatus,
                    backgroundColor: colorFromHex(task.stage!.color),
                    textColorOnBackground: Colors.white,
                    labelIcon: const Icon(Icons.flag, size: AppDimens.x3s),
                    itemBuilder: (StagesTaskModel status) => Text(
                      status.name,
                      style: const TextStyle(
                        color: Color(0xFF666666),
                        fontSize: 13,
                        fontFamily: 'Bahij TheSansArabic',
                        fontWeight: FontWeight.w500,
                        height: 1.60,
                      ),
                    ),
                    selectedItemBuilder: (StagesTaskModel status) => Text(
                      status.name,
                      style: const TextStyle(
                        color: Color(0xFFFFFFFF),
                        fontSize: 13,
                        fontFamily: 'Bahij TheSansArabic',
                        fontWeight: FontWeight.w500,
                        height: 1.60,
                      ),
                    ),
                    onChanged: (value) => onChangedStage(value!),
                  ),
                ),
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
                    task.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
              ],
            ),

            const SizedBox(height: AppDimens.x5s),

            /// Description
            Text(
              task.description,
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
                  const Spacer(),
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
            ),
          ],
        ),
      ),
    );
  }
}
