import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/requests/presentation/cubits/requests_cubit.dart';
import 'package:hr_wazen/features/vacation_loan_request/vacation_loan_request.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/shared/shared.dart';
import 'package:hr_wazen/shared/widgets/GenericDropdownWidget.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

part 'vacation_loan_screen_content.dart';

@RoutePage()
class VacationLoanScreen extends StatelessWidget {
  const VacationLoanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<VacationLoanCubit>(),
      child: const _VacationLoanScreenContent(),
    );
  }
}
