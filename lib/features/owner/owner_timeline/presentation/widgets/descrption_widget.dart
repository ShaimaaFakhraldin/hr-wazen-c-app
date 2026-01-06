import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/section_builder_card_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';

class DescrptionWidget extends StatelessWidget {
  const DescrptionWidget({ required this.title, super.key, required this.textController, this.max, this.hint,

  });

  final String title;
  final TextEditingController textController;
  final int? max;
  final String? hint;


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
            height: 10,
          ),
          InputField(
            maxLines: max?? 3,
            controller: textController,
            hint:hint ??
            context.l10n.descHint,
          ),
        ],
      ),
    );
  }
}
