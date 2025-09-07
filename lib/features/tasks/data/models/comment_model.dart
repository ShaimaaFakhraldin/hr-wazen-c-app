// Comment Data Models

import 'package:hr_wazen/features/tasks/data/models/comment_reply.dart';

class CommentModel {
  CommentModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userTitle,
    required this.avatarUrl,
    required this.content,
    required this.timestamp,
    this.replies = const [],
  });
  final String id;
  final String userId;
  final String userName;
  final String userTitle;
  final String avatarUrl;
  final String content;
  final DateTime timestamp;
  final List<CommentReply> replies;
}
