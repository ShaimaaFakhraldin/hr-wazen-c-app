import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/security/presentation/cubits/security_cubit.dart';
import 'package:hr_wazen/features/security/presentation/cubits/security_state.dart';
import 'package:hr_wazen/features/security/presentation/widgets/confirm_button.dart';
import 'package:hr_wazen/features/security/presentation/widgets/validation_container_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secandery_appBar.dart';
import 'package:hr_wazen/shared/widgets/app_textfield.dart';

part 'security_screen_content.dart';

@RoutePage()
class SecurityScreen extends StatelessWidget {
  const SecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SecurityCubit>(),
      child: SecurityScreenContent(),
    );
  }
}
