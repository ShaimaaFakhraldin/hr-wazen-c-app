part of 'owner_report_screen.dart';

class _OwnreReportScreenContent extends StatelessWidget {
  const _OwnreReportScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedIndex = context.select(
            (OwnerReportsCubit cubit) => cubit.state.selectedIndex);
    return Scaffold(
      body: MainScrollBody(
        header: Column(
          children: [
            const CustomAppBar(),
            CustomActionAppBarWidget(
              statistics: [
                {
                  'number': '10',
                  'unit': context.l10n.sr,
                  'label': 'إجمالي الإيرادات',
                },
                {
                  'number': '2',
                  'unit': context.l10n.sr,
                  'label': 'إجمالي المصروفات',
                },
                {
                  'number': '6',
                  'unit': context.l10n.sr,
                  'label': 'صافي الأرباح',
                },
              ],
              onDateSelected: (DateTime selectedDay, DateTime focusedDay) {
                // context.read<AttendanceCubit>().getAttendSummary(
                //   false,
                //   datetime: selectedDay,
                // );
              },
            ),
            StartWorkWidget(
              width: context.screenWidth * AppDimens.a9,
              title: 'إنشاء تقرير',
              image: Assets.svg.icAdd.path,
              onTap: () {
                // context.openBottomSheet(
                //   isScrollControlled: true,
                //   shape: const RoundedRectangleBorder(
                //     borderRadius: BorderRadius.only(
                //       topLeft: Radius.circular(20),
                //       topRight: Radius.circular(20),
                //     ),
                //   ),
                //   clipBehavior: Clip.antiAlias,
                //   child: const ReportFilterWidget(),
                // );
              },
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
        mainView: SingleChildScrollView(
          padding: const EdgeInsetsGeometry.symmetric(
            horizontal: AppDimens.x3s,
            vertical: AppDimens.x3s,
          ),
          child: Column(
            children: [
              SectionTitleContainerHeader(
                title: 'آخر التحديثات',
                subtitle: 'تابع اهم النقاط و الاحداث',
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
                      SwitchButton(title: 'الأعتمادات',index:0,
                        context: context,
                        selectedIndex: selectedIndex,
                        onTap: () { context.read<OwnerReportsCubit>()
                            .changeTab(0) ;},),
                      const SizedBox(width: 8),
                      SwitchButton(title:'التقارير',index:1,
                        context: context,
                        selectedIndex: selectedIndex,
                        onTap: () { context.read<OwnerReportsCubit>()
                            .changeTab(1) ; },),
                    ],
                  ),
                ),
              ),

              const SizedBox(
                height: 30,
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: selectedIndex == 0
                    ? const CreditsWidget()
                    : const ReportsContentScreen(),
              ),

            ],
          ),
        ),
        onRefresh: () async {},
      ),
    );
  }
}
