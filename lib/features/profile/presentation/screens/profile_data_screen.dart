import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/profile/data/dummy/profile_data.dart';
import 'package:hr_wazen/features/profile/data/model/profile_model.dart'
    show ProfileModel;
import 'package:hr_wazen/features/profile/presentation/cubit/profile_data_cubit.dart';
import 'package:hr_wazen/features/profile/presentation/cubit/profile_data_state.dart';
import 'package:hr_wazen/features/profile/presentation/widget/profile_avatar_widget.dart';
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
      create: (context) => getIt<ProfileDataCubit>()..getProfileData(),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<ProfileDataCubit>();

    return BlocConsumer<ProfileDataCubit, ProfileDataState>(
      listener: (context, state) {},
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );

        final profileData = state.maybeWhen(
          loadProfileData: (data) => data,
          orElse: () => ProfileData.getProfileData(),
        );

        return Skeletonizer(
          enabled: isLoading,
          effect: ShimmerEffect(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
          ),
          child: _ProfileDataScreenContent(profileData: profileData),
        );
      },
    );
  }
}
