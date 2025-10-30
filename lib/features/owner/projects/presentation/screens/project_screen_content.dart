
part of 'projects_screen.dart';

class ProjectScreenContent extends StatelessWidget {
  const ProjectScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedIndex = context.select(
            (ProjectsCubit cubit) => cubit.state.selectedIndex);
    return SingleChildScrollView(
        padding: const EdgeInsetsGeometry.symmetric(
          horizontal: AppDimens.x2s,
          vertical: AppDimens.x3s,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: [
            //          const Text(
            //           'آخر التحديثات',
            //           textAlign: TextAlign.right,
            //           style: TextStyle(
            //             color: Color(0xFF15131F),
            //             fontSize: 18,
            //             fontFamily: 'Rubik',
            //             fontWeight: FontWeight.w700,
            //           ),
            //         ),
            //         Text(
            //           'تابع أهم النقاط و الأحداث',
            //           style: TextStyle(
            //             color: Colors.black.withOpacity(0.5),
            //             fontSize: 13,
            //             fontFamily: 'Rubik',
            //             fontWeight: FontWeight.w500,
            //           ),
            //         ),
            //       ],
            //     ),
            //     // taps
            //     Container(
            //       height: 48,
            //       padding: const EdgeInsets.all(4),
            //       decoration: BoxDecoration(
            //         color: const Color(0xFF2DD4BF),
            //         borderRadius: BorderRadius.circular(40),
            //       ),
            //       child: Row(
            //         mainAxisSize: MainAxisSize.min,
            //         children: [
            //           TabButton(title: 'المشاريع',index:0,
            //             context: context,
            //             selectedIndex: selectedIndex),
            //           const SizedBox(width: 8),
            //           TabButton(title:'المالية',index:1,
            //                  context: context,
            //                  selectedIndex: selectedIndex),
            //         ],
            //       ),
            //     ),
            //   ],
            // ),
            FinancialContainerHeader(
              title: 'آخر التحديثات',
              subtitle: 'تابع أهم النقاط و الأحداث',
              widget: Container(
                height: 48,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFF2DD4BF),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TapButton(title: 'المهام',index:0,
                        context: context,
                        selectedIndex: selectedIndex,
                      onTap: () { context.read<ProjectsCubit>()
                          .changeTab(0); },
                      ),
                    const SizedBox(width: 8),
                    TapButton(title:'المشاريع',index:1,
                        context: context,
                        selectedIndex: selectedIndex,
                      onTap: () {
                        context.read<ProjectsCubit>()
                            .changeTab(1);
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
                  ? const TasksWidget()
                  : const ProjectsWidget(),
            ),
          ],
        )
    );
  }
}
// class TabButton extends StatelessWidget {
//   const TabButton({required this.context,
//     required this.title,
//     required this.index,
//     required this.selectedIndex,
//
//     super.key});
//   final String title;
//   final int index;
//   final BuildContext context;
//   final int selectedIndex;
//   @override
//   Widget build(BuildContext context) {
//     final bool isSelected = selectedIndex == index;
//     return GestureDetector(
//       onTap: () => context.read<ProjectsCubit>()
//           .changeTab(index)
//       ,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         alignment: Alignment.center,
//         padding: const EdgeInsets.symmetric(horizontal: 18,vertical: 10),
//         decoration: BoxDecoration(
//           color: isSelected ? Colors.white : Colors.transparent,
//           borderRadius: BorderRadius.circular(40),
//           //border: Border.all(color: Colors.white, width: 2),
//         ),
//         child: Text(
//           title,
//           style: TextStyle(
//             color: isSelected ? Colors.black : Colors.white,
//             fontSize: AppDimens.fL,
//             fontFamily: 'Rubik',
//             fontWeight: FontWeight.w700,
//           ),
//         ),
//       ),
//     );
//   }
// }