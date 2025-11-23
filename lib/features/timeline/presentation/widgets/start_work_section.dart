import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/attendance/presentation/screens/attendance_screen.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/biometric/biometric_cubit.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/timeline_cubit.dart';
import 'package:hr_wazen/features/timeline/timeline.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/sheets/modal_sheet_wrapper.dart';

class StartWorkSection extends StatelessWidget {
  const StartWorkSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TimelineCubit, TimeLineState>(
      listener: (BuildContext context, TimeLineState state) {},
      builder: (context, state) {
        final timeLineModel = context.read<TimelineCubit>().timeLineModel;
        return Container(
          padding: const EdgeInsetsGeometry.symmetric(
            horizontal: 10,
            vertical: 5,
          ),
          width: context.screenWidth,
          decoration: BoxDecoration(color: context.primary),
          child: Row(
            children: [
              Expanded(
                child: StartWorkWidget(
                  needToTransform: true,
                  title:
                      timeLineModel.attendance?.currentTimeName ??
                      context.l10n.startWork,
                  image: Assets.images.signInCircle.path,
                  onTap: () {
                    showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: context.surface,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                      builder: (context) {
                        return FractionallySizedBox(
                          heightFactor: 0.75, // 80% of screen height
                          child: BlocProvider.value(
                            value: context.read<AttendanceCubit>(),

                            child: const AttendanceScreen(),
                          ),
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
                    context.router.pushPath(RoutePaths.permission);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
