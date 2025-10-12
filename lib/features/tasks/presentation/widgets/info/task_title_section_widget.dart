import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:hr_wazen/features/tasks/presentation/cubits/tasks_cubit.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/section_builder_card_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';
import 'package:hr_wazen/shared/project/main_description_widget.dart';

class TaskTitleSectionWidget extends StatelessWidget {
  const TaskTitleSectionWidget({
    required this.taskModel,
    required this.controller,
    required this.onEditingComplete,
    super.key,
  });

  final VoidCallback? onEditingComplete;
  final TextEditingController controller;
  final TaskModel taskModel;

  @override
  Widget build(BuildContext context) {
    return SectionBuilderCardWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TaskSectionHeader(
            title: context.l10n.taskTitle,
            iconPath: Assets.svg.icHighLight.path,
            isLoading: false,
          ),

          const SizedBox(
            height: 5,
          ),
          InputField(
            enabledBorderColor: context.primary.withValues(alpha: 0.19),
            fillColor: context.primary.withValues(alpha: 0.19),
            floatingLabelBehavior: FloatingLabelBehavior.always,
            onEditingComplete: onEditingComplete,
            controller: controller,
          ),
        ],
      ),
    );
  }
}
