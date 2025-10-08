import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:hr_wazen/features/home/presentation/cubits/set_attendence_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class StartWorkSection extends StatelessWidget {
  const StartWorkSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsGeometry.symmetric(horizontal: 10, vertical: 5),
      width: context.screenWidth,
      decoration: BoxDecoration(color: context.primary),
      child: Row(
        children: [
          Expanded(
            child: StartWorkWidget(
              needToTransform: true,

              title: context.l10n.startWork,
              image: Assets.images.signInCircle.path,
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) {
                    return BlocProvider(
                      create: (_) => getIt<SetAttendenceCubit>()
                        ..getCurrentLocation()
                        ,
                      child: const BottomSheetWithMapScreen(),
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: StartWorkWidget(
              title: context.l10n.permission,
              image: Assets.images.flagAlt.path,
              onTap: () {
                context.router.pushNamed(RoutePaths.permission);
              },
            ),
          ),
        ],
      ),
    );
  }
}
