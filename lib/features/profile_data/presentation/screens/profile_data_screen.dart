import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/profile_data/data/dummy/profile_data.dart';
import 'package:hr_wazen/features/profile_data/data/model/employee_data_entity.dart';
import 'package:hr_wazen/features/profile_data/data/model/profile_model.dart';
import 'package:hr_wazen/features/profile_data/presentation/cubit/profile_data_cubit.dart';
import 'package:hr_wazen/features/profile_data/presentation/cubit/profile_data_state.dart';
import 'package:hr_wazen/features/profile_data/presentation/widget/custom_text_input_widget.dart';
import 'package:hr_wazen/features/profile_data/presentation/widget/profile_avatar_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secandery_appBar.dart';
import 'package:hr_wazen/shared/shared.dart';
import 'package:skeletonizer/skeletonizer.dart';

part 'profile_data_screen_content.dart';

@RoutePage()
class ProfileDataScreen extends StatelessWidget {
  const ProfileDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProfileDataCubit>(
      create: (context) => getIt<ProfileDataCubit>()..getProfileData(true),
      child: const _ProfileDataScreenContent(),
    );
  }
}



