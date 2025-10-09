import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/events/data/models/events_data.dart';
import 'package:hr_wazen/features/events/presentation/widgets/events_widget.dart';
import 'package:hr_wazen/features/notification/data/models/notification_model.dart';
import 'package:hr_wazen/features/notification/presentation/cubits/notification_cubit.dart';
import 'package:hr_wazen/features/notification/presentation/widgets/notification_item.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/shared/shared.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';
import 'package:hr_wazen/shared/widgets/empty_view.dart';
import 'package:hr_wazen/shared/widgets/loading_list_view.dart';

part 'notification_screen_content.dart';

@RoutePage()
class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notificationCubit = context.read<NotificationCubit>();
    return BlocProvider.value(
      value: notificationCubit,
      child: const Scaffold(
        body: _NotificationView(),
      ),
    );
  }
}

class _NotificationView extends StatelessWidget {
  const _NotificationView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NotificationCubit, NotificationState>(
      listener: (previous, current) {
        current.maybeWhen(
          orElse: () {},
        );
      },

      buildWhen: (previous, current) => current.maybeWhen(
        notificationListEmpty: () => true,
        notificationListLoading: () => true,
        notificationListLoaded: (list) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        return state.maybeWhen(
          initial: () => const SizedBox(),
          notificationListLoading: () => LoadingListView(
            child: NotificationItem(
              notificationModel: NotificationModel.mock(),
            ),
          ),
          notificationListEmpty: () {
            return const EmptyView(emptyMessage: 'No Notifications Available');
          },
          notificationListLoaded: (list) => _NotificationScreenContent(
            notificationList: list,
          ),
          orElse: () {
            return const SizedBox.shrink();
          },
        );
      },
    );
  }
}
