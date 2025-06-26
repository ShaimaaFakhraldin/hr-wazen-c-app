import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:hr_wazen/shared/shared.dart';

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
      body: PageContainer(
        child: BlocProvider<ActionsCubit>(
          create: (BuildContext context) =>
              getIt<ActionsCubit>()..getSavedAction(),
          child: const SingleChildScrollView(
            child: Column(children: [SizedBox(height: AppDimens.x4s)]),
          ),
        ),
      ),
    );
  }
}
