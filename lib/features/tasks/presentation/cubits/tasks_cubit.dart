import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/features/tasks/domain/use_cases/get_tasks_list_use_case.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';

@injectable
class TasksCubit extends Cubit<TasksState> {
  TasksCubit(this.taskGetStationeryRequestListUseCase)
    : super(const TasksState.initial());
  final TaskGetStationeryRequestListUseCase taskGetStationeryRequestListUseCase;

  List<TaskModel> tasksDay = [];
  List<TaskModel> allTasks = [];
  DateTime selectedDate = DateTime.now();
  List<CommentModel> comments = [];

  // Mock Updates Data
  List<UpdateModel> updates = [];

  // Mock Attachments Data
  List<AttachmentModel> attachments = [];

  void initializeMockComments() {
    emit(TasksState.loadCommentsList(comments));
  }

  void initializeMockUpdates() {
    updates = [
      UpdateModel(
        id: '1',
        userName: 'حسام محمد عبد العزيز',
        action: 'قام بتغيير مدة نهاية المهمة من 1 مارس,2025 إلى 1 أكتوبر,2026',
        timestamp: DateTime(2026, 6, 1, 15, 45),
      ),
      UpdateModel(
        id: '2',
        userName: 'حسام محمد عبد العزيز',
        action: 'قام بتغيير أولوية المهمة من منخفضة إلى عالية',
        timestamp: DateTime(2025, 6, 15, 15, 40),
      ),
      UpdateModel(
        id: '3',
        userName: 'حسام محمد عبد العزيز',
        action: 'قام بإنشاء هذه المهمة',
        timestamp: DateTime(2025, 6, 15, 15, 40),
      ),
    ];
    emit(TasksState.loadUpdatesList(updates));
  }

  void initializeMockAttachments() {
    emit(TasksState.loadAttachmentsList(attachments));
  }

  void addNewComment(CommentModel comment) {
    emit(TasksState.onAddNewComment(comment));
    comments.insert(0, comment);
    emit(TasksState.loadCommentsList(comments));
  }

  void onDeleteComment(CommentModel comment) {
    comments.removeWhere((item) => item.id == comment.id);
    emit(TasksState.loadCommentsList(comments));
    emit(TasksState.onDeleteComment(comment));
  }

  void onReplyComment(CommentModel comment, CommentReply newReply) {
    // final newComment = comments.firstWhere((c) => c.id == comment.id);
    // newComment.replies.add(newReply);
    // emit(TasksState.loadCommentsList(comments));
    // emit(TasksState.onDeleteComment(newComment));
  }

  void onDeleteReplay(
    String replyId,
  ) {
    // for (final comment in comments) {
    //   comment.replies.removeWhere((reply) => reply.id == replyId);
    // }
    // emit(TasksState.loadCommentsList(comments));
    // emit(const TasksState.onDeleteReplay());
  }

  void onEditReplay(String replyId, String newContent) {
    // for (final comment in comments) {
    //   for (final reply in comment.replies) {
    //     if (reply.id == replyId) {
    //       // Create a new reply with updated content
    //       final updatedReply = CommentReply(
    //         id: reply.id,
    //         userId: reply.userId,
    //         userName: reply.userName,
    //         userTitle: reply.userTitle,
    //         avatarUrl: reply.avatarUrl,
    //         content: newContent,
    //         timestamp: reply.timestamp,
    //       );
    //
    //       // Replace the reply in the list
    //       final index = comment.replies.indexOf(reply);
    //       comment.replies.removeAt(index);
    //       comment.replies.insert(index, updatedReply);
    //       break;
    //     }
    //   }
    // }
    emit(TasksState.loadCommentsList(comments));
    emit(const TasksState.onEditReplay());
  }

  void onUpdateComment(
    CommentModel comment,
    String newContent,
  ) {
    // final commentIndex = comments.indexWhere((c) => c.id == comment.id);
    // if (commentIndex != -1) {
    //   final comment = comments[commentIndex];
    //   final updatedComment = CommentModel(
    //     id: comment.id,
    //     userId: comment.userId,
    //     userName: comment.userName,
    //     userTitle: comment.userTitle,
    //     avatarUrl: comment.avatarUrl,
    //     content: newContent,
    //     timestamp: comment.timestamp,
    //     replies: comment.replies,
    //   );
    //   comments[commentIndex] = updatedComment;
    // }
    emit(TasksState.loadCommentsList(comments));
    emit(TasksState.onUpdateComment(comment));
  }

  /// Handle date selection
  Future<void> onDateSelected(DateTime date, {bool withLoading = false}) async {
    selectedDate = date;
    if (withLoading) {
      emit(const TasksState.loadingList());
      await loadTasksForSelectedDate(withLoading);
    } else {
      final filteredList = allTasks
          .where(
            (task) =>
                DateTime(
                  DateTime.parse(task.startDate).year,
                  DateTime.parse(task.startDate).month,
                  DateTime.parse(task.startDate).day,
                ) ==
                DateTime(date.year, date.month, date.day),
          )
          .toList();
      tasksDay = filteredList;
      emit(TasksState.loadTasksDayList(tasksDay));
    }

    emit(TasksState.onDateSelectedChange(selectedDate));
  }

  /// Load tasks for the selected date
  Future<void> loadTasksForSelectedDate(bool withLoading) async {
    final response = await taskGetStationeryRequestListUseCase.execute();
    await response.fold(
      (failure) {
        emit(TasksState.error(failure));
      },
      (success) async {
        if (success.data != null && success.data!.isNotEmpty) {
          allTasks = success.data!;
          emit(TasksState.loadTasksList(success.data!));
        } else {
          emit(const TasksState.emptyList());
        }
      },
    );
  }

  @override
  void emit(TasksState state) {
    if (isClosed) return;
    super.emit(state);
  }

  Map<DateTime, List<TaskModel>> getEventsMap() {
    final map = <DateTime, List<TaskModel>>{};
    // for (final task in SampleData.getSampleTasks()) {
    //   final date = DateTime(task.date.year, task.date.month, task.date.day);
    //   if (map[date] == null) {
    //     map[date] = [];
    //   }
    //   map[date]!.add(task);
    // }
    return map;
  }
}
