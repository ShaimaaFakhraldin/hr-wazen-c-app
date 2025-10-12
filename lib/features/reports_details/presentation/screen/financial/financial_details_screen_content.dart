part of 'financial_details_screen.dart';

class _FinancialDetailsScreenContent extends StatelessWidget {
  const _FinancialDetailsScreenContent({super.key});


  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FinancialReportDetailsCubit>();
    final state = context.watch<FinancialReportDetailsCubit>().state;
    final  reportDetails = state.whenOrNull(
      loadReportDetailsList: (details, _) => details,
    );

    final months = [
      context.l10n.monthJanuary,
      context.l10n.monthFebruary,
      context.l10n.monthMarch,
      context.l10n.monthApril,
      context.l10n.monthMay,
      context.l10n.monthJune,
      context.l10n.monthJuly,
      context.l10n.monthAugust,
      context.l10n.monthSeptember,
      context.l10n.monthOctober,
      context.l10n.monthNovember,
      context.l10n.monthDecember,
    ];

    return Scaffold(
      backgroundColor: context.surface,
     appBar: AppBar(
        title: Text(context.l10n.finance,style: const TextStyle(
          color: Colors.white
        ),),
        centerTitle: true,
        backgroundColor: context.primary,
       iconTheme: const IconThemeData(
         color: Colors.white,
       ),
        ),
      body: MainScrollBody(
        onRefresh: () async {},
        header:  Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 8,
              crossAxisSpacing: 4,
              childAspectRatio: .9,
            ),
            itemCount: months.length,
            itemBuilder: (context, index) {
              final isSelected = cubit.selectedDate.month == index + 1;

              return GestureDetector(
                onTap: () {
                  final newDate = DateTime(
                    cubit.selectedDate.year,
                    index + 1,
                  );
                  cubit.onDateSelected(newDate, withLoading: true);
                },
                child: Container(
                 // duration: const Duration(milliseconds: 300),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomCenter,
                      colors: isSelected
                          ? [
                        const Color(0xFF00B5A6).withValues(alpha: 0),
                        const Color(0xFF00B5A6),
                      ]
                          : [
                        AppColors.lightPrimary,
                        AppColors.lightPrimary.withValues(alpha: 0.9),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(AppDimens.fM),
                    border: Border.all(color: AppColors.white.withAlpha(35)),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    months[index],
                    style: const TextStyle(
                      color:  Colors.white ,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        mainView: FinanceCard(data: reportDetails,),
      ),
    );
  }
}
