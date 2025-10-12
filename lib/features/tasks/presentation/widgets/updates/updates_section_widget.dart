import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/shared/widgets/loading_list_view.dart';

class UpdatesSectionWidget extends StatelessWidget {
  const UpdatesSectionWidget({super.key});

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
          activitiesListLoading: () => true,
          activitiesListEmpty: () => true,
          activitiesListLoaded: (e) => true,
          orElse: () => false,
        );
      },
      buildWhen: (previous, current) => current.maybeWhen(
        activitiesListLoading: () => true,
        activitiesListEmpty: () => true,
        activitiesListLoaded: (list) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        final model = CommentModel.mock();
        final isLoading = state.maybeWhen(
          activitiesListLoading: () => true,
          orElse: () => false,
        );
        return state.maybeWhen(
          initial: () => const SizedBox(),
          activitiesListLoading: () => LoadingListView(
            child: CommentItemWidget(
              comment: model,
              isLoading: isLoading,
            ),
          ),
          attachmentsLoaded: (_) {
            return _UpdatesSectionWidget(
              isLoading: isLoading,
            );
          },
          orElse: () {
            return _UpdatesSectionWidget(
              isLoading: isLoading,
            );
          },
        );
      },
    );
  }
}

class _UpdatesSectionWidget extends StatelessWidget {
  const _UpdatesSectionWidget({
    required this.isLoading,
    super.key,
  });

  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<TasksCubit>();
    return Container(
      alignment: Alignment.topCenter,
      child: !isLoading && tasksCubit.allActivities.isEmpty
          ? Center(
              child: Text(
                context.l10n.noUpdates,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.secondaryText,
                  fontFamily: 'Bahij TheSansArabic',
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: tasksCubit.allActivities.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                return ExpandableUpdateItem(
                  update: tasksCubit.allActivities[index],
                  index: index,
                );
              },
            ),
    );
  }
}
