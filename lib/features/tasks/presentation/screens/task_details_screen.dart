import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
import 'package:hr_wazen/shared/dialogs/dialog_loading.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';

@RoutePage()
class TaskDetailsScreen extends StatefulWidget {
  const TaskDetailsScreen({
    required this.task,
    required this.isFromList,
    super.key,
  });

  final TaskModel task;
  final bool isFromList;

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _discController = TextEditingController();
  final _titleController = TextEditingController();

  TasksCubit get tasksCubit => context.read<TasksCubit>();

  @override
  void initState() {
    super.initState();
    final taskId = '${widget.task.id}';
    tasksCubit
      ..onSelectedTask(widget.task)
      ..loadActivitiesList(taskId)
      ..loadAttachmentsList(taskId, 'tm_task');

    _tabController = TabController(length: 3, vsync: this);
    _discController.text = widget.task.description;
    _titleController.text = widget.task.name;

    // Listener to update FAB visibility when switching tabs
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _discController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TasksCubit, TasksState>(
      listener: _handleCubitListener,
      buildWhen: (prev, curr) =>
          curr.maybeWhen(selectedTaskChanged: (_) => true, orElse: () => false),
      builder: (context, state) {
        final task = tasksCubit.selectedTask;

        return Scaffold(
          backgroundColor: context.primary,
          floatingActionButton: _tabController.index == 0
              ? _buildFAB(context)
              : null,
          body: Column(
            children: [
              SecondaryAppbar(
                title: context.l10n.taskDetails,
                withMore: true,
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: context.surface,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                  child: NestedScrollView(
                    headerSliverBuilder: (context, innerBoxIsScrolled) => [
                      // 1. Scrollable Task Info
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 20),
                              TaskTitleSectionWidget(
                                title: context.l10n.taskTitle,
                                controller: _titleController,
                                onEditingComplete: () => _updateTask(
                                  name: _titleController.text.trim(),
                                ),
                              ),
                              const SizedBox(height: 20),
                              InkWell(
                                onTap: () =>
                                    _showUpdateDescriptionDialog(context),
                                child: TaskDescriptionSectionWidget(
                                  title: context.l10n.taskDescriptionTitle,
                                  textDescriptions: task.description,
                                ),
                              ),
                              const SizedBox(height: 20),
                              TaskStatusSectionWidget(
                                title: context.l10n.taskStatus,
                                stagesTaskModel: task.stage,
                                priority: task.priority,
                                items: task.project?.stages ?? [],
                                onStatusChanged: (stage) {
                                  if (stage?.id != task.stage?.id) {
                                    _updateTask(
                                      stageId: stage?.id,
                                      isUpdateTaskInfo: false,
                                    );
                                  }
                                },
                                onPriorityChanged: (priorityEnum) {
                                  if (priorityEnum?.valueEn != task.priority) {
                                    _updateTask(
                                      priority: priorityEnum?.valueEn,
                                    );
                                  }
                                },
                              ),
                              const SizedBox(height: 20),
                              TaskDurationSectionWidget(
                                title: context.l10n.taskDuration,
                                selectedStartDate: task.startDate.isNotEmpty
                                    ? parseFlexibleDate(task.startDate)
                                    : null,
                                selectedEndDate: task.endDate.isNotEmpty
                                    ? parseFlexibleDate(task.endDate)
                                    : null,
                                onStartDateSelected: (date) => _updateTask(
                                  startDate: date.toString().toFormattedDate(
                                    AppConstants.serverDateFormatPattern,
                                  ),
                                ),
                                onEndDateSelected: (date) => _updateTask(
                                  endDate: date.toString().toFormattedDate(
                                    AppConstants.serverDateFormatPattern,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ),
                      // 2. Sticky TabBar
                      SliverPersistentHeader(
                        pinned: true,
                        delegate: _SliverAppBarDelegate(
                          TabBar(
                            controller: _tabController,
                            labelColor: context.primary,
                            unselectedLabelColor: Colors.grey,
                            indicatorColor: context.primary,
                            indicator: UnderlineTabIndicator(
                              borderSide: BorderSide(
                                width: 2.0,
                                color: context
                                    .primary, // This will definitely change the color
                              ),
                              insets: const EdgeInsets.symmetric(horizontal: 10.0),
                            ),
                            dividerColor: Colors.grey.shade300,
                            indicatorAnimation: TabIndicatorAnimation.elastic,
                            dividerHeight: 0.5,
                            indicatorSize: TabBarIndicatorSize.tab,
                            labelStyle: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                            tabs: [
                              Tab(text: context.l10n.comments),
                              Tab(text: context.l10n.updates),
                              Tab(text: context.l10n.attachments),
                            ],
                          ),
                          context.surface,
                        ),
                      ),
                    ],
                    // 3. Tab Content
                    body: TabBarView(
                      controller: _tabController,
                      children: [
                        CommentsSectionWidget(
                          taskId: '${task.id}',
                          isFromTasks: true,
                        ),
                        const UpdatesSectionWidget(),
                        const AttachmentsSectionWidget(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ────────────────────────────────────────────────
  // Bloc Listener
  // ────────────────────────────────────────────────
  void _handleCubitListener(BuildContext context, TasksState state) {
    state.maybeWhen(
      taskStatusUpdating: () {
        if (!widget.isFromList) {
          DialogLoading.showLoading(context: context);
        }
      },
      taskStatusUpdated: (_) async {
        if (!widget.isFromList) {
          DialogLoading.hideLoading();
          if (!context.mounted) return;
          context.successToast(message: context.l10n.updatedSuccess);
        }
      },
      taskStatusUpdateError: (error) async {
        if (!widget.isFromList) {
          DialogLoading.hideLoading();
          if (!context.mounted) return;
          context.errorToast(message: error.message ?? '');
        }
      },
      commentUpdating: () => DialogLoading.showLoading(context: context),
      commentUpdated: (_) async {
        DialogLoading.hideLoading();
        if (!context.mounted) return;
        context.successToast(message: context.l10n.updatedSuccess);
      },
      commentsError: (error) async {
        DialogLoading.hideLoading();
        if (!context.mounted) return;
        context.errorToast(message: error.message ?? '');
      },
      error: (error) async {
        if (!context.mounted) return;
        context.errorToast(message: error.message ?? '');
      },
      orElse: () {},
    );
  }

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
    final task = tasksCubit.selectedTask;

    if (task.canEdit != true) {
      context.errorToast(message: 'لا يوجد لديك صلاحية للتعديل');
      return;
    }

    final model = isUpdateTaskInfo
        ? TaskFormRequestModel.updateUserInfo(
            taskId: task.id,
            name: name ?? task.name,
            description: description ?? task.description,
            priority: priority ??
                TaskPriorityEnum.getTaskPriority(task.priority).valueEn,
            startDate: startDate ??
                (task.startDate.isNotEmpty
                    ? task.startDate.toFormattedDate(
                        AppConstants.serverDateFormatPattern,
                      )
                    : null),
            endDate: endDate ??
                (task.endDate.isNotEmpty
                    ? task.endDate.toFormattedDate(
                        AppConstants.serverDateFormatPattern,
                      )
                    : null),
          )
        : TaskFormRequestModel(stageId: stageId, taskId: task.id);

    tasksCubit.updateTaskData(model, isUpdateTaskInfo: isUpdateTaskInfo);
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
          if (text.isNotEmpty) {
            tasksCubit.onAddNewComment(
              TaskFormRequestModel(
                comment: text,
                taskId: tasksCubit.selectedTask.id,
                mentionedUsersId: [],
              ),
            );
          }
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

  Widget _buildFAB(BuildContext context) => FloatingActionButton(
    shape: const CircleBorder(),
    backgroundColor: context.primary,
    onPressed: () => _showAddCommentDialog(context),
    child: const Icon(Icons.add, color: Colors.white, size: 24),
  );
}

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
        height: 180,
        child: InputField(controller: controller, maxLines: 6),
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
        SizedBox(
          width: 100,
          child: PrimaryButton(
            text: context.l10n.send,
            onPressed: () {
              onSubmit();
              if (context.mounted) Navigator.pop(context);
            },
          ),
        ),
      ],
    );
  }
}

// ────────────────────────────────────────────────
// TabBar Delegate for Sticky Effect
// ────────────────────────────────────────────────
class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar, this.backgroundColor);

  final TabBar _tabBar;
  final Color backgroundColor;

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
      BuildContext context,
      double shrinkOffset,
      bool overlapsContent,
      ) {
    return Container(
      color: backgroundColor,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) => false;
}
