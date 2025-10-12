import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/shared/dialogs/dialog_loading.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';

class RequestDetailsScreen extends StatefulWidget {
  const RequestDetailsScreen({required this.task, super.key});

  final TaskModel task;

  @override
  State<RequestDetailsScreen> createState() => _RequestDetailsScreenState();
}

class _RequestDetailsScreenState extends State<RequestDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final TextEditingController _discController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<TasksCubit>().onSelectedTask(widget.task);
    context.read<TasksCubit>().loadCommentsList('${widget.task.id}');
    context.read<TasksCubit>().loadActivitiesList('${widget.task.id}');
    context.read<TasksCubit>().loadAttachmentsList(
      '${widget.task.id}',
      'tm_task-png',
    );
    _tabController = TabController(length: 3, vsync: this);
    _discController.text = widget.task.description;
    _titleController.text = widget.task.name;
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
    final tasksCubit = context.read<TasksCubit>();
    return BlocConsumer<TasksCubit, TasksState>(
      listener: (previous, current) {
        current.maybeWhen(
          commentUpdating: () {
            DialogLoading.showLoading(context: context);
          },
          commentUpdated: (_) {},

          taskStatusUpdateError: (AppExceptions error) {
            DialogLoading.hideLoading();
            context.errorToast(
              message: error.message ?? '',
            );
          },
          commentsError: (AppExceptions error) {
            DialogLoading.hideLoading();
            context.errorToast(
              message: error.message ?? '',
            );
          },
          error: (AppExceptions error) {
            context.errorToast(
              message: error.message ?? '',
            );
          },

          orElse: () {},
        );
      },
      buildWhen: (previous, current) => current.maybeWhen(
        selectedTaskChanged: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.lightPrimary,
          floatingActionButton: _tabController.index == 0
              ? _buildFloatingActionButton(tasksCubit, context)
              : null,
          floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
          body: MainScrollBody(
            onRefresh: () async {},
            header: SecondaryAppbar(title: context.l10n.task, withMore: true),
            mainView: _buildMainContent(tasksCubit, context),
          ),
        );
      },
    );
  }

  Widget _buildMainContent(TasksCubit tasksCubit, BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          TaskTitleSectionWidget(
            controller: _titleController,
            onEditingComplete: () {
              tasksCubit.updateTaskData(
                TaskFormRequestModel.updateUserInfo(
                  name: _titleController.text,
                  taskId: tasksCubit.selectedTask.id,
                  description: tasksCubit.selectedTask.description,
                  priority: TaskPriorityEnum.getTaskPriority(
                    tasksCubit.selectedTask.priority,
                  ).valueEn,
                  startDate: tasksCubit.selectedTask.startDate.isNotEmpty
                      ? tasksCubit.selectedTask.startDate.toFormattedDate(
                          AppConstants.serverDateFormatPattern,
                        )
                      : null,
                  endDate: tasksCubit.selectedTask.endDate.isNotEmpty
                      ? tasksCubit.selectedTask.endDate.toFormattedDate(
                          AppConstants.serverDateFormatPattern,
                        )
                      : null,
                ),
              );
            },
            taskModel: tasksCubit.selectedTask,
          ),
          const SizedBox(height: 20),
          InkWell(
            onTap: () => _updateTaskDescriptionDialog(tasksCubit),
            child: TaskDescriptionSectionWidget(
              textDescriptions: tasksCubit.selectedTask.description,
            ),
          ),
          const SizedBox(height: 20),
          TaskStatusSectionWidget(
            stagesTaskModel: tasksCubit.selectedTask.stage,
            priority: TaskPriorityEnum.getTaskPriority(
              tasksCubit.selectedTask.priority,
            ).valueEn,
            items: tasksCubit.selectedTask.project?.stages ?? [],
            onStatusChanged: (StagesTaskModel? p1) {
              tasksCubit.updateTaskData(
                isUpdateTaskInfo: false,
                TaskFormRequestModel(
                  stageId: p1!.id,
                  taskId: tasksCubit.selectedTask.id,
                ),
              );
            },
            onPriorityChanged: (TaskPriorityEnum? p1) {
              tasksCubit.updateTaskData(
                TaskFormRequestModel.updateUserInfo(
                  priority: p1!.valueEn,
                  taskId: tasksCubit.selectedTask.id,
                  name: tasksCubit.selectedTask.name,
                  description: tasksCubit.selectedTask.description,
                  startDate: tasksCubit.selectedTask.startDate.isNotEmpty
                      ? tasksCubit.selectedTask.startDate.toFormattedDate(
                          AppConstants.serverDateFormatPattern,
                        )
                      : null,
                  endDate: tasksCubit.selectedTask.endDate.isNotEmpty
                      ? tasksCubit.selectedTask.endDate.toFormattedDate(
                          AppConstants.serverDateFormatPattern,
                        )
                      : null,
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          TaskDurationSectionWidget(
            onEndDateSelected: (DateTime value) {
              tasksCubit.updateTaskData(
                TaskFormRequestModel.updateUserInfo(
                  endDate: value.toString().toFormattedDate(
                    AppConstants.serverDateFormatPattern,
                  ),
                  taskId: tasksCubit.selectedTask.id,
                  name: tasksCubit.selectedTask.name,
                  description: tasksCubit.selectedTask.description,
                  priority: TaskPriorityEnum.getTaskPriority(
                    tasksCubit.selectedTask.priority,
                  ).valueEn,
                  startDate: tasksCubit.selectedTask.startDate.isNotEmpty
                      ? tasksCubit.selectedTask.startDate.toFormattedDate(
                          AppConstants.serverDateFormatPattern,
                        )
                      : null,
                ),
              );
            },
            onStartDateSelected: (DateTime value) {
              tasksCubit.updateTaskData(
                startDate: value,
                TaskFormRequestModel.updateUserInfo(
                  startDate: value.toString().toFormattedDate(
                    AppConstants.serverDateFormatPattern,
                  ),

                  taskId: tasksCubit.selectedTask.id,
                  name: tasksCubit.selectedTask.name,
                  description: tasksCubit.selectedTask.description,
                  priority: TaskPriorityEnum.getTaskPriority(
                    tasksCubit.selectedTask.priority,
                  ).valueEn,

                  endDate: tasksCubit.selectedTask.endDate.isNotEmpty
                      ? tasksCubit.selectedTask.endDate.toFormattedDate(
                          AppConstants.serverDateFormatPattern,
                        )
                      : null,
                ),
              );
            },
            selectedStartDate: tasksCubit.selectedTask.startDate.isNotEmpty
                ? parseFlexibleDate(
                    tasksCubit.selectedTask.startDate,
                  )
                : null,
            selectedEndDate: tasksCubit.selectedTask.endDate.isNotEmpty
                ? parseFlexibleDate(
                    tasksCubit.selectedTask.endDate,
                  )
                : null,
          ),
          BlocConsumer<TasksCubit, TasksState>(
            builder: (context, state) {
              return TabSectionWidget(
                tabController: _tabController,
                tabsNames: [
                  context.l10n.comments,
                  context.l10n.updates,
                  context.l10n.attachments,
                ],
                borderRadius: 12,
                firstTabSection: BlocProvider<TasksCubit>.value(
                  value: tasksCubit,
                  child: CommentsSectionWidget(
                    taskId: tasksCubit.selectedTask.id.toString(),
                  ),
                ),
                secondTabSection: const UpdatesSectionWidget(),
                thirdTabSection: const AttachmentsSectionWidget(),
                onTabbedChanged: (_) {
                  setState(() {});
                },
              );
            },
            listener: (BuildContext context, TasksState state) {},
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingActionButton(
    TasksCubit tasksCubit,
    BuildContext context,
  ) {
    return FloatingActionButton(
      shape: const CircleBorder(),

      onPressed: () => _showAddCommentDialog(tasksCubit),
      backgroundColor: context.primary,
      child: const Icon(Icons.add, color: Colors.white, size: 24),
    );
  }

  void _showAddCommentDialog(TasksCubit tasksCubit) {
    final commentController = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.cardBackground,
          title: Text(
            context.l10n.addComment,
            style: const TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
          content: TextField(
            controller: commentController,
            maxLines: 4,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.dividerColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.accentColor),
              ),
            ),
            style: const TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              color: AppColors.primaryText,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                context.l10n.cancel,
                style: const TextStyle(
                  fontFamily: 'Bahij TheSansArabic',
                  color: AppColors.secondaryText,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (commentController.text.trim().isNotEmpty) {
                  tasksCubit.onAddNewComment(
                    TaskFormRequestModel(
                      comment: commentController.text.trim(),
                      taskId: tasksCubit.selectedTask.id,
                      mentionedUsersId: [],
                    ),
                  );
                }
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: context.primary,
                foregroundColor: Colors.white,
              ),
              child: Text(
                context.l10n.send,
                style: const TextStyle(fontFamily: 'Bahij TheSansArabic'),
              ),
            ),
          ],
        );
      },
    );
  }

  void _updateTaskDescriptionDialog(TasksCubit tasksCubit) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.cardBackground,
          title: Text(
            context.l10n.updateDescriptionTitle,
            style: const TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
          content: TextField(
            controller: _discController,
            maxLines: 4,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.dividerColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.accentColor),
              ),
            ),
            style: const TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              color: AppColors.primaryText,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _discController.clear();
              },
              child: Text(
                context.l10n.cancel,
                style: const TextStyle(
                  fontFamily: 'Bahij TheSansArabic',
                  color: AppColors.secondaryText,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (_discController.text.trim().isNotEmpty) {
                  tasksCubit.updateTaskData(
                    TaskFormRequestModel.updateUserInfo(
                      description: _discController.text.trim(),
                      taskId: tasksCubit.selectedTask.id,
                      name: tasksCubit.selectedTask.name,
                      priority: TaskPriorityEnum.getTaskPriority(
                        tasksCubit.selectedTask.priority,
                      ).valueEn,
                      startDate: tasksCubit.selectedTask.startDate.isNotEmpty
                          ? tasksCubit.selectedTask.startDate.toFormattedDate(
                              AppConstants.serverDateFormatPattern,
                            )
                          : null,
                      endDate: tasksCubit.selectedTask.endDate.isNotEmpty
                          ? tasksCubit.selectedTask.endDate.toFormattedDate(
                              AppConstants.serverDateFormatPattern,
                            )
                          : null,
                    ),
                  );

                  Navigator.of(context).pop();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: context.primary,
                foregroundColor: Colors.white,
              ),
              child: Text(
                context.l10n.send,
                style: const TextStyle(fontFamily: 'Bahij TheSansArabic'),
              ),
            ),
          ],
        );
      },
    );
  }
}
