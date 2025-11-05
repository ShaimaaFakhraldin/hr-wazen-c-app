import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';

class AntherReportsItemWidget extends StatelessWidget {
  const AntherReportsItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MainCardWidget(
      padding: EdgeInsetsGeometry.zero,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsetsGeometry.symmetric(
                    horizontal: 15,
                  ),

                  child: Text(
                    '8583920#',
                    style: context.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsetsGeometry.symmetric(
                  vertical: 10,
                  horizontal: 15,
                ),
                alignment: Alignment.center,
                decoration: ShapeDecoration(
                  color: context.primary,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                    ),
                  ),
                ),
                child: Text(
                  'سداد نقدي',
                  textAlign: TextAlign.right,
                  style: context.labelMedium?.copyWith(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          Container(
            margin: const EdgeInsetsGeometry.symmetric(
              horizontal: 15,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'نوع الفاتورة:',
                            style: context.bodyMedium?.copyWith(
                              color: context.bodyMedium?.color?.withValues(
                                  alpha: .8),

                              fontSize: 12,

                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Text(
                            'مشتريات',
                            style: context.bodyMedium?.copyWith(
                              color: context.bodyMedium?.color?.withValues(
                                  alpha: .8),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            'إسم العميل:',
                            style: context.bodyMedium?.copyWith(
                              color: context.bodyMedium?.color?.withValues(
                                  alpha: .8),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Text(
                            'أحمد حسام',
                            style: context.bodyMedium?.copyWith(
                              color: context.bodyMedium?.color?.withValues(
                                  alpha: .8),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            'إسم المندوب:',
                            style: context.bodyMedium?.copyWith(
                              color: context.bodyMedium?.color?.withValues(
                                  alpha: .8),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Text(
                            'محمد أشرف',
                            style: context.bodyMedium?.copyWith(
                              color: context.bodyMedium?.color?.withValues(
                                  alpha: .8),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'قيمة البيع:',
                            style: context.bodyMedium?.copyWith(
                              color: context.bodyMedium?.color?.withValues(
                                  alpha: .8),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Text(
                            '350K',
                            style: context.bodyMedium?.copyWith(
                              color: context.bodyMedium?.color?.withValues(
                                  alpha: .8),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            'قيمة الخصم:',
                            style: context.bodyMedium?.copyWith(
                              color: context.bodyMedium?.color?.withValues(
                                  alpha: .8),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Text(
                            '150K',
                            style: context.bodyMedium?.copyWith(
                              color: context.bodyMedium?.color?.withValues(
                                  alpha: .8),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            'قيمة الصافي:',
                            style: context.bodyMedium?.copyWith(
                              color: context.bodyMedium?.color?.withValues(
                                  alpha: .8),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Text(
                            '200K',
                            style: context.bodyMedium?.copyWith(
                              color: context.bodyMedium?.color?.withValues(
                                  alpha: .8),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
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
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }
}
