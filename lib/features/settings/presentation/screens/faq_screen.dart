import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/permissions/empty_permission_report_view.dart';
import 'package:hr_wazen/features/settings/data/models/faq_model.dart';
import 'package:hr_wazen/features/settings/presentation/cubits/faq_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/features/settings/presentation/cubits/faq_state.dart';
import 'package:hr_wazen/features/settings/presentation/widgets/empty_faq.dart';
import 'package:hr_wazen/features/settings/presentation/widgets/faq_card.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:skeletonizer/skeletonizer.dart';
part'faq_screen_content.dart';

@RoutePage()
class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<FaqCubit>(
      create: (context) => getIt<FaqCubit>()
        ..getFaqData('mywazen',true
        ),
      child: const Scaffold(body: _FaqDataScreenContent()),
    );
  }
}
