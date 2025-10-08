import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/core/services/email_service.dart';
import 'package:hr_wazen/features/contact_us_create_task/presentation/cubits/contact_us_create_task_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

part 'contact_us_create_task_screen_content.dart';

@RoutePage()
class ContactUsCreateTaskScreen extends StatelessWidget {
  const ContactUsCreateTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ContactUsCreateTaskCubit>(),
      child: _ContactUsCreateTaskScreenContent(),
    );
  }
}
