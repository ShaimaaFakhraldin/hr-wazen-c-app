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
  const CommentsSectionWidget({required this.taskId, super.key});

  final String taskId;

  @override
  State<CommentsSectionWidget> createState() => _CommentsSectionWidgetState();
}

class _CommentsSectionWidgetState extends State<CommentsSectionWidget> {
  @override
  void initState() {
    super.initState();
    context.read<TasksCubit>().loadCommentsList(widget.taskId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TasksCubit, TasksState>(
      listener: (previous, current) {
        current.maybeWhen(
          orElse: () {},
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
        return state.maybeWhen(
          initial: () => const SizedBox(),
          commentsLoading: () => LoadingListView(
            child: CommentItemWidget(
              comment: model,
            ),
          ),
          commentsEmpty: () {
            return _CommentsSectionWidget(
              comments: const [],
              onUpdate: (List<CommentModel> p1, String status) {},
            );
          },
          commentsLoaded: (list) => _CommentsSectionWidget(
            comments: list,
            onUpdate: (List<CommentModel> p1, String status) {},
          ),
          orElse: () {
            return const SizedBox.shrink();
          },
        );
      },
    );
  }
}

class _CommentsSectionWidget extends StatelessWidget {
  const _CommentsSectionWidget({
    required this.comments,
    required this.onUpdate,
    super.key,
  });

  final List<CommentModel> comments;
  final void Function(List<CommentModel>, String status) onUpdate;

  @override
  Widget build(BuildContext context) {
    return PageContainer(
      verticalPadding: 0,
      child: Container(
        padding: const EdgeInsetsGeometry.only(bottom: 16),
        alignment: Alignment.topCenter,
        child: comments.isEmpty
            ? Center(
                child: Text(
                  context.l10n.noCommentsYet,
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.secondaryText,
                    fontFamily: 'Bahij TheSansArabic',
                  ),
                ),
              )
            : ListView.separated(
                itemCount: comments.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final comment = comments[index];
                  return CommentItemWidget(
                    comment: comment,
                  );
                },
              ),
      ),
    );
  }
}
