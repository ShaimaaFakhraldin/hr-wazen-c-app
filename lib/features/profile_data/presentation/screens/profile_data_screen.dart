import 'dart:io';

import 'package:auto_route/annotations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/profile_data/presentation/cubit/profile_data_cubit.dart';
import 'package:hr_wazen/features/profile_data/presentation/cubit/profile_data_state.dart';
import 'package:hr_wazen/features/profile_data/presentation/widget/custom_text_input_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/app_textfield.dart';
import 'package:image_picker/image_picker.dart';

part 'profile_data_screen_content.dart';

@RoutePage()
class ProfileDataScreen extends StatelessWidget {
  const ProfileDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProfileDataCubit>(
      create: (context) => getIt<ProfileDataCubit>()..getProfileData() ,
      child: const _ProfileDataScreenContent(),
    );
  }
}
