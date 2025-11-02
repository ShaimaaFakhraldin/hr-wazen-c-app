import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/section_builder_card_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/scrollable_text_view.dart';

class TaskDescriptionSectionWidget extends StatelessWidget {
  const TaskDescriptionSectionWidget({
    required this.textDescriptions,
    required this.title,
    super.key, this.showScroll,
  });

  final String textDescriptions;
  final String title;
  final bool? showScroll;

  @override
  Widget build(BuildContext context) {
    return SectionBuilderCardWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TaskSectionHeader(
            title: title,
            iconPath: Assets.svg.icContainer.path,
            isLoading: false,
            isWhiteColor: context.isDarkMode,
          ),

          const SizedBox(
            height: 5,
          ),
          ScrollableTextViewDynamic(
            showScrollbar: showScroll ?? true ,
            padding: const EdgeInsetsDirectional.only(
              top: 10,
              start: 15,
              end: 15,
              bottom: 5,
            ),
            scrollbarThickness: 13,
            backgroundColor: context.primary.withValues(alpha: 0.06),
            paddingTrackEnd: const EdgeInsetsDirectional.only(
              top: 10,
              start: 15,
              end: 15,
              bottom: 10,
            ),
            borderColor: context
                .theme
                .inputDecorationTheme
                .enabledBorder
                ?.borderSide
                .color,
            scrollbarThumbColor: const Color(0xFFCCCECE),
            scrollbarTrackColor: const Color(0xFFD8E0E2),
            textStyle: context.labelMedium?.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              height: 1.60,
            ),
            text: textDescriptions,
          ),
        ],
      ),
    );
  }
}
