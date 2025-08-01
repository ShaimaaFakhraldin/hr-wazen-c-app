import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/avatar/avatar_model.dart';
import 'package:hr_wazen/shared/avatar/avatar_section_widget.dart';

/// A card widget that displays task information with dropdown status selector
class TaskCard extends StatefulWidget {
  const TaskCard({
    required this.task,
    this.loading = false,
    super.key,
    this.onTap,
    this.onStatusChanged,
  });
  final TaskModel task;
  final bool loading;
  final VoidCallback? onTap;
  final void Function(TaskStatus)? onStatusChanged;

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  late TaskStatus _currentStatus;

  @override
  void initState() {
    super.initState();
    _currentStatus = widget.task.status;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        shadows: const [
          BoxShadow(color: Color(0x269B9B9B), blurRadius: 5, spreadRadius: 1),
        ],
      ),
      margin: const EdgeInsets.only(left: 20, right: 20, bottom: 12),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top row: Status dropdown and date
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [_buildDateSection(), _buildStatusDropdown()],
              ),

              const SizedBox(height: 10),
              // Title row with arrow
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationY(math.pi),
                      child: Assets.svg.icHighLight.svg(
                        width: 19,
                        height: 19,
                        colorFilter: widget.loading
                            ? ColorFilter.mode(
                                context.shimmerColor,
                                BlendMode.srcIn,
                              )
                            : null,
                      ),
                    ),
                  ),
                  // const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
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
                ],
              ),

              const SizedBox(height: 10),

              // Description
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

              // Bottom row: Icons and avatars
              Row(
                children: [
                  // Avatar section with network images and 'more' avatar
                  AvatarSectionWidget(
                    avatars: _convertUsersToAvatars(widget.task.assignedUsers),
                    showAddButton: widget.task.canAdd,
                    onAddUser: () {},
                    onMoreAvatarTap: () {},
                  ),
                  const Spacer(),

                  // Comment icon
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
                  const SizedBox(width: 5),
                  // Refresh icon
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
                ],
              ),
            ],
          ),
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

  Widget _buildStatusDropdown() {
    return Container(
      // height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _getStatusColor(_currentStatus),
        borderRadius: BorderRadius.circular(7.60),
        boxShadow: [
          BoxShadow(
            color: _getStatusColor(_currentStatus).withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<TaskStatus>(
          value: _currentStatus,
          isDense: true,
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: Colors.white,
            size: 16,
          ),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(7.60),
          items: TaskStatus.values.map((TaskStatus status) {
            return DropdownMenuItem<TaskStatus>(
              value: status,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: _getStatusColor(status),
                  borderRadius: BorderRadius.circular(7.60),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _getStatusText(status),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
          onChanged: (TaskStatus? newStatus) {
            if (newStatus != null) {
              setState(() {
                _currentStatus = newStatus;
              });
              widget.onStatusChanged?.call(newStatus);
            }
          },
          selectedItemBuilder: (BuildContext context) {
            return TaskStatus.values.map<Widget>((TaskStatus status) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _getStatusText(status),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              );
            }).toList();
          },
        ),
      ),
    );
  }

  String _getStatusText(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return 'في الانتظار';
      case TaskStatus.inProgress:
        return 'قيد التنفيذ';
      case TaskStatus.done:
        return 'مكتمل';
    }
  }

  Color _getStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return const Color(0xFFFF8A00);
      case TaskStatus.inProgress:
        return const Color(0xFFFF8A00);
      case TaskStatus.done:
        return const Color(0xFF4CAF50);
    }
  }

  Widget _buildDateSection() {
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
              colorFilter: widget.loading
                  ? ColorFilter.mode(context.shimmerColor, BlendMode.srcIn)
                  : null,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            '15, اغسطس 2025',
            style: context.labelMedium!.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}
