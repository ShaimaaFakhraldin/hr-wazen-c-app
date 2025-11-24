
part of 'projects_screen.dart';

class ProjectScreenContent extends StatelessWidget {
  const ProjectScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedIndex = context.select(
            (ProjectsCubit cubit) => cubit.state.selectedIndex);
    return BlocProvider<TimelineCubit>(
      create: (_) => getIt<TimelineCubit>(),
      child: SingleChildScrollView(
          padding: const EdgeInsetsGeometry.symmetric(
            horizontal: AppDimens.x3s,
            vertical: AppDimens.x3s,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionTitleContainerHeader(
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
                      SwitchButton(title: 'المهام',index:0,
                          context: context,
                          selectedIndex: selectedIndex,
                        onTap: () { context.read<ProjectsCubit>()
                            .changeTab(0); },
                        ),
                      const SizedBox(width: 8),
                      SwitchButton(title:'المشاريع',index:1,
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
      ),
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