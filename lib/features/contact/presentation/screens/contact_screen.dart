import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/services/email_service.dart';
import 'package:hr_wazen/features/contact/presentation/cubits/contact_us_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';

part 'contact_screen_content.dart';

@RoutePage()
class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ContactUsCubit>(),
      child: _ContactScreenContent(),
    );
  }
}
