import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/dashboard/presentation/widgets/start_work_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/cubits/owner_timeline_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class AddProjectSection extends StatefulWidget {
  const AddProjectSection({super.key});

  @override
  State<AddProjectSection> createState() => _AddProjectSectionState();
}

class _AddProjectSectionState extends State<AddProjectSection> {
  @override
  void initState() {
  //  context.read<OwnerTimelineCubit>().getGeneralAlertData();
    super.initState();
  }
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

              title: context.l10n.addProject,
              image: Assets.svg.addCircle.path,
              onTap: () {
                context.router.pushPath(RoutePaths.addProjectScreen);

              },
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: StartWorkWidget(
              title: context.l10n.generalAlert,
              image: Assets.images.notification1.path,
              onTap: () {
                //context.read<OwnerTimelineCubit>().getGeneralAlertData();
                context.router.pushPath(RoutePaths.generalAlertScreen);
              },
            ),
          ),
        ],
      ),
    );
  }
}
