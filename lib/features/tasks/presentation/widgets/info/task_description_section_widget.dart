import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/section_builder_card_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/scrollable_text_view.dart';

class TaskDescriptionSectionWidget extends StatelessWidget {
  const TaskDescriptionSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionBuilderCardWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TaskSectionHeader(
            title: 'وصف المهمة',
            iconPath: Assets.svg.icContainer.path,
          ),

          const SizedBox(
            height: 5,
          ),
          ScrollableTextViewDynamic(
            padding: const EdgeInsetsDirectional.only(
              top: 10,
              start: 15,
              end: 15,
              bottom: 5,
            ),
            scrollbarThickness: 13,
            backgroundColor: context.primary.withValues(alpha: 0.19),
            paddingTrackEnd: const EdgeInsetsDirectional.only(
              top: 10,
              start: 15,
              end: 15,
              bottom: 10,
            ),
            borderColor: const Color(0xFFE8F5E8),
            scrollbarThumbColor: const Color(0xFFCCCECE),
            scrollbarTrackColor: const Color(0xFFD8E0E2),
            textStyle: const TextStyle(
              color: Colors.black,
              fontSize: 13,
              fontFamily: 'Bahij TheSansArabic',
              fontWeight: FontWeight.w500,
              height: 1.60,
            ),
            text:
                '''إعداد تصميم UI لشاشة تعرض تفاصيل طلبات الإجازة أو السلف، تشمل: نوع الطلب، حالة الموافقة، المرفقات، وتاريخ الإنشاء.
تشمل: نوع الطلب، حالة الموافقة، المرفقات، وتاريخ الإنشاء.
إعداد تصميم UI لشاشة تعرض تفاصيل طلبات الإجازة أو السلف، تشمل: نوع الطلب،
تشمل: نوع الطلب،
إعداد تصميم UI لشاشة تعرض تفاصيل طلبات الإجازة أو السلف، تشمل: نوع الطلب، حالة الموافقة، المرفقات، وتاريخ الإنشاء
تشمل: نوع الطلب، حالة الموافقة، المرفقات، وتاريخ الإنشاء.''',
          ),
        ],
      ),
    );
  }
}
