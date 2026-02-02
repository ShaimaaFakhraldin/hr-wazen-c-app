import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/active_closed_projects_model.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/info/task_description_section_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/info/task_title_section_widget.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/gen/assets.gen.dart';


@RoutePage()
class ProjectDetailsScreen extends StatefulWidget {
  const ProjectDetailsScreen({required this.project, super.key});
 final ActiveClosedProjectsModelDataList project;

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen> {
  TextEditingController titleController = TextEditingController();
  TextEditingController taskController = TextEditingController();
  TextEditingController complateTaskaskController = TextEditingController();
  TextEditingController statusController = TextEditingController();
  String? desc;
  @override
  void initState() {
    titleController.text = widget.project.name ?? '';
    taskController.text = widget.project.totalTasks.toString();
    complateTaskaskController.text = widget.project.completedTasks.toString();
    statusController.text = widget.project.status??'';
    desc =widget.project.description.toString();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MainScrollBody(
        header: SecondaryAppbar(
          title: context.l10n.projectDetails,
          withMore: false,
        ),
        mainView: _buildMainContent(context,widget.project),
        onRefresh: () async {},
      ),
    );
  }
  Widget _buildMainContent(BuildContext context,ActiveClosedProjectsModelDataList project) {

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 35),
          TaskTitleSectionWidget(
            title: context.l10n.projectName,
            controller: titleController,
            onEditingComplete: () {},
            isEnable: false,
          ),
          const SizedBox(height: 20),
          InkWell(
            child: TaskDescriptionSectionWidget(
                title: context.l10n.projectDescription,
                textDescriptions: desc==null ? desc! : ''
            ),
          ),

          const SizedBox(height: 20),
          TaskTitleSectionWidget(
            title: context.l10n.totalTasks,
            controller: taskController,
            iconPath: Assets.svg.totalTask.path,
            onEditingComplete: () {},
            isEnable: false,
          ),
          const SizedBox(height: 20),
          TaskTitleSectionWidget(
            title: context.l10n.completedTasks,
            controller: complateTaskaskController,
            iconPath: Assets.svg.complatedTask.path,
            onEditingComplete: () {},
            isEnable: false,
          ),
          const SizedBox(height: 20),
          TaskTitleSectionWidget(
            title: context.l10n.projectStatus,
            iconPath: Assets.svg.icFlagAlt.path,
            controller: statusController,
            onEditingComplete: () {},
            isEnable: false,
          ),
        ],
      ),
    );
  }
}
