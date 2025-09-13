import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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

// class _ProfileView extends StatelessWidget {
//   const _ProfileView();
//
//   @override
//   Widget build(BuildContext context) {
//
//     return BlocConsumer<ProfileDataCubit, ProfileDataState>(
//       listener: (context, state) {
//         state.maybeWhen(
//           error: (message) {
//             // Show SnackBar when error happens
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text(message),
//                 backgroundColor: Colors.red,
//                 behavior: SnackBarBehavior.fixed,
//                 shape: const RoundedRectangleBorder(
//                   borderRadius: BorderRadius.only(
//                     topRight: Radius.circular(10),
//                     topLeft: Radius.circular(10),
//                   ),
//                 ),
//
//
//               ),
//             );
//           },
//           orElse: () {},
//         );
//       },
//       builder: (context, state) {
//         final isLoading = state.maybeWhen(
//           loading: () => true,
//           orElse: () => false,
//         );
//
//         final profileData = state.maybeWhen<EmployeeDataEntity?>(
//           loadProfileData: (data) => data,
//           orElse: () => null,
//         );
//
//         return Skeletonizer(
//           enabled: isLoading,
//           effect: ShimmerEffect(
//             baseColor: Colors.grey.shade300,
//             highlightColor: Colors.grey.shade100,
//           ),
//           child: _ProfileDataScreenContent(profileData: profileData),
//         );
//       },
//     );
//   }
//   }

