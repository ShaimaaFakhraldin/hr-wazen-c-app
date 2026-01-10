import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:hr_wazen/shared/owner_chart/switch_button_widget.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:skeletonizer/skeletonizer.dart';

class OwnerTimelineMainView extends StatelessWidget {
  const OwnerTimelineMainView({
    super.key,
    this.isLoading = false,
  });

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final selectedIndex = context.select(
      (OwnerTimelineCubit cubit) => cubit.state.selectedIndex,
    );
    return Skeletonizer(
      ignoreContainers: true,
      enabled: isLoading,
      containersColor: context.shimmerColor,
      child: SingleChildScrollView(
        padding: const EdgeInsetsGeometry.symmetric(
          horizontal: AppDimens.x3s,
          vertical: AppDimens.x3s,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitleContainerHeader(
              title: context.l10n.latestUpdates,
              subtitle: context.l10n.followKeyEvents,
              widget: Container(
                height: 48,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: context.primary,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SwitchButton(
                      title: context.l10n.projects,
                      index: 0,
                      context: context,
                      selectedIndex: selectedIndex,
                      onTap: () {
                        context.read<OwnerTimelineCubit>().changeTab(0);
                      },
                    ),
                    const SizedBox(width: 8),
                    SwitchButton(
                      title: context.l10n.finance,
                      index: 1,
                      context: context,
                      selectedIndex: selectedIndex,
                      onTap: () {
                        context.read<OwnerTimelineCubit>()
                          ..changeTab(1)
                          ..getOwnerFinancialSummary();
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppDimens.f5XL),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: selectedIndex == 0
                  ? ProjectsContent()
                  : FinanceHomeWidget(),
            ),
          ],
        ),
      ),
    );
  }
}
