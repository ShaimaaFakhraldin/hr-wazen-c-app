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
    required this.title,
    required this.controller,
    required this.onEditingComplete,
    this.withIcon = false,
    this.isLoading = false,
    super.key, this.isEnable, this.iconPath,
  });

  final VoidCallback? onEditingComplete;
  final TextEditingController controller;
  final String title;
  final bool withIcon;
  final bool isLoading;
  final bool? isEnable;
  final String? iconPath;

  @override
  Widget build(BuildContext context) {
    return SectionBuilderCardWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TaskSectionHeader(
            title: title,
            iconPath: iconPath ?? Assets.svg.icHighLight.path,
            isLoading: isLoading,
          ),

          const SizedBox(
            height: 10,
          ),
          InputField(
            floatingLabelBehavior: FloatingLabelBehavior.always,
            onEditingComplete: onEditingComplete,
            suffix: withIcon
                ? Container(
                    padding: const EdgeInsets.all(11),
                    height: 15,
                    width: 15,
                    child: Assets.images.rayal.image(),
                  )
                : null,
            controller: controller,
            enable: isEnable ?? true,
          ),
        ],
      ),
    );
  }
}
