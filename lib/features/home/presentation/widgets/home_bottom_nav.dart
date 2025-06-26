import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/home.dart';

class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomNavCubit = context.read<BottomNavCubit>();

    return SafeArea(
      child: Container(
        height: 65,
        width: context.screenWidth,
        decoration: BoxDecoration(
          color: context.onPrimary,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.05),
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
                  iconData: FontAwesomeIcons.house,
                  label: context.l10n.english,
                  isSelected: selectedIndex == 0,
                  onTap: () => bottomNavCubit.changePage(page: 0),
                ),
                _buildNavItem(
                  context: context,
                  iconData: FontAwesomeIcons.tableCellsLarge,
                  label: context.l10n.english,
                  isSelected: selectedIndex == 1,
                  onTap: () => bottomNavCubit.changePage(page: 1),
                ),
                _buildNavItem(
                  context: context,
                  iconData: FontAwesomeIcons.doorOpen,
                  label: context.l10n.english,
                  isSelected: selectedIndex == 2,
                  onTap: () => bottomNavCubit.changePage(page: 2),
                ),
                _buildNavItem(
                  context: context,
                  iconData: FontAwesomeIcons.peopleGroup,
                  label: context.l10n.english,
                  isSelected: selectedIndex == 3,
                  onTap: () => bottomNavCubit.changePage(page: 3),
                ),
                _buildNavItem(
                  context: context,
                  iconData: FontAwesomeIcons.gear,
                  label: context.l10n.english,
                  isSelected: selectedIndex == 4,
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
    required IconData iconData,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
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
          Container(
            height: 3,
            width: 50,
            margin: const EdgeInsets.only(bottom: AppDimens.x5s),
            decoration: BoxDecoration(
              color: isSelected ? context.secondary : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          FaIcon(
            iconData,
            size: isSelected ? 22 : 20,
            color: isSelected ? selectedColor : unselectedColor,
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
        ],
      ),
    );
  }
}
