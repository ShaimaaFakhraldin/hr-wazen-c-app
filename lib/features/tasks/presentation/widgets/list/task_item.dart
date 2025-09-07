import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:hr_wazen/features/tasks/domain/enums/task_status_enum.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/avatar/avatar_model.dart';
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
  final void Function(TaskStatusEnum)? onStatusChanged;

  @override
  State<TaskItem> createState() => _TaskItemState();
}

class _TaskItemState extends State<TaskItem> {
  late TaskStatusEnum _currentStatus;

  @override
  void initState() {
    super.initState();
    _currentStatus = widget.task.status;
  }

  @override
  Widget build(BuildContext context) {
    return MainCardWidget(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: _buildDateSection('15, اغسطس 2025')),
                Expanded(
                  child: GenericDropdownWidget<TaskStatusEnum>(
                    label: 'Status',
                    currentValue: _currentStatus,
                    items: TaskStatusEnum.values,
                    showLabel: false,
                    hint: 'Choose a status',
                    backgroundColor: const Color(0xFFF7B327),
                    textColorOnBackground: Colors.white,
                    labelIcon: const Icon(Icons.flag, size: 16),
                    itemBuilder: (TaskStatusEnum status) {
                      return Text(
                        status.getLocalizedTitle(context),
                        style: const TextStyle(
                          color: Color(0xFF666666),
                          fontSize: 13,
                          fontFamily: 'Bahij TheSansArabic',
                          fontWeight: FontWeight.w500,
                          height: 1.60,
                        ),
                      );
                    },
                    selectedItemBuilder: (TaskStatusEnum status) {
                      return Text(
                        status.getLocalizedTitle(context),
                        style: const TextStyle(
                          color: Color(0xFFFFFFFF),
                          fontSize: 13,
                          fontFamily: 'Bahij TheSansArabic',
                          fontWeight: FontWeight.w500,
                          height: 1.60,
                        ),
                      );
                    },
                    onChanged: (value) {},
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    start: 2,
                    top: 8,
                    end: 8,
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
                    child: const Text(
                      'تصميم شاشة "تفاصيل الطلب" الموارد البشرية',
                      textAlign: TextAlign.start,
                      style: TextStyle(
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

            const SizedBox(height: 10),

            const Text(
              'إعداد تصميم UI لشاشة تعرض تفاصيل طلبات الإجازة أو السلف، تشمل: نوع الطلب، حالة الموافقة، المرفقات، وتاريخ الإنشاء.',
              textAlign: TextAlign.start,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: TextStyle(
                color: Colors.black,
                fontSize: 10,
                fontFamily: 'Bahij TheSansArabic',
                fontWeight: FontWeight.w500,
                height: 1.60,
              ),
            ),

            const SizedBox(height: 10),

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
                  avatars: _convertUsersToAvatars(widget.task.assignedUsers),
                  onAddUser: () {},

                  onMoreAvatarTap: () {},
                ),
                const Spacer(),

                Row(
                  children: [
                    Assets.svg.icLink.svg(
                      width: 19,
                      height: 19,
                      colorFilter: widget.loading
                          ? ColorFilter.mode(
                              context.shimmerColor,
                              BlendMode.srcIn,
                            )
                          : null,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '1',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 5),
                Row(
                  children: [
                    Assets.svg.icChat.svg(
                      width: 19,
                      height: 19,
                      colorFilter: widget.loading
                          ? ColorFilter.mode(
                              context.shimmerColor,
                              BlendMode.srcIn,
                            )
                          : null,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '5',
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

  /// Convert UserModel list to AvatarModel list
  List<AvatarModel> _convertUsersToAvatars(List<AvatarModel> users) {
    return users
        .map(
          (user) => AvatarModel(
            id: user.id,
            name: user.name,
            imageUrl: user.imageUrl,
            backgroundColor: user.backgroundColor,
          ),
        )
        .toList();
  }

  Widget _buildDateSection(String data) {
    return Row(
      children: [
        Container(
          decoration: ShapeDecoration(
            color: const Color(0xFFEBF6F6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(7.43),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Assets.svg.icAlert.svg(
              width: 19,
              height: 19,
              colorFilter: ColorFilter.mode(
                widget.loading ? context.shimmerColor : const Color(0xFFF7B327),
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            data,
            style: context.labelMedium!.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}
