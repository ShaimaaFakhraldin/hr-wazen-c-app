import 'package:flutter/material.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/dropdown_custom.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/section_builder_card_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class CustomDepartmentWidget extends StatelessWidget {
  const CustomDepartmentWidget({
    required this.selectedValue,
    super.key, required this.title, required this.onChanged, required this.options, this.width, this.color,
  });

  final String selectedValue;
  final ValueChanged<String?> onChanged;
  final List<String> options;
  final String title;
  final double? width;
  final Color? color;


  @override
  Widget build(BuildContext context) {
    return SectionBuilderCardWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TaskSectionHeader(
            title: title,
            iconPath: Assets.svg.notebook.path,
            isLoading: false,
          ),
          const SizedBox(
            height: 10,
          ),
          CustomDropdown(options: options, selectedValue: selectedValue, onChanged: onChanged,width: width,borderColor: color,)
        ],
      ),
    );
  }
}