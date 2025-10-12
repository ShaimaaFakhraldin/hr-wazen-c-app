import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';

class TabSectionWidget extends StatelessWidget {
  const TabSectionWidget({
    required this.tabController,
    required this.tabsNames,
    required this.borderRadius,
    required this.firstTabSection,
    required this.secondTabSection,
    required this.thirdTabSection,
    required this.onTabbedChanged,
    super.key,
  });

  final TabController tabController;
  final double borderRadius;
  final Widget firstTabSection;
  final Widget secondTabSection;
  final Widget thirdTabSection;
  final List<String> tabsNames;
  final void Function(int index) onTabbedChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.screenHeight * 2,
      child: Column(
        children: [
          Container(
            height: 55,
            decoration: BoxDecoration(
              color: context.surface,
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            child: TabBar(
              controller: tabController,
              indicator: UnderlineTabIndicator(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
                borderSide: BorderSide(width: 4, color: context.primary),
                insets: const EdgeInsets.symmetric(
                  horizontal: -20,
                ),
              ),
              labelColor: context.primary,
              unselectedLabelColor: AppColors.secondaryText,
              labelStyle: const TextStyle(
                color: Color(0xFF2DD4BF),
                fontSize: 16,
                fontFamily: 'Bahij TheSansArabic',
                fontWeight: FontWeight.w500,
              ),
              unselectedLabelStyle: const TextStyle(
                color: Color(0xFF929292),
                fontSize: 16,
                fontFamily: 'Bahij TheSansArabic',
                fontWeight: FontWeight.w500,
              ),
              labelPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              indicatorPadding: const EdgeInsets.symmetric(horizontal: 16),
              dividerColor: Colors.transparent,
              overlayColor: WidgetStateProperty.all(Colors.transparent),
              splashFactory: NoSplash.splashFactory,
              onTap: onTabbedChanged,
              tabs: tabsNames.map((e) => Tab(text: e)).toList(),
            ),
          ),
          SizedBox(
            height: 1,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: tabController.index == 0 ? 0 : 1,
                    color: tabController.index == 0
                        ? AppColors.grayTextTitle
                        : AppColors.dividerColor,
                  ),
                ),
                Expanded(
                  child: Container(
                    height: tabController.index == 1 ? 0 : 1,
                    color: tabController.index == 1
                        ? context.primary
                        : AppColors.dividerColor,
                  ),
                ),
                Expanded(
                  child: Container(
                    height: tabController.index == 2 ? 0 : 1,
                    color: tabController.index == 2
                        ? context.primary
                        : AppColors.dividerColor,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [
                firstTabSection,
                secondTabSection,
                thirdTabSection,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
