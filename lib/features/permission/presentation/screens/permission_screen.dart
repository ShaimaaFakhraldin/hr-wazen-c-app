import 'package:auto_route/annotations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/features/permission/presentation/cubits/permission_cubit.dart';
import 'package:hr_wazen/shared/shared.dart';
import 'package:hr_wazen/shared/widgets/custom_dropdown_widget.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

part 'permission_screen_content.dart';

@RoutePage()
class PermissionScreen extends StatelessWidget {
  const PermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PermissionCubit>(),
      child: _PermissionScreenContent(),
    );
  }
}