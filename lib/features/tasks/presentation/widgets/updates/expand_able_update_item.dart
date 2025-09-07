import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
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
  final UpdateModel update;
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
                  AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.secondaryText,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${update.userName} ${_getUpdateActionSummary(update.action)}',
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
                          formatUpdateTimestamp(update.timestamp),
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
                    update.action,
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
                  ..._buildUpdateDetails(update),
                ],
              ),
            ),
        ],
      ),
    );
  }

  List<Widget> _buildUpdateDetails(UpdateModel update) {
    List<Widget> details = [];

    if (update.action.contains('تغيير مدة نهاية المهمة')) {
      final fromMatch = RegExp(r'من (.+?) إلى').firstMatch(update.action);
      final toMatch = RegExp(r'إلى (.+)$').firstMatch(update.action);

      if (fromMatch != null && toMatch != null) {
        details.addAll([
          _buildDetailRow(
            'تنتهي في',
            toMatch.group(1)!,
            const Color(0xFF66BB6A),
          ),
          _buildDetailRow(
            'تنتهي في',
            fromMatch.group(1)!,
            const Color(0xFFEF5350),
          ),
        ]);
      }
    } else if (update.action.contains('تغيير أولوية المهمة')) {
      final fromMatch = RegExp(r'من (.+?) إلى').firstMatch(update.action);
      final toMatch = RegExp(r'إلى (.+)$').firstMatch(update.action);

      if (fromMatch != null && toMatch != null) {
        details.addAll([
          _buildPriorityDetailRow(
            'الأولوية',
            toMatch.group(1)!,
            _getPriorityColorFromText(toMatch.group(1)!),
          ),
          _buildPriorityDetailRow(
            'الأولوية',
            fromMatch.group(1)!,
            _getPriorityColorFromText(fromMatch.group(1)!),
          ),
        ]);
      }
    }

    if (details.isEmpty) return [];

    return [
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 3.5,
        ),
        itemCount: details.length,
        itemBuilder: (context, index) {
          return details[index];
        },
      ),
    ];
  }

  Widget _buildDetailRow(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: context.primary.withValues(alpha: 0.19),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Assets.svg.icIconCalender.svg(height: 20, width: 20),
          const SizedBox(width: 8),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF666666),
              fontSize: 14,
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w400,
              height: 1.63,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriorityDetailRow(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: context.primary.withValues(alpha: 0.19),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          value,
          style: const TextStyle(
            color: Color(0xFF666666),
            fontSize: 16,
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w400,
            height: 1.43,
          ),
        ),
      ),
    );
  }

  Color _getPriorityColorFromText(String priorityText) {
    switch (priorityText.toLowerCase()) {
      case 'منخفضة':
      case 'منخفض':
        return const Color(0xFF66BB6A);
      case 'متوسطة':
      case 'متوسط':
        return const Color(0xFF42A5F5);
      case 'عالية':
      case 'عالي':
        return const Color(0xFFFFA726);
      case 'عاجلة':
      case 'عاجل':
      case 'قصوى':
        return const Color(0xFFEF5350);
      default:
        return const Color(0xFF42A5F5);
    }
  }

  String _getUpdateActionSummary(String action) {
    if (action.contains('تغيير مدة نهاية المهمة')) {
      return 'قام بتغيير مدة المهمة';
    } else if (action.contains('تغيير أولوية المهمة')) {
      return 'قام بتغيير أولوية المهمة';
    } else if (action.contains('إنشاء هذه المهمة')) {
      return 'قام بإنشاء المهمة';
    }
    return 'قام بتحديث المهمة';
  }
}
