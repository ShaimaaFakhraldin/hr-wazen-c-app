import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:skeletonizer/skeletonizer.dart';

class OwnerTimelineMainView extends StatelessWidget {
  const OwnerTimelineMainView({super.key,
    this.isLoading = false,
  });

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final selectedIndex = context.select(
          (OwnerTimelineCubit cubit) => cubit.state.selectedIndex);
    return Skeletonizer(
      ignoreContainers: true,
      enabled: isLoading,
      containersColor: context.shimmerColor,
      child:  SingleChildScrollView(
        padding: const EdgeInsetsGeometry.symmetric(
          horizontal: AppDimens.x3s,
          vertical: AppDimens.x3s,
        ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     const Text(
                      'آخر التحديثات',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Color(0xFF15131F),
                        fontSize: 18,
                        fontFamily: 'Rubik',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'تابع أهم النقاط و الأحداث',
                      style: TextStyle(
                        color: Colors.black.withOpacity(0.5),
                        fontSize: 13,
                        fontFamily: 'Rubik',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                // taps
                Container(
                  height: 48,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2DD4BF),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TabButton(title: 'المشاريع',index:0,
                        context: context,
                        selectedIndex: selectedIndex),
                      const SizedBox(width: 8),
                      TabButton(title:'المالية',index:1,
                             context: context,
                             selectedIndex: selectedIndex),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimens.f5XL),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: selectedIndex == 0
                  ? ProjectsContent()
                  : FinanceContent(),
            ),
          ],
        )
      ),
    );
  }
}



class TabButton extends StatelessWidget {
  const TabButton({required this.context,
    required this.title,
    required this.index,
    required this.selectedIndex,
    super.key});
  final String title;
  final int index;
  final BuildContext context;
  final int selectedIndex;
  @override
  Widget build(BuildContext context) {
    final bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () => context.read<OwnerTimelineCubit>().changeTab(index)
      ,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 18,vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(40),
          //border: Border.all(color: Colors.white, width: 2),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.white,
            fontSize: AppDimens.fL,
            fontFamily: 'Rubik',
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}




class FinanceContent extends StatelessWidget {
  const FinanceContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      //key: const ValueKey('finance'),
      padding: const EdgeInsets.all(16),
      child: const Text(
        '💰 محتوى قسم المالية هنا',
        style: TextStyle(fontSize: 16),
      ),
    );
  }
}





