import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_notification/data/models/owner_notification_model.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:intl/intl.dart';

class OwnerNotificationItem extends StatelessWidget {
  const OwnerNotificationItem({
    required this.notificationModel,
    required this.onTap,
    this.isLoading = false,
    super.key,
  });

  final OwnerNotificationModel notificationModel;
  final VoidCallback onTap;
  final bool isLoading;

  bool get _isUnread => notificationModel.readAt == null;

  bool get _isTask => notificationModel.meta?.screen == 'tasks';

  static const Color _taskColor = Color(0xFF7B61FF);

  Color _accentColor(BuildContext context) =>
      _isTask ? _taskColor : context.primary;

  String get _iconPath =>
      _isTask ? Assets.svg.icHighLight.path : Assets.svg.icLate.path;

  DateTime? get _createdAt {
    final raw = notificationModel.createdAt;
    return raw == null ? null : DateTime.tryParse(raw);
  }

  @override
  Widget build(BuildContext context) {
    final createdAt = _createdAt;
    final accentColor = _accentColor(context);
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          IntrinsicHeight(
            child: Row(
              children: [
                Container(
                  height: 80,
                  width: 4,
                  decoration: ShapeDecoration(
                    color: _isUnread ? accentColor : Colors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 80,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    decoration: ShapeDecoration(
                      color:
                          (_isUnread ? accentColor : Colors.grey)
                              .withValues(alpha: 0.1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Row(
                      children: [
                        _isTask
                            ? Container(
                                width: 44,
                                height: 44,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: isLoading
                                      ? context.shimmerColor
                                      : _taskColor,
                                  shape: BoxShape.circle,
                                ),
                                child: Assets.images.screen.svg(
                                  width: 20,
                                  height: 20,
                                  colorFilter: const ColorFilter.mode(
                                    Colors.white,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              )
                            : SvgPicture.asset(
                                _iconPath,
                                width: 30,
                                height: 30,
                                colorFilter: isLoading
                                    ? ColorFilter.mode(
                                        context.shimmerColor,
                                        BlendMode.srcIn,
                                      )
                                    : null,
                              ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                notificationModel.data.from ??
                                    context.l10n.noneTitle,
                                textAlign: TextAlign.right,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.labelMedium?.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                notificationModel.data.content ??
                                    notificationModel.data.message ??
                                    context.l10n.noneBody,
                                textAlign: TextAlign.right,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: context.labelMedium?.copyWith(
                                  color: context.labelMedium?.color
                                      ?.withValues(alpha: .5),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (createdAt != null)
            Container(
              padding: const EdgeInsetsGeometry.only(top: 5, right: 10, left: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    DateFormat('hh:mm a').format(createdAt),
                    style: context.labelMedium?.copyWith(
                      color: context.labelMedium?.color?.withValues(alpha: .5),
                      fontSize: 10,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    DateFormat('yyyy-MM-dd').format(createdAt),
                    style: context.labelMedium?.copyWith(
                      color: context.labelMedium?.color?.withValues(alpha: .5),
                      fontSize: 10,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
