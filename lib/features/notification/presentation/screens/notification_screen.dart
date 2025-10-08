import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/features/events/data/models/events_data.dart';
import 'package:hr_wazen/features/events/presentation/cubits/events_cubit.dart';
import 'package:hr_wazen/features/events/presentation/widgets/events_widget.dart';

part 'notification_screen_content.dart';

@RoutePage()
class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<EventsCubit>(),
      child: const _EventsScreenContent(),
    );
  }
}
