import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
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
  final TextEditingController _commentController = TextEditingController();
  final TextEditingController _discController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<TasksCubit>().onSelectedTask(widget.task);
    _tabController = TabController(length: 3, vsync: this);
    _discController.text = widget.task.description;
    _titleController.text = widget.task.name;
  }

  @override
  void dispose() {
    _tabController.dispose();
    _commentController.dispose();
    _discController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<TasksCubit>();
    return BlocBuilder<TasksCubit, TasksState>(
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
          body: MainBody(
            isScrollable: false,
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
                  priority: tasksCubit.selectedTask.priority,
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
            priority: tasksCubit.selectedTask.priority,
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
                  priority: p1!.value,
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
                  priority: tasksCubit.selectedTask.priority,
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
                TaskFormRequestModel.updateUserInfo(
                  startDate: value.toString().toFormattedDate(
                    AppConstants.serverDateFormatPattern,
                  ),
                  taskId: tasksCubit.selectedTask.id,
                  name: tasksCubit.selectedTask.name,
                  description: tasksCubit.selectedTask.description,
                  priority: tasksCubit.selectedTask.priority,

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
                borderRadius: 12,
                commentsSection: BlocProvider<TasksCubit>.value(
                  value: tasksCubit,
                  child: CommentsSectionWidget(
                    taskId: tasksCubit.selectedTask.id.toString(),
                  ),
                ),
                updatesSection: BlocBuilder<TasksCubit, TasksState>(
                  buildWhen: (previous, current) => current.maybeWhen(
                    updatesEmpty: () => true,
                    updatesLoaded: (list) => true,
                    orElse: () => false,
                  ),
                  builder: (context, state) {
                    return const UpdatesSectionWidget(updates: []);
                  },
                ),
                attachmentsSection: BlocBuilder<TasksCubit, TasksState>(
                  buildWhen: (previous, current) => current.maybeWhen(
                    attachmentsEmpty: () => true,
                    attachmentsLoaded: (list) => true,
                    orElse: () => false,
                  ),
                  builder: (context, state) {
                    return AttachmentsSectionWidget(
                      onDownload: (file) {},
                      attachments: const [],
                    );
                  },
                ),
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
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.cardBackground,
          title: const Text(
            'إضافة تعليق',
            style: TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
          content: TextField(
            controller: _commentController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'إلغاء',
              hintStyle: const TextStyle(
                fontFamily: 'Bahij TheSansArabic',
                color: AppColors.secondaryText,
              ),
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
                _commentController.clear();
              },
              child: const Text(
                'إلغاء',
                style: TextStyle(
                  fontFamily: 'Bahij TheSansArabic',
                  color: AppColors.secondaryText,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (_commentController.text.trim().isNotEmpty) {
                  // _addNewComment(tasksCubit, _commentController.text.trim());
                  // tasksCubit.updateTaskData(
                  //   TaskFormRequestModel.updateUserInfo(
                  //     name: value,
                  //     taskId: widget.taskModel.id,
                  //   ),
                  // );
                }
                Navigator.of(context).pop();
                _commentController.clear();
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
                      priority: tasksCubit.selectedTask.priority,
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

  void _addNewComment(TasksCubit tasksCubit, String content) {
    // final newComment = CommentModel(
    //   id: DateTime.now().millisecondsSinceEpoch.toString(),
    //   userId: _currentUserId,
    //   userName: _currentUserName,
    //   userTitle: _currentUserTitle,
    //   avatarUrl: _currentUserAvatarUrl,
    //   content: content,
    //   timestamp: DateTime.now(),
    //   replies: [],
    // );
    // tasksCubit.addNewComment(newComment);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'تم إضافة التعليق بنجاح',
            style: TextStyle(fontFamily: 'Bahij TheSansArabic'),
          ),
          backgroundColor: AppColors.accentColor,
        ),
      );
    }
  }
}
