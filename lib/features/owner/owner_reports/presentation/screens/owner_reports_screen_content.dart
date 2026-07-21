part of 'owner_report_screen.dart';

class _OwnreReportScreenContent extends StatelessWidget {
  const _OwnreReportScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedIndex = context.select(
            (OwnerReportsCubit cubit) => cubit.selectedIndex);
    return Scaffold(
      body: MainScrollBody(
        header: Column(
          children: [
            const CustomAppBar(),
          BlocConsumer<OwnerCreditCubit, OwnerCreditState>(
              builder: (context, state) {
                final model = state.financialData;
                return
            CustomActionAppBarWidget(
              statistics: [
                {
                  'number': '${model?.data?.sales?.currentMonth ??''}',
                  'unit': context.l10n.sr,
                  'label': context.l10n.totalRevenue,
                },
                {
                  'number': '${model?.data?.purchases?.currentMonth ??''}',
                  'unit': context.l10n.sr,
                  'label': context.l10n.totalExpense,
                },
                {
                  'number': '${model?.data?.profit?.currentMonth ??''}',
                  'unit': context.l10n.sr,
                  'label': context.l10n.netProfit,
                },
              ],
              onDateSelected: (DateTime selectedDay, DateTime focusedDay) {
                context.read<OwnerCreditCubit>().getFinancialTable(
                  false,
                  datetime: selectedDay,
                );
              },
            );},
            listener: (BuildContext context, OwnerCreditState state) {  },),
            StartWorkWidget(
              width: context.screenWidth * AppDimens.a9,
              title: context.l10n.createReport,
              image: Assets.svg.icAdd.path,
              onTap: () {
                context.openBottomSheet(
                  isScrollControlled: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: ReportFilterWidget(
                    onCreate: (type, fromDate, toDate) async {
                      await context.read<OwnerReportsCubit>().saveReportFilters(
                        reportTypes: [type],
                        fromDate: fromDate,
                        toDate: toDate,
                      );
                      context.router.push(
                        AnotherReportsRoute(
                          title: type.title(context),
                          subTitle: context.l10n.reportsSubtitle,
                          enumReportsScreens: type,
                          initialFromDate: fromDate,
                          initialToDate: toDate,
                        ),
                      );
                    },
                  ),
                );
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
                title: context.l10n.latestUpdates,
                subtitle: context.l10n.followKeyEvents,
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
                      SwitchButton(title: context.l10n.credits,index:0,
                        context: context,
                        selectedIndex: selectedIndex,
                        onTap: () { context.read<OwnerReportsCubit>()
                            .changeTab(0) ;},),
                      const SizedBox(width: 8),
                      SwitchButton(title:context.l10n.reports,index:1,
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
