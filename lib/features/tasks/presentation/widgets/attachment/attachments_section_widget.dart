import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/data/models/attachment_model.dart';
import 'package:hr_wazen/features/tasks/presentation/cubits/tasks_cubit.dart';
import 'package:hr_wazen/features/tasks/presentation/cubits/tasks_state.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/attachment/attachment_item_widget.dart';
import 'package:hr_wazen/shared/widgets/loading_list_view.dart';

class AttachmentsSectionWidget extends StatelessWidget {
  const AttachmentsSectionWidget({super.key});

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
          attachmentsLoading: () => true,
          attachmentsEmpty: () => true,
          attachmentsLoaded: (list) => true,
          orElse: () => false,
        );
      },
      buildWhen: (previous, current) => current.maybeWhen(
        attachmentsLoading: () => true,
        attachmentsEmpty: () => true,
        attachmentsLoaded: (list) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          attachmentsLoading: () => true,
          orElse: () => false,
        );
        return state.maybeWhen(
          initial: () => const SizedBox(),
          attachmentsLoading: () => LoadingListView(
            child: AttachmentItemWidget(
              attachment: AttachmentModel.mock(),
            ),
          ),
          attachmentsLoaded: (_) {
            return _AttachmentsSectionWidget(
              isLoading: isLoading,
            );
          },
          orElse: () {
            return _AttachmentsSectionWidget(
              isLoading: isLoading,
            );
          },
        );
      },
    );
  }
}

class _AttachmentsSectionWidget extends StatelessWidget {
  const _AttachmentsSectionWidget({
    required this.isLoading,
    super.key,
  });

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<TasksCubit>();
    return Container(
      alignment: Alignment.topCenter,

      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: tasksCubit.allAttachments.isEmpty
          ? Container(
              height: 50,
              margin: const EdgeInsetsGeometry.only(top: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    context.l10n.noAttachments,
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppColors.secondaryText,
                      fontFamily: 'Bahij TheSansArabic',
                    ),
                  ),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: tasksCubit.allAttachments.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final attachment = tasksCubit.allAttachments[index];
                return AttachmentItemWidget(
                  attachment: attachment,
                );
              },
            ),
    );
  }
}
