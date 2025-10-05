import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:hr_wazen/features/tasks/presentation/cubits/tasks_cubit.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/section_builder_card_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_description_widget.dart';

class TaskTitleSectionWidget extends StatelessWidget {
  const TaskTitleSectionWidget({required this.taskModel, super.key});

  final TaskModel taskModel;

  @override
  Widget build(BuildContext context) {
    return SectionBuilderCardWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TaskSectionHeader(
            title: 'عنوان المهمة',
            iconPath: Assets.svg.icHighLight.path,
          ),

          const SizedBox(
            height: 5,
          ),
          MainDescriptionWidget(
            child: Text(
              taskModel.name,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 13,
                fontFamily: 'Bahij TheSansArabic',
                fontWeight: FontWeight.w500,
                height: 1.50,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
