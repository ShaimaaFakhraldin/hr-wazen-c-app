import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendence_state.dart';
import 'package:hr_wazen/features/requests/requests.dart';
import 'package:hr_wazen/shared/widgets/custom_action_app_bar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';

part 'requests_screen_content.dart';

@RoutePage()
class RequestsScreen extends StatelessWidget {
  const RequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<RequestsCubit>()..loadAllRequestsData(),
      child: const _RequestsScreenContent(),
    );
  }
}
