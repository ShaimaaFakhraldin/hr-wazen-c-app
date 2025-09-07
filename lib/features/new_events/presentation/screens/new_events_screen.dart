import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/features/home/data/models/events_data.dart';
import 'package:hr_wazen/features/home/presentation/widgets/events_widget.dart';
import 'package:hr_wazen/features/new_events/presentation/cubits/new_events_cubit.dart';
import 'package:hr_wazen/shared/shared.dart';
part 'new_events_screen_content.dart';

@RoutePage()
class NewEventsScreen extends StatelessWidget {
  const NewEventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<NewEventsCubit>(),
      child: const _NewEventsScreenContent(),
    );
  }
}
