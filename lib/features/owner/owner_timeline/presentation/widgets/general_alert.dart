import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/add_project/presentation/widgets/department_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/department_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/descrption_widget.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:hr_wazen/features/tasks/domain/enums/task_priority_enum.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/info/task_description_section_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/info/task_title_section_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';

@RoutePage()
class GeneralAlertScreen extends StatefulWidget {
  const GeneralAlertScreen({super.key});

  @override
  State<GeneralAlertScreen> createState() => _GeneralAlertScreenState();
}

class _GeneralAlertScreenState extends State<GeneralAlertScreen> {
  final _discController = TextEditingController();
  final _titleController = TextEditingController();
  String selectedValue = "Option 1";
  final List<String> options = ["Option 1", "Option 2", "Option 3"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, // 👈 prevents button from moving
      body: MainScrollBody(
        header: SecondaryAppbar(
          title: 'تنبيه عام',
          withMore: false,
        ),
        mainView: _buildMainContent(context),
        onRefresh: () async {},
      ),
      // bottomNavigationBar: Container(
      //   color: context.surface,
      //   padding: const EdgeInsets.symmetric(
      //     horizontal: 28,
      //     vertical: 5,
      //   ),
      //   child: SafeArea(
      //     top: false,
      //     child: PrimaryButton(
      //       onPressed: () {
      //         // handle send
      //       },
      //       text: context.l10n.send,
      //       color: context.primary,
      //     ),
      //   ),
      // ),
    );
  }

  Widget _buildMainContent(BuildContext context) {

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      child: SizedBox(
        height: context.screenHeight * 0.7,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TaskTitleSectionWidget(
              title: 'عنوان التنبيه',
              controller: _titleController,
              onEditingComplete: () {},
            ),
            const SizedBox(height: 20),
            DescrptionWidget(
              title: 'وصف قصير',
              textController: _discController,
            ),
            const SizedBox(height: 20),
            CustomDepartmentWidget(
              title: 'القسم / الإدارة ⓘ',
              width: double.infinity,
              selectedValue: selectedValue,
              options: options,
              onChanged: (value) {
                setState(() {
                  selectedValue = value!;
                });
              },
            ),
            const Spacer(),
            PrimaryButton(
              onPressed: () {
                // handle send
              },
              text: context.l10n.send,
              color: context.primary,
            ),
          ],
        ),
      ),
    );
  }
}
