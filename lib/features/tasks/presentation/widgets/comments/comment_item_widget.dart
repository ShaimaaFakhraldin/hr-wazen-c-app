import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_constants.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_model.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_reply.dart';
import 'package:hr_wazen/features/tasks/data/models/task_form_request_model.dart';
import 'package:hr_wazen/features/tasks/presentation/cubits/tasks_cubit.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/comments/reply_item_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/comments/user_avatar_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
import 'package:hr_wazen/shared/project/directional_svg.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/sheets/modal_sheet_wrapper.dart';

class CommentItemWidget extends StatefulWidget {
  const CommentItemWidget({
    required this.comment,
    required this.isLoading,
    super.key,
  });

  final CommentModel comment;
  final bool isLoading;

  @override
  State<CommentItemWidget> createState() => _CommentItemWidgetState();
}

class _CommentItemWidgetState extends State<CommentItemWidget> {
  bool showReplies = false;

  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<TasksCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Main Comment
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Info Row with Action Icons
            MainCardWidget(
              child: Column(
                children: [
                  Row(
                    children: [
                      UserAvatarWidget(
                        avatarUrl: '${widget.comment.auther?.avatarUrl}',
                        size: 40,
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${widget.comment.auther?.email}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: context.primary,
                              fontFamily: 'Bahij TheSansArabic',
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Text(
                            widget.comment.comment,
                            style: TextStyle(
                              fontWeight: FontWeight.normal,
                              fontSize: 12,
                              color: context.colorScheme.secondary,
                              fontFamily: 'Bahij TheSansArabic',
                            ),
                            textAlign: TextAlign.right,
                          ),
                        ],
                      ),
                      const Spacer(),
                      // Action Icons (Edit and Delete) - Only for current user
                      if (widget.comment.auther?.id ==
                          context.read<AttendanceCubit>().userModel.operatorId)
                        Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFF6B6B),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: IconButton(
                                onPressed: () {
                                  // Delete comment functionality
                                  _showDeleteCommentDialog(
                                    widget.comment,
                                    tasksCubit,
                                    context,
                                  );
                                },
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.white,
                                  size: 16,
                                ),
                                padding: EdgeInsets.zero,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: const Color(0xFF00BCD4),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: IconButton(
                                onPressed: () {
                                  _showEditCommentDialog(
                                    widget.comment,
                                    tasksCubit,
                                    context,
                                  );
                                },
                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.white,
                                  size: 16,
                                ),
                                padding: EdgeInsets.zero,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: DirectionalSvg(
                          assetName: Assets.svg.icHighLight.path,
                          size: 19,

                          colorFilter: widget.isLoading
                              ? ColorFilter.mode(
                                  context.shimmerColor,
                                  BlendMode.srcIn,
                                )
                              : null,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          widget.comment.comment,
                          textAlign: TextAlign.start,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Bahij TheSansArabic',
                            fontWeight: FontWeight.w500,
                            height: 1.50,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        widget.comment.createdAt.toFormattedDate(
                          AppConstants.timeDateFormatPattern,
                        ),
                        style: const TextStyle(
                          color: Color(0xFF636E72) /* Neutral- */,
                          fontSize: 12,
                          fontFamily: 'Bahij TheSansArabic',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          setState(() {
                            showReplies = !showReplies;
                          });
                        },
                        borderRadius: BorderRadius.circular(8),
                        child: Row(
                          children: [
                            Assets.svg.icChat.svg(
                              width: AppDimens.f2XL,
                              height: AppDimens.f2XL,
                              colorFilter: widget.isLoading
                                  ? ColorFilter.mode(
                                      context.shimmerColor,
                                      BlendMode.srcIn,
                                    )
                                  : null,
                            ),
                            const SizedBox(width: AppDimens.x5s),
                            Text(
                              widget.comment.replies.length.toString(),
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),

                      _buildReplyButton(widget.comment, tasksCubit, context),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        // Replies Section
        if (widget.comment.replies.isNotEmpty)
          Visibility(
            visible: showReplies,
            child: Column(
              children: [
                Stack(
                  children: [
                    Container(
                      height: 50,
                      alignment: AlignmentDirectional.centerEnd,
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: context.l10n.replyToCommentTitle,
                              style: const TextStyle(
                                color: Color(0xFF636E72) /* Neutral- */,
                                fontSize: 12,
                                fontFamily: 'Bahij TheSansArabic',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            TextSpan(
                              text: widget.comment.auther?.username,
                              style: const TextStyle(
                                color: Color(0xFFEA1C1C),
                                fontSize: 12,
                                fontFamily: 'Bahij TheSansArabic',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(
                        right: 16,
                        left: 16,
                      ),
                      child: Column(
                        children: [
                          ...widget.comment.replies.asMap().entries.map((
                            entry,
                          ) {
                            final i = entry.key;
                            final reply = entry.value;
                            return ReplyItemWidget(
                              reply: reply,
                              isFirst: i == 0,
                              isLast: i != widget.comment.replies.length - 1,
                              currentUserId: context
                                  .read<AttendanceCubit>()
                                  .userModel
                                  .operatorId,
                              isLoading: widget.isLoading,
                            );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }

  void _showEditCommentDialog(
    CommentModel comment,
    TasksCubit tasksCubit,
    BuildContext context,
  ) {
    final editController = TextEditingController(text: comment.comment);

    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          key: UniqueKey(),
          backgroundColor: AppColors.cardBackground,
          title: Text(
            context.l10n.editCommentTitle,
            style: const TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
          content: TextField(
            controller: editController,
            maxLines: 4,
            decoration: InputDecoration(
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
                if (editController.text.trim().isNotEmpty) {
                  tasksCubit.onEditeComment(
                    TaskFormRequestModel(
                      comment: editController.text.trim(),
                      commentId: comment.id,
                      taskId: tasksCubit.selectedTask.id,
                      mentionedUsersId: <int?>[
                        comment.auther?.id,
                      ].where((e) => e != null).cast<int>().toList(),
                    ),
                  );
                }
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentColor,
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

  void _showDeleteCommentDialog(
    CommentModel comment,
    TasksCubit tasksCubit,
    BuildContext context,
  ) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.cardBackground,
          title: Text(
            context.l10n.deleteCommentTitle,
            style: const TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
          content: Text(
            context.l10n.deleteCommentConfirmation,
            style: const TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              color: AppColors.primaryText,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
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
                tasksCubit.onDeleteComment(
                  TaskFormRequestModel(
                    commentId: comment.id,
                    taskId: tasksCubit.selectedTask.id,
                  ),
                );
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF6B6B),
                foregroundColor: Colors.white,
              ),
              child: Text(
                context.l10n.delete,
                style: const TextStyle(fontFamily: 'Bahij TheSansArabic'),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildReplyButton(
    CommentModel commentId,
    TasksCubit tasksCubit,
    BuildContext context,
  ) {
    return InkWell(
      onTap: () => _showAddReplyDialog(commentId, tasksCubit, context),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
        child: Icon(Icons.reply, size: 20, color: context.primary),
      ),
    );
  }

  void _showAddReplyDialog(
    CommentModel comment,
    TasksCubit tasksCubit,
    BuildContext context,
  ) {
    final replyController = TextEditingController();

    ///TODO need to add alll .addAll(comment.mentions!)
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.cardBackground,
          title: Text(
            context.l10n.addReplyTitle,
            style: const TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
          content: TextField(
            controller: replyController,
            maxLines: 4,
            decoration: InputDecoration(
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
                if (replyController.text.trim().isNotEmpty) {
                  tasksCubit.onAddReplayComment(
                    TaskFormRequestModel(
                      comment: replyController.text.trim(),
                      commentId: comment.id,
                      taskId: tasksCubit.selectedTask.id,
                      mentionedUsersId: <int?>[
                        comment.auther?.id,
                      ].where((e) => e != null).cast<int>().toList(),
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

}
