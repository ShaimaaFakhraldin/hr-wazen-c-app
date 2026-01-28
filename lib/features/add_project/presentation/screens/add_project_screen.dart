import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/widgets/filter_date_field.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/cubits/owner_timeline_cubit.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/cubits/owner_timeline_state.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/descrption_widget.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:intl/intl.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

@RoutePage()
class AddProjectScreen extends StatefulWidget {
  const AddProjectScreen({
    super.key,
  });

  @override
  State<AddProjectScreen> createState() => _AddProjectScreenState();
}

class _AddProjectScreenState extends State<AddProjectScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _discController = TextEditingController();
  final _titleController = TextEditingController();
  TaskModel task = TaskModel.mock();
  DateTime? startDate;
  DateTime? endDate;
  bool isChecked = false;
  final dateFormat = DateFormat('dd-MM-yyyy');

  Future<void> _pickDate({required bool isStart}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart
          ? startDate ?? DateTime.now()
          : endDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
        } else {
          endDate = picked;
        }
      });
    }
  }

  @override
  void initState() {
    super.initState();
    //
    // final taskId = '${task.id}';
    //
    // _tabController = TabController(length: 3, vsync: this);
    // _discController.text = task.description;
    //
    // _titleController.text = task.name;
  }

  @override
  void dispose() {
    //_tabController.dispose();
    _discController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OwnerTimelineCubit, OwnerTimelineState>(
  listener: (context, state) {
    if (state.error != null) {
      context.errorToast(message: state.error!);

    }
    if (state.success != null) {
      context.successToast(message: state.success!);

      // clear inputs
      _titleController.clear();
      _discController.clear();

      setState(() {});
      context.router.pop(true);
    }
  },
  child: Scaffold(
      backgroundColor: context.primary,
      // floatingActionButton: _tabController.index == 0
      //     ? _buildFAB(context)
      //     : null,
      // floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: MainScrollBody(
        header: SecondaryAppbar(
          title: "New Project",
          withMore: false,
        ),
        mainView: _buildMainContent(context),
        onRefresh: () async {},
      ),
      bottomNavigationBar: BlocBuilder<OwnerTimelineCubit, OwnerTimelineState>(
        builder: (context, state) {
          return Container(
            color: context.surface,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
            child: SafeArea(
              top: false,
              child: PrimaryButton(
                onPressed: state.isSendingProject
                    ? null
                    : () {
                   if (_titleController.text.isEmpty ) {
                    context.errorToast(message: context.l10n.pleaseAddAlertTitle);

                    return;
                  }
                  if (_discController.text == ' '|| _discController.text.isEmpty) {
                    context.errorToast(message:context.l10n.pleaseAddDescription);
                    return;
                  }
                  context.read<OwnerTimelineCubit>().createProject(
                      name: _titleController.text,
                      description: _discController.text,
                      startDate: startDate != null
                          ? dateFormat.format(startDate!)
                          : null,
                      endDate: endDate != null
                          ? dateFormat.format(endDate!)
                          : null,
                      private: isChecked
                  );
                },
                text: state.isSendingProject ? context.l10n.sending : context.l10n.send,
                color: context.primary,
              ),
            ),
          );
        },
      ),
    ),
);
  }

  // ────────────────────────────────────────────────
  // Bloc Listener
  // ────────────────────────────────────────────────

  // ────────────────────────────────────────────────
  // Main Content
  // ────────────────────────────────────────────────
  Widget _buildMainContent(BuildContext context) {
    final task = TaskModel.mock();

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 35),
          // DepartmentWidget(
          //   title: 'Department/Responsible Department ⓘ',
          //   priority: TaskPriorityEnum.getTaskPriority(task.priority).valueEn,
          //   onPriorityChanged: (priority) {
          //     if (priority?.valueEn != task.priority) {}
          //   },
          // ),
          // const SizedBox(height: 20),
          TaskTitleSectionWidget(
            title: context.l10n.projectName,
            controller: _titleController,
            onEditingComplete: () {},
          ),
          const SizedBox(height: 20),
          // InkWell(
          //   child: TaskDescriptionSectionWidget(
          //     title: context.l10n.projectDescription,
          //     textDescriptions: task.description,
          //   ),
          // ),
          // TaskDescriptionSectionWidget(
          //   title: context.l10n.projectDescription,
          //   // child: _discController,
          //   // height: 150,
          //   textDescriptions: task.description,
          // ),
          DescrptionWidget(
            title: context.l10n.shortDescription,
            textController: _discController,
            max: 5,
          ),
          const SizedBox(height: 20),
          // TaskStatusSectionWidget(
          //   title: context.l10n.projectStatus,
          //   stagesTaskModel: task.stage,
          //   priority: TaskPriorityEnum.getTaskPriority(task.priority).valueEn,
          //   items: task.project?.stages ?? [],
          //   onStatusChanged: (stage) {
          //     if (stage?.id != task.stage?.id) {}
          //   },
          //   onPriorityChanged: (priority) {
          //     if (priority?.valueEn != task.priority) {}
          //   },
          // ),
          // const SizedBox(height: 20),
          // TaskDurationSectionWidget(
          //   selectedStartDate: task.startDate.isNotEmpty
          //       ? parseFlexibleDate(task.startDate)
          //       : null,
          //   selectedEndDate: task.endDate.isNotEmpty
          //       ? parseFlexibleDate(task.endDate)
          //       : null,
          //   onStartDateSelected: (date) {},
          //   onEndDateSelected: (date) {},
          //   title: context.l10n.durationOfProjectCompletion,
          // ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TaskSectionHeader(
              title:context.l10n.durationOfProjectCompletion,
              iconPath: Assets.svg.icAlert.path,
              isLoading: false,
            ),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(child: Text('${context.l10n.startsAt}ⓘ',style: TextStyle(
                        color: Color(0xff666666)
                    ),)),
                    const SizedBox(width: 10),
                    Expanded(child: Text('${context.l10n.endsAt}ⓘ',style: TextStyle(
                        color: Color(0xff666666)
                    )))
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _pickDate(isStart: true),
                        child: FilterDateField(
                          date: startDate != null
                              ? dateFormat.format(startDate!)
                              : context.l10n.selectDate,
                          label: context.l10n.selectDate,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _pickDate(isStart: false),
                        child: FilterDateField(
                          date: endDate != null
                              ? dateFormat.format(endDate!)
                              : context.l10n.selectDate,
                          label: context.l10n.selectDate,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
      Row(
        children: [
          SizedBox(width: 10,),
          Checkbox(
            value: isChecked,
            onChanged: (value) {
              setState(() {
                isChecked = value!;
              });
            },
          ),
          const Text('Private'),
        ],
      ),
          // TaskTitleSectionWidget(
          //   title: context.l10n.initialBudget,
          //   withIcon: true,
          //   controller: _titleController,
          //   onEditingComplete: () {},
          // ),
          // const SizedBox(height: 20),
          // TabSectionWidget(
          //   tabController: _tabController,
          //   tabsNames: [
          //     context.l10n.comments,
          //     context.l10n.team,
          //     context.l10n.attachments,
          //   ],
          //   borderRadius: 12,
          //   firstTabSection: ListView.separated(
          //     padding: const EdgeInsets.all(16),
          //     itemCount: 10,
          //     shrinkWrap: true,
          //     physics: const NeverScrollableScrollPhysics(),
          //     separatorBuilder: (context, index) => const SizedBox(height: 16),
          //     itemBuilder: (context, index) {
          //       final comment = CommentModel.mock();
          //       return CommentItemWidget(
          //         comment: comment,
          //         isLoading: false,
          //       );
          //     },
          //   ),
          //   secondTabSection: ListView.separated(
          //     padding: const EdgeInsets.all(16),
          //     itemCount: 10,
          //     shrinkWrap: true,
          //     physics: const NeverScrollableScrollPhysics(),
          //     separatorBuilder: (context, index) => const SizedBox(height: 16),
          //     itemBuilder: (context, index) {
          //       return const TeamItemWidget();
          //     },
          //   ),
          //   thirdTabSection: ListView.separated(
          //     padding: const EdgeInsets.all(16),
          //     itemCount: 10,
          //     separatorBuilder: (context, index) => const SizedBox(height: 16),
          //     itemBuilder: (context, index) {
          //       final attachment = AttachmentModel.mock();
          //       return AttachmentItemWidget(
          //         attachment: attachment,
          //       );
          //     },
          //   ),
          //   onTabbedChanged: (_) {
          //     if (mounted) setState(() {});
          //   },
          // ),
        ],
      ),
    );
  }

  // ────────────────────────────────────────────────
  // Floating Action Button
  // ────────────────────────────────────────────────
  Widget _buildFAB(BuildContext context) => FloatingActionButton(
    shape: const CircleBorder(),
    backgroundColor: context.primary,
    onPressed: () => _showAddCommentDialog(context),
    child: const Icon(Icons.add, color: Colors.white, size: 24),
  );

  // ────────────────────────────────────────────────
  // Centralized Task Update Logic
  // ────────────────────────────────────────────────
  void _updateTask({
    String? name,
    String? description,
    String? priority,
    String? startDate,
    String? endDate,
    int? stageId,
    bool isUpdateTaskInfo = true,
  }) {
    final task = TaskModel.mock();

    final model = isUpdateTaskInfo
        ? TaskFormRequestModel.updateUserInfo(
            taskId: task.id,
            name: name ?? task.name,
            description: description ?? task.description,
            priority:
                priority ??
                TaskPriorityEnum.getTaskPriority(task.priority).valueEn,
            startDate:
                startDate ??
                (task.startDate.isNotEmpty
                    ? task.startDate.toFormattedDate(
                        AppConstants.serverDateFormatPattern,
                      )
                    : null),
            endDate:
                endDate ??
                (task.endDate.isNotEmpty
                    ? task.endDate.toFormattedDate(
                        AppConstants.serverDateFormatPattern,
                      )
                    : null),
          )
        : TaskFormRequestModel(stageId: stageId, taskId: task.id);
  }

  // ────────────────────────────────────────────────
  // Dialogs
  // ────────────────────────────────────────────────
  void _showAddCommentDialog(BuildContext context) {
    final controller = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (_) => _DialogWrapper(
        title: context.l10n.addComment,
        controller: controller,
        onSubmit: () {
          final text = controller.text.trim();
          if (text.isNotEmpty) {}
        },
      ),
    );
  }

  void _showUpdateDescriptionDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => _DialogWrapper(
        title: context.l10n.updateDescriptionTitle,
        controller: _discController,
        onSubmit: () {
          final text = _discController.text.trim();
          if (text.isNotEmpty) _updateTask(description: text);
        },
      ),
    );
  }
}

// ────────────────────────────────────────────────
// Reusable Dialog Widget
// ────────────────────────────────────────────────
class _DialogWrapper extends StatelessWidget {
  const _DialogWrapper({
    required this.title,
    required this.controller,
    required this.onSubmit,
  });

  final String title;
  final TextEditingController controller;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: context.surface,
      title: Text(
        title,
        style: context.titleLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
      content: SizedBox(
        height: 300,
        width: context.screenWidth,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: InputField(controller: controller, maxLines: 10),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            if (context.mounted) Navigator.pop(context);
          },
          child: Text(
            context.l10n.cancel,
            style: context.labelLarge?.copyWith(color: context.primary),
          ),
        ),
        PrimaryButton(
          text: context.l10n.send,
          onPressed: () {
            onSubmit();
            if (context.mounted) Navigator.pop(context);
          },
        ),
      ],
    );
  }
}
