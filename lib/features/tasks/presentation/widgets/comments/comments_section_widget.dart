import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_model.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/comments/comment_item_widget.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/shared/widgets/loading_list_view.dart';
import 'package:hr_wazen/shared/widgets/page_container.dart';

class CommentsSectionWidget extends StatefulWidget {
  const CommentsSectionWidget(
      {required this.taskId, this.isFromTasks = false, super.key});
  final String taskId;
  final bool isFromTasks;

  @override
  State<CommentsSectionWidget> createState() => _CommentsSectionWidgetState();
}

class _CommentsSectionWidgetState extends State<CommentsSectionWidget> {
  @override
  void initState() {
    super.initState();
    if (widget.isFromTasks) {
      context.read<TasksCubit>().loadCommentsList(widget.taskId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TasksCubit, TasksState>(
      listener: (previous, current) {
        current.maybeWhen(
          orElse: () {},
        );
      },
      listenWhen: (previous, current) {
        return current.maybeWhen(
          commentsLoading: () => true,
          commentsEmpty: () => true,
          commentsLoaded: (list) => true,
          orElse: () => false,
        );
      },

      buildWhen: (previous, current) => current.maybeWhen(
        commentsLoading: () => true,
        commentsEmpty: () => true,
        commentsLoaded: (list) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        final model = CommentModel.mock();
        final isLoading = state.maybeWhen(
          commentsLoading: () => true,
          orElse: () => false,
        );
        return state.maybeWhen(
          initial: () => const SizedBox(),
          commentsLoading: () => LoadingListView(
            child: CommentItemWidget(
              comment: model,
              isLoading: isLoading,
            ),
          ),
          commentsLoaded: (list) {
            return _CommentsSectionWidget(
              isLoading: isLoading,
              isFromTasks: widget.isFromTasks,
            );
          },
          orElse: () {
            return _CommentsSectionWidget(
              isLoading: isLoading,
              isFromTasks: widget.isFromTasks,

            );
          },
        );
      },
    );
  }
}

class _CommentsSectionWidget extends StatelessWidget {
  const _CommentsSectionWidget({
    required this.isLoading,
    required this.isFromTasks,
    super.key,
  });

  final bool isLoading;
  final bool isFromTasks;
  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<TasksCubit>();
    return Container(
      alignment: Alignment.topCenter,
      child: !isLoading && tasksCubit.allComments.isEmpty
          ? Text(
              context.l10n.noCommentsYet,
              style: context.labelSmall?.copyWith(
                fontSize: 16,
                // color: AppColors.secondaryText,
              ),
            )
          : ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: tasksCubit.allComments.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        separatorBuilder: (context, index) =>
        const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final comment = tasksCubit.allComments[index];
          return CommentItemWidget(
            comment: comment,
            isLoading: isLoading,
          );
        },
      ),
    );
  }
}
