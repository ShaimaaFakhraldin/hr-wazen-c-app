import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_borders.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/core/ext/media_query_ext.dart';
import 'package:hr_wazen/features/requests/presentation/cubits/requests_cubit.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/accepted_declined_requests_widget.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/accepted_requests_widget.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/all_requests_widget.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/approval_requests_widget.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/approval_widget.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/declined_requests_widget.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/pending_requests_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/custom_action_app_bar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';

part 'requests_screen_content.dart';

@RoutePage()
class RequestsScreen extends StatelessWidget {
  const RequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<RequestsCubit>(),
      child: const _RequestsScreenContent(),
    );
  }
}
