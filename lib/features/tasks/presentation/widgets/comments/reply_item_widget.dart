import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_replay_model.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_reply.dart';
import 'package:hr_wazen/features/tasks/presentation/cubits/tasks_cubit.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/comments/user_avatar_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/directional_svg.dart';

class ReplyItemWidget extends StatelessWidget {
  const ReplyItemWidget({
    required this.currentUserId,
    required this.isLoading,
    required this.reply,
    required this.isLast,
    required this.isFirst,
    super.key,
  });

  final CommentReplayModel reply;
  final int? currentUserId;

  final bool isLast;
  final bool isFirst;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      key: UniqueKey(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // line widget
          IntrinsicHeight(
            child: Stack(
              children: [
                DirectionalSvg(
                  assetName: Assets.svg.replyRow.path,
                  colorFilter: ColorFilter.mode(
                    context.primary,
                    BlendMode.srcIn,
                  ),
                  size: 110,
                ),

                // svg(height: 110),
                Visibility(
                  visible: isLast,
                  child: PositionedDirectional(
                    top: 98,
                    start: 7,
                    bottom: 0,
                    child: Container(
                      width: 1.2,
                      // 00B894
                      color: context.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.only(top: isFirst ? 45 : 10),
                  padding: const EdgeInsets.all(12),
                  decoration: ShapeDecoration(
                    color: context.primary.withValues(
                      alpha: 0.1,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    shadows: const [
                      BoxShadow(
                        color: Color(0x4C9B9B9B),
                        blurRadius: 5,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          // User Info
                          UserAvatarWidget(
                            avatarUrl: reply.auther?.avatar ?? '',
                            size: 40,
                          ),
                          const SizedBox(width: 12),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                reply.comment ?? context.l10n.none,
                                style: context.labelSmall!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: context.primary,
                                ),
                                textAlign: TextAlign.right,
                              ),

                              Text(
                                reply.auther?.username ?? '',
                                style: context.labelSmall!.copyWith(
                                  fontWeight: FontWeight.normal,
                                  fontSize: 12,
                                  color: context.colorScheme.secondary,
                                ),
                                textAlign: TextAlign.right,
                              ),
                            ],
                          ),
                          const Spacer(),

                          /// TODO  this actions not activated from backend
                          // Action Icons (Edit and Delete) - Only for current user
                          // if (reply.auther != null &&
                          //     reply.auther!.id == currentUserId)
                          //   Row(
                          //     children: [
                          //       Container(
                          //         width: 32,
                          //         height: 32,
                          //         decoration: BoxDecoration(
                          //           color: const Color(0xFFFF6B6B),
                          //           borderRadius: BorderRadius.circular(8),
                          //         ),
                          //         child: IconButton(
                          //           onPressed: () {
                          //             // Delete reply functionality
                          //             // _showDeleteReplyDialog(reply.id, context);
                          //           },
                          //           icon: const Icon(
                          //             Icons.delete,
                          //             color: Colors.white,
                          //             size: 16,
                          //           ),
                          //           padding: EdgeInsets.zero,
                          //         ),
                          //       ),
                          //       const SizedBox(width: 8),
                          //       Container(
                          //         width: 32,
                          //         height: 32,
                          //         decoration: BoxDecoration(
                          //           color: const Color(0xFF00BCD4),
                          //           borderRadius: BorderRadius.circular(8),
                          //         ),
                          //         child: IconButton(
                          //           onPressed: () {
                          //             // Edit reply functionality
                          //             _showEditReplyDialog(reply, context);
                          //           },
                          //           icon: const Icon(
                          //             Icons.edit,
                          //             color: Colors.white,
                          //             size: 16,
                          //           ),
                          //           padding: EdgeInsets.zero,
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Reply Content
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Assets.svg.icHighLight.svg(
                              width: 19,
                              height: 19,
                              colorFilter: isLoading
                                  ? ColorFilter.mode(
                                      context.shimmerColor,
                                      BlendMode.srcIn,
                                    )
                                  : null,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              reply.comment ?? context.l10n.none,
                              textAlign: TextAlign.start,
                              style: context.labelSmall!.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 1.50,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            reply.createdAt ?? '',
                            // formatTimestamp(reply.timestamp),
                            style: context.labelSmall!.copyWith(
                              color: context.colorScheme.onSurface.withValues(
                                alpha: .5,
                              ),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}
