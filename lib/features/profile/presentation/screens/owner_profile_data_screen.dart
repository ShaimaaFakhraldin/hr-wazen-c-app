import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/profile/presentation/cubit/profile_data_cubit.dart';
import 'package:hr_wazen/features/profile/presentation/cubit/profile_data_state.dart';
import 'package:hr_wazen/features/profile/presentation/widget/custom_text_input_widget.dart';
import 'package:hr_wazen/features/profile/presentation/widget/profile_avatar_widget.dart';
import 'package:hr_wazen/shared/input_fields/empty_value.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/shared/widgets/page_container.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'dart:convert';

part 'owner_profile_data_screen_content.dart';

@RoutePage()
class OwnerProfileDataScreen extends StatelessWidget {
  const OwnerProfileDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProfileDataCubit>(
      create: (context) => getIt<ProfileDataCubit>()..getOwnerProfileData(true),
      child: const _OwnerProfileDataContent(),
    );
  }
}
