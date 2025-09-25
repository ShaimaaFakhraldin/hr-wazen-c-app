import 'package:auto_route/auto_route.dart';
import 'package:awesome_datetime_picker/awesome_datetime_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secandery_appBar.dart';

const String _currentUserId = 'user_1';
const String _currentUserName = 'حسام محمد عبد العزيز';
const String _currentUserTitle = 'مصمم تجربة المستخدم';
const String _currentUserAvatarUrl =
    'https://randomuser.me/api/portraits/men/1.jpg';
const String _taskTitle = 'مهمة';
const String _addCommentTitle = 'إضافة تعليق';
const String _addCommentHint = 'اكتب تعليقك هنا...';
const String _cancelText = 'إلغاء';
const String _sendText = 'إرسال';
const String _commentAddedText = 'تم إضافة التعليق بنجاح';

@RoutePage()
class RequestDetailsScreen extends StatefulWidget {
  const RequestDetailsScreen({super.key});

  @override
  State<RequestDetailsScreen> createState() => _RequestDetailsScreenState();
}

class _RequestDetailsScreenState extends State<RequestDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final TextEditingController _commentController = TextEditingController();

  @override
  void initState() {
    context.read<TasksCubit>()
      ..initializeMockComments()
      ..initializeMockUpdates()
      ..initializeMockAttachments();
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<TasksCubit>();
    return Scaffold(
      backgroundColor: AppColors.lightPrimary,
      floatingActionButton: _tabController.index == 0
          ? _buildFloatingActionButton(tasksCubit, context)
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: MainBody(
        header: const SecondaryAppbar(title: _taskTitle, withMore: true),
        mainView: _buildMainContent(tasksCubit, context),
      ),
    );
  }

  Widget _buildMainContent(TasksCubit tasksCubit, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        const TaskTitleSectionWidget(),
        const SizedBox(height: 20),
        const TaskDescriptionSectionWidget(),
        const SizedBox(height: 20),
        TaskStatusSectionWidget(
          currentStatus: TaskStatusEnum.inProgress,
          currentPriority: TaskPriorityEnum.high,
          onStatusChanged: (TaskStatusEnum? p1) {},
          onPriorityChanged: (TaskPriorityEnum? p1) {},
        ),
        const SizedBox(height: 20),
        TaskDurationSectionWidget(
          onEndDateSelected: (AwesomeDateTime value) {},
          onStartDateSelected: (AwesomeDateTime value) {},
          selectedStartDate: '1 يونيو,2026',
          selectedEndDate: '1 أكتوبر,2026',
        ),
        BlocConsumer<TasksCubit, TasksState>(
          builder: (context, state) {
            return TabSectionWidget(
              tabController: _tabController,
              borderRadius: 12,
              commentsSection: BlocBuilder<TasksCubit, TasksState>(
                builder: (context, state) {
                  return CommentsSectionWidget(
                    comments: tasksCubit.comments,
                    currentUserId: _currentUserId,
                    onUpdate: (updatedComments, status) {},
                  );
                },
              ),
              updatesSection: BlocBuilder<TasksCubit, TasksState>(
                buildWhen: (previous, current) => current.maybeWhen(
                  emptyUpdatesList: () => true,
                  loadUpdatesList: (list) => true,
                  orElse: () => false,
                ),
                builder: (context, state) {
                  return UpdatesSectionWidget(updates: tasksCubit.updates);
                },
              ),
              attachmentsSection: BlocBuilder<TasksCubit, TasksState>(
                buildWhen: (previous, current) => current.maybeWhen(
                  emptyAttachmentsList: () => true,
                  loadAttachmentsList: (list) => true,
                  orElse: () => false,
                ),
                builder: (context, state) {
                  return AttachmentsSectionWidget(
                    onDownload: (file) {},
                    attachments: tasksCubit.attachments,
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
            _addCommentTitle,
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
              hintText: _addCommentHint,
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
                _cancelText,
                style: TextStyle(
                  fontFamily: 'Bahij TheSansArabic',
                  color: AppColors.secondaryText,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (_commentController.text.trim().isNotEmpty) {
                  _addNewComment(tasksCubit, _commentController.text.trim());
                }
                Navigator.of(context).pop();
                _commentController.clear();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentColor,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                _sendText,
                style: TextStyle(fontFamily: 'Bahij TheSansArabic'),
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
            _commentAddedText,
            style: TextStyle(fontFamily: 'Bahij TheSansArabic'),
          ),
          backgroundColor: AppColors.accentColor,
        ),
      );
    }
  }
}
