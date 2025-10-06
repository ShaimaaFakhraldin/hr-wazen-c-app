part of 'financial_details_screen.dart';

class _FinancialDetailsScreenContent extends StatelessWidget {
  const _FinancialDetailsScreenContent({super.key});
  static const List<String> months = [
    'يناير', 'فبراير', 'مارس', 'إبريل', 'مايو', 'يونيو',
    'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
  ];

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FinancialReportDetailsCubit>();
    final state = context.watch<FinancialReportDetailsCubit>().state;
    var selectedDate = context
        .watch<FinancialReportDetailsCubit>()
        .selectedDate;
    final  reportDetails = state.whenOrNull(
      loadReportDetailsList: (details, _) => details,
    );


    return Scaffold(
      backgroundColor: context.surface,
     appBar: AppBar(
    title: const Text('المالية'),
    centerTitle: true,
    backgroundColor: context.primary,
    ),
      body: MainBody(
        header:  Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 25),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 8,
              crossAxisSpacing: 4,
              childAspectRatio: 1,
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
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.teal : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                      )
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    months[index],
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.teal[800],
                      fontWeight: FontWeight.bold,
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
