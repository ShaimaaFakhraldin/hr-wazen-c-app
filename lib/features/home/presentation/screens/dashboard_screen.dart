import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:hr_wazen/shared/widgets/custom_action_app_bar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with AutomaticKeepAliveClientMixin {

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        name: 'Elasaby',
        job: 'Senior flutter developer ',
        image: '',
      ),
      body: BlocProvider<ActionsCubit>(
        create: (BuildContext context) =>
            getIt<ActionsCubit>()..getSavedAction(),
        child: BlocConsumer<ActionsCubit, ActionsState>(
          listener: (context, state) {
            state.whenOrNull(
              openTask: () {
                context.router.pushNamed(RoutePaths.requestDetails);
              },
            );
          },
          builder: (context, state) {
            return const SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //CustomActionApp
                  CustomActionAppBarWidget(
                    statistics: [
                      {'number': '400', 'unit': 'Days', 'label': 'Late'},
                      {'number': '12', 'unit': 'Hrs', 'label': 'Early'},
                      {'number': '3', 'unit': 'Days', 'label': 'Absent'},
                    ],
                  ),
                  //start Work Section
                  StartWorkSection(),
                  // Main view
                  HomeMainView()
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
