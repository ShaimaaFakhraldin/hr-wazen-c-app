import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/dashboard/presentation/cubits/bottom_nav_cubit.dart';
import 'package:hr_wazen/features/dashboard/presentation/cubits/bottom_nav_state.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({super.key, this.withIndicator = false});
  final bool withIndicator;

  @override
  Widget build(BuildContext context) {
    final bottomNavCubit = context.read<BottomNavCubit>();

    return SafeArea(
      child: Container(
        height: 70,
        width: context.screenWidth,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          color: context.onPrimary,

          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: .19),
              spreadRadius: 0.5,
              blurRadius: 1,
              offset: const Offset(0, -1),
            ),
          ],
        ),
        child: BlocBuilder<BottomNavCubit, BottomNavState>(
          builder: (context, state) {
            final selectedIndex = bottomNavCubit.currentPage;
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  context: context,
                  assetPathInActive: Assets.svg.icHomeInactive.path,
                  assetPathActive: Assets.svg.icHomeActive.path,
                  label: context.l10n.main,
                  isSelected: selectedIndex == 0,
                  withIndicator: withIndicator,
                  onTap: () => bottomNavCubit.changePage(page: 0),
                ),
                _buildNavItem(
                  context: context,
                  assetPathInActive: Assets.svg.icTasksInactive.path,
                  assetPathActive: Assets.svg.icTasksActive.path,
                  label:context.l10n.tasks,
                  isSelected: selectedIndex == 1,
                  withIndicator: withIndicator,
                  onTap: () => bottomNavCubit.changePage(page: 1),
                ),
                _buildNavItem(
                  context: context,
                  assetPathInActive: Assets.svg.icReportsInactive.path,
                  assetPathActive: Assets.svg.icReportsActive.path,
                  label: context.l10n.reports,
                  isSelected: selectedIndex == 2,
                  withIndicator: withIndicator,
                  onTap: () => bottomNavCubit.changePage(page: 2),
                ),
                _buildNavItem(
                  context: context,
                  assetPathInActive: Assets.svg.icRequestsInactive.path,
                  assetPathActive: Assets.svg.icRequestsActive.path,
                  label:context.l10n.request,
                  isSelected: selectedIndex == 3,
                  withIndicator: withIndicator,
                  onTap: () => bottomNavCubit.changePage(page: 3),
                ),
                _buildNavItem(
                  context: context,
                  assetPathInActive: Assets.svg.icMoreInactive.path,
                  assetPathActive: Assets.svg.icMoreActive.path,
                  label: context.l10n.more,
                  isSelected: selectedIndex == 4,
                  withIndicator: withIndicator,
                  onTap: () => bottomNavCubit.changePage(page: 4),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required String label,
    required String assetPathActive,
    required String assetPathInActive,
    required bool isSelected,
    required VoidCallback onTap,
    bool withIndicator = false,
    bool indicatorTop = false,
  }) {
    final selectedColor = context.primary;
    const unselectedColor = Colors.grey;

    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Visibility(
            visible: withIndicator && indicatorTop,
            child: Container(
              height: 3,
              width: 50,
              margin: const EdgeInsets.only(bottom: AppDimens.x5s),
              decoration: BoxDecoration(
                color: isSelected ? context.secondary : Colors.transparent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          SizedBox(
            height: isSelected ? 32 : 28,
            width: isSelected ? 32 : 28,
            child: SvgPicture.asset(
              isSelected ? assetPathActive : assetPathInActive,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: AppDimens.x6s),
          Text(
            label,
            style: context.labelMedium?.copyWith(
              color: isSelected ? selectedColor : unselectedColor,
              fontSize: 11,
            ),
            maxLines: 1,
            overflow: TextOverflow.fade,
            textAlign: TextAlign.center,
          ),
          Visibility(
            visible: withIndicator && !indicatorTop,
            child: Container(
              height: 3,
              width: 50,
              margin: const EdgeInsets.only(bottom: AppDimens.x5s),
              decoration: BoxDecoration(
                color: isSelected ? context.secondary : Colors.transparent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
