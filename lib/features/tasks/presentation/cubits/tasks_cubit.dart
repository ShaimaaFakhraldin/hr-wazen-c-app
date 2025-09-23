import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';

@injectable
class TasksCubit extends Cubit<TasksState> {
  TasksCubit() : super(const TasksState.initial());
  DateTime selectedDate = DateTime.now();
  List<CommentModel> comments = [];

  // Mock Updates Data
  List<UpdateModel> updates = [];

  // Mock Attachments Data
  List<AttachmentModel> attachments = [];
  void initializeMockComments() {
    comments = [
      CommentModel(
        id: '1',
        userId: 'user_1', // Current user
        userName: 'حسام محمد عبد العزيز',
        userTitle: 'مصمم تجربة المستخدم',
        avatarUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
        content:
            'الشاشة متكاملة ما شاء الله، بس نحتاج تأكيد إن المستخدم يقدر يراجع كل التفاصيل بدون تمرير كثير. ممكن نعيد ترتيب العناصر حسب الأهمية؟ خلي أول شيء يظهر: نوع الطلب، تاريخه، والحالة. الباقي ممكن يجي بعدين',
        timestamp: DateTime.now().subtract(
          const Duration(days: 2, hours: 5, minutes: 30),
        ),
        replies: [
          CommentReply(
            id: '1-1',
            userId: 'user_2',
            userName: 'محمد أحمد',
            userTitle: 'مدير المشروع',
            avatarUrl: 'https://randomuser.me/api/portraits/men/2.jpg',
            content:
                'فكرة ممتازة يا حسام! سنعمل على إعادة ترتيب الأولويات لضمان أفضل تجربة للمستخدم.',
            timestamp: DateTime.now().subtract(
              const Duration(days: 2, hours: 4, minutes: 15),
            ),
          ),
          CommentReply(
            id: '1-2',
            userId: 'user_1', // Current user reply
            userName: 'حسام محمد عبد العزيز',
            userTitle: 'مصمم تجربة المستخدم',
            avatarUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
            content:
                'أتفق تمامًا، التركيز على المعلومات الأساسية أولاً سيحسن من كفاءة المراجعة.',
            timestamp: DateTime.now().subtract(
              const Duration(days: 2, hours: 3),
            ),
          ),
        ],
      ),
      CommentModel(
        id: '2',
        userId: 'user_3',
        userName: 'سارة علي',
        userTitle: 'مهندسة برمجيات',
        avatarUrl: 'https://randomuser.me/api/portraits/women/4.jpg',
        content:
            'واجهت مشكلة صغيرة في عرض المرفقات على الأجهزة اللوحية، هل يمكن التحقق من ذلك؟',
        timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 10)),
        replies: [
          CommentReply(
            id: '2-1',
            userId: 'user_4',
            userName: 'علياء فهد',
            userTitle: 'فاحص جودة',
            avatarUrl: 'https://randomuser.me/api/portraits/women/5.jpg',
            content:
                'تم تسجيل الملاحظة، وسنقوم بفحصها في أقرب وقت ممكن. شكراً لك سارة.',
            timestamp: DateTime.now().subtract(
              const Duration(days: 1, hours: 8, minutes: 45),
            ),
          ),
        ],
      ),
      CommentModel(
        id: '3',
        userId: 'user_5',
        userName: 'خالد ناصر',
        userTitle: 'أخصائي دعم فني',
        avatarUrl: 'https://randomuser.me/api/portraits/men/6.jpg',
        content:
            'هل هناك تحديث بخصوص مشكلة عدم ظهور الإشعارات لبعض المستخدمين؟',
        timestamp: DateTime.now().subtract(const Duration(hours: 15)),
        replies: [],
      ),
      CommentModel(
        id: '4',
        userId: 'user_6',
        userName: 'نور الدين',
        userTitle: 'مصمم جرافيك',
        avatarUrl: 'https://randomuser.me/api/portraits/men/7.jpg',
        content:
            'أعجبني جداً التصميم الجديد للأيقونات، هل يمكن استخدامها في أقسام أخرى من التطبيق؟',
        timestamp: DateTime.now().subtract(
          const Duration(hours: 8, minutes: 20),
        ),
        replies: [
          CommentReply(
            id: '4-1',
            userId: 'user_7',
            userName: 'فاطمة الزهراء',
            userTitle: 'مديرة التصميم',
            avatarUrl: 'https://randomuser.me/api/portraits/women/8.jpg',
            content:
                'بالتأكيد يا نور، يمكننا مناقشة ذلك في اجتماعنا القادم لتحديد كيفية دمجها بشكل فعال.',
            timestamp: DateTime.now().subtract(
              const Duration(hours: 7, minutes: 5),
            ),
          ),
          CommentReply(
            id: '4-2',
            userId: 'user_1', // Current user reply
            userName: 'حسام محمد عبد العزيز',
            userTitle: 'مصمم تجربة المستخدم',
            avatarUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
            content: 'الأيقونات الجديدة رائعة جداً وتضيف لمسة جمالية للتطبيق.',
            timestamp: DateTime.now().subtract(
              const Duration(hours: 6, minutes: 30),
            ),
          ),
          CommentReply(
            id: '4-3',
            userId: 'user_6',
            userName: 'نور الدين',
            userTitle: 'مصمم جرافيك',
            avatarUrl: 'https://randomuser.me/api/portraits/men/7.jpg',
            content: 'شكراً لكم! متحمس لرؤية كيف ستظهر في الأقسام الأخرى.',
            timestamp: DateTime.now().subtract(
              const Duration(hours: 5, minutes: 10),
            ),
          ),
        ],
      ),
      CommentModel(
        id: '5',
        userId: 'user_8',
        userName: 'مريم يوسف',
        userTitle: 'أخصائية موارد بشرية',
        avatarUrl: 'https://randomuser.me/api/portraits/women/10.jpg',
        content:
            'هل تم الانتهاء من مراجعة سياسة الخصوصية الجديدة؟ نحتاج إلى اعتمادها قبل نهاية الأسبوع.',
        timestamp: DateTime.now().subtract(
          const Duration(hours: 3, minutes: 40),
        ),
        replies: [],
      ),
    ];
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
    attachments = [
      AttachmentModel(
        id: '1',
        fileName: 'بيانات صفحات التطبيق الاول لبحث الموظفين',
        fileType: 'XLS',
        fileSize: 1.4,
        fileSizeUnit: 'MB',
        downloadUrl: 'https://example.com/file1.xls',
      ),
      AttachmentModel(
        id: '2',
        fileName: 'صورة من شات العميل بطلبات الشرح',
        fileType: 'JPG',
        fileSize: 34,
        fileSizeUnit: 'MB',
        downloadUrl: 'https://example.com/file2.jpg',
      ),
      AttachmentModel(
        id: '3',
        fileName: 'ملف نموذج بيانات التطبيق بحديث تتطابق',
        fileType: 'PDF',
        fileSize: 12,
        fileSizeUnit: 'MB',
        downloadUrl: 'https://example.com/file3.pdf',
      ),
    ];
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
    final newComment = comments.firstWhere((c) => c.id == comment.id);
    newComment.replies.add(newReply);
    emit(TasksState.loadCommentsList(comments));
    emit(TasksState.onDeleteComment(newComment));
  }

  void onDeleteReplay(
    String replyId,
  ) {
    for (final comment in comments) {
      comment.replies.removeWhere((reply) => reply.id == replyId);
    }
    emit(TasksState.loadCommentsList(comments));
    emit(const TasksState.onDeleteReplay());
  }

  void onEditReplay(String replyId, String newContent) {
    for (final comment in comments) {
      for (final reply in comment.replies) {
        if (reply.id == replyId) {
          // Create a new reply with updated content
          final updatedReply = CommentReply(
            id: reply.id,
            userId: reply.userId,
            userName: reply.userName,
            userTitle: reply.userTitle,
            avatarUrl: reply.avatarUrl,
            content: newContent,
            timestamp: reply.timestamp,
          );

          // Replace the reply in the list
          final index = comment.replies.indexOf(reply);
          comment.replies.removeAt(index);
          comment.replies.insert(index, updatedReply);
          break;
        }
      }
    }
    emit(TasksState.loadCommentsList(comments));
    emit(const TasksState.onEditReplay());
  }

  void onUpdateComment(
    CommentModel comment,
    String newContent,
  ) {
    final commentIndex = comments.indexWhere((c) => c.id == comment.id);
    if (commentIndex != -1) {
      final comment = comments[commentIndex];
      final updatedComment = CommentModel(
        id: comment.id,
        userId: comment.userId,
        userName: comment.userName,
        userTitle: comment.userTitle,
        avatarUrl: comment.avatarUrl,
        content: newContent,
        timestamp: comment.timestamp,
        replies: comment.replies,
      );
      comments[commentIndex] = updatedComment;
    }
    emit(TasksState.loadCommentsList(comments));
    emit(TasksState.onUpdateComment(comment));
  }

  /// Handle date selection
  Future<void> onDateSelected(DateTime date, {bool withLoading = false}) async {
    selectedDate = date;
    if (withLoading) {
      emit(const TasksState.loading());
      await Future<void>.delayed(const Duration(seconds: 3)).then((_) {});
    }
    emit(TasksState.onDateSelectedChange(selectedDate));
    await loadTasksForSelectedDate(withLoading);
  }

  /// Load tasks for the selected date
  Future<void> loadTasksForSelectedDate(bool withLoading) async {
    emit(TasksState.loadTasksList(SampleData.getTasksForDate(selectedDate)));
  }

  @override
  void emit(TasksState state) {
    if (isClosed) return;
    super.emit(state);
  }

  Map<DateTime, List<TaskModel>> getEventsMap() {
    final map = <DateTime, List<TaskModel>>{};
    for (final task in SampleData.getSampleTasks()) {
      final date = DateTime(task.date.year, task.date.month, task.date.day);
      if (map[date] == null) {
        map[date] = [];
      }
      map[date]!.add(task);
    }
    return map;
  }
}
