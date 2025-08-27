import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/core/utilities/validation.dart';
import 'package:hr_wazen/features/login/data/models/login_form_entity.dart';
import 'package:hr_wazen/features/login/presentation/cubits/login_cubit.dart';
import 'package:hr_wazen/features/login/presentation/cubits/login_state.dart';
import 'package:hr_wazen/features/login/presentation/widgets/email_widget.dart';
import 'package:hr_wazen/features/login/presentation/widgets/password_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/app_button.dart';
import 'package:hr_wazen/shared/widgets/app_textfield.dart';

part 'login_scene_content.dart';

@RoutePage()
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LoginCubit>(),
      child: const _LoginSceneContent(),
    );
  }
}
