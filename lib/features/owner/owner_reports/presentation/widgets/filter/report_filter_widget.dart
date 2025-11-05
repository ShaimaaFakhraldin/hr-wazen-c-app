import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/multi_select_filter.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/tasfya_tab_bar_widget.dart';

class ReportFilterWidget extends StatelessWidget {
  const ReportFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.screenHeight*AppDimens.a9,
      width: context.screenWidth,
      decoration: BoxDecoration(
        color: context.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(AppDimens.sm),
          topRight: Radius.circular(AppDimens.sm),
        ),
      ),
      child: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            Container(
              //height: context.screenHeight*0.085,
              padding: const EdgeInsets.symmetric(horizontal: AppDimens.eXL,),
            //  margin: const EdgeInsets.symmetric(horizontal: AppDimens.iM,
                 // vertical: AppDimens.x5_5s),
              decoration: BoxDecoration(
                  color: AppColors.tabBarBackground,
                  borderRadius: BorderRadius.circular(AppDimens.f3XL)
              ),
              child: TabBar(
                labelPadding: const EdgeInsets.symmetric(
                  horizontal: AppDimens.f4XL,
                ),
                tabAlignment: TabAlignment.start,
                labelStyle: context.labelLarge?.copyWith(
                  color: AppColors.white,
                  fontSize: AppDimens.iDefault,
                  fontWeight: FontWeight.bold,
                ),
                indicator: BoxDecoration(
                  color: context.primary,
                  borderRadius: BorderRadius.circular(AppDimens.f3XL),
                ),
                padding: const EdgeInsets.symmetric(vertical: AppDimens.x5s),
                isScrollable: true,
                labelColor: AppColors.white,
                unselectedLabelColor: context.primary,
                unselectedLabelStyle: const TextStyle(
                  fontSize: AppDimens.fL,
                  fontWeight: FontWeight.bold,
                ),
                tabs: const [
                  Tab(text: 'التصفية',),
                  Tab(text: 'الخيارات'),
                  Tab(text: 'الفئات'),
                ],
              ),
            ),
            const Expanded(
              child: TabBarView(
                physics: NeverScrollableScrollPhysics(),
                children: [
                  TasfyaTabBarWidget(),
                  CustomMultiSelectDropdown(),
                  CustomMultiSelectDropdown(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
