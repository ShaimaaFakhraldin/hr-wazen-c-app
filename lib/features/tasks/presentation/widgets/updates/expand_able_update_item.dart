import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_constants.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class ExpandableUpdateItem extends StatefulWidget {
  const ExpandableUpdateItem({
    required this.update,
    required this.index,
    super.key,
  });

  final ActivitiesModel update;
  final int index;

  @override
  _ExpandableUpdateItemState createState() => _ExpandableUpdateItemState();
}

class _ExpandableUpdateItemState extends State<ExpandableUpdateItem> {
  final Map<int, bool> _expandedUpdates = {};

  @override
  Widget build(BuildContext context) {
    final update = widget.update;
    final isExpanded = _expandedUpdates[widget.index] ?? false;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header (always visible)
          InkWell(
            onTap: () {
              setState(() {
                _expandedUpdates[widget.index] = !isExpanded;
              });
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${update.causer?.username} ${update.action} ${update.newValue} ',
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryText,
                            fontFamily: 'Bahij TheSansArabic',
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          update.createdAt.toFormattedDate(
                            AppConstants.timeDateFormatPattern,
                          ),
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.secondaryText,
                            fontFamily: 'Bahij TheSansArabic',
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.secondaryText,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Expanded content
          if (isExpanded)
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Divider(
                    color: AppColors.dividerColor,
                    height: 1,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    update.oldValue,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primaryText,
                      fontFamily: 'Bahij TheSansArabic',
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // ..._buildUpdateDetails(update),
                ],
              ),
            ),
        ],
      ),
    );
  }

}
