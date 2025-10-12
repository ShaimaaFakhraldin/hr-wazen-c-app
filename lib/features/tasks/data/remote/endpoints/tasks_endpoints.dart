/// API Endpoints related to tasks and their resources (comments, files, etc.)
class TasksEndpoints {
  TasksEndpoints._(); // prevent instantiation

  static const String _base = 'tasks/';

  // ───── Tasks ─────
  static const String list = '${_base}get-tasks';
  static const String update = '${_base}update-task';
  static const String updateStatus = '${_base}move-task';

  // ───── Comments ─────
  static const String commentsList = '${_base}comments';
  static const String addComment = '${_base}store-comment';
  static const String updateComment = '${_base}update-comment';
  static const String deleteComment = '${_base}destroy-comment';
  static const String replyComment = '${_base}replay-comment';

  // ───── Files ─────
  static const String getFile = '${_base}get-files';
  static const String uploadFile = '${_base}store-files';
  static const String deleteFile = '${_base}delete-files';

  // ───── Updates ─────
  static const String getUpdates = '${_base}activities';
}
