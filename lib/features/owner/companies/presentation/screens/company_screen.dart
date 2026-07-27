
import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/owner/companies/data/models/owner_company_model.dart';
import 'package:hr_wazen/features/owner/companies/presentation/cubit/owner_company_cubit.dart';
import 'package:hr_wazen/features/owner/companies/presentation/cubit/owner_company_state.dart';
import 'package:hr_wazen/features/owner/companies/presentation/widget/company_item_widget.dart';
import 'package:hr_wazen/features/owner/owner_dashboard/presentation/cubits/owner_bottom_nav_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:hr_wazen/shared/shared.dart';
import 'package:skeletonizer/skeletonizer.dart';

part 'company_screen_content.dart';
@RoutePage()
class OwnerCompanyScreen extends StatelessWidget {
  const OwnerCompanyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OwnerCompanyCubit>(
        create: (context) => getIt<OwnerCompanyCubit>()..getOwnerCompaniesData(true),
    child: const _OwnnerCompanyScreenContent());
  }
}
