import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';
import 'package:hr_wazen/features/events/presentation/cubits/events_cubit.dart';
import 'package:hr_wazen/features/events/presentation/widgets/events_widget.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/shared/shared.dart';

part 'events_screen_content.dart';

@RoutePage()
class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<EventCubit>(
      create: (_) => getIt<EventCubit>()..loadEventsList(),
      child: Scaffold(
        body: MainScrollBody(
          onRefresh: () async {
            await context.read<EventCubit>().loadEventsList();
          },
          header: SecondaryAppbar(
            title: context.l10n.upcomingEvents,
          ),
          mainView: const _NotificationView(),
        ),
      ),
    );
  }
}

class _NotificationView extends StatelessWidget {
  const _NotificationView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EventCubit, EventState>(
      listener: (previous, current) {
        current.maybeWhen(
          setSeenLoading: () {
            DialogLoading.showLoading(context: context);
          },
          setSeenSuccess: () {
            DialogLoading.hideLoading();
            context.successToast(
              message: context.l10n.updatedSuccess,
            );
          },
          setSeenError: (AppExceptions error) {
            DialogLoading.hideLoading();
            context.errorToast(
              message: error.message ?? '',
            );
          },
          orElse: () {},
        );
      },

      buildWhen: (previous, current) => current.maybeWhen(
        eventsListEmpty: () => true,
        eventsListLoading: () => true,
        eventsListLoaded: (list) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        return state.maybeWhen(
          initial: () => const SizedBox(),
          eventsListLoading: () => LoadingListView(
            child: EventsWidget(
              isLoading: true,
              onTap: () {},
              eventsData: EventsModel.mock(),
            ),
          ),
          eventsListEmpty: () {
            return const EmptyView(emptyMessage: 'No Events Available');
          },
          eventsListLoaded: (list) => _EventsScreenContent(
            events: list,
          ),
          orElse: () {
            return const SizedBox.shrink();
          },
        );
      },
    );
  }
}
