import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/shared/shared.dart';
import 'package:hr_wazen/shared/widgets/loading_list_view.dart';

part 'tasks_content.dart';

@RoutePage()
class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocProvider(
      create: (_) => getIt<TasksCubit>()..loadTasksForSelectedDate(),
      child: Scaffold(
        appBar: AppBar(title: Text(context.l10n.tasks)),
        body: const _HolidaysView(),
      ),
    );
  }
}

class _HolidaysView extends StatelessWidget {
  const _HolidaysView();

  @override
  Widget build(BuildContext context) {
    final holidaysCubit = context.read<TasksCubit>();

    return BlocConsumer<TasksCubit, TasksState>(
      listener: (previous, state) {
        state.whenOrNull(
          openTask: () {
            context.router.pushNamed(RoutePaths.requestDetails);
            context.successToast(message: '');
          },
        );
      },
      builder: (context, state) {
        return state.maybeWhen(
          initial: () => const SizedBox(),
          loading: () => LoadingListView(
            child: TaskCard(
              task: SampleData.getTasksForDate(DateTime.now())[0],
              onTap: () {
                context.router.pushNamed(RoutePaths.requestDetails);
              },
            ),
          ),
          emptyList: () {
            return const EmptyView(emptyMessage: "noItemsFound");
          },
          loadTasksList: (tasks) {
            print("tajjjjjjjjjjjjjjj");
            print(tasks);
            return _TasksContent(tasks: tasks);
          },
          error: (error) {
            return ErrorView(error: error, onRetry: () {});
          },
          orElse: () => const SizedBox(),
        );
      },
    );
  }
}
