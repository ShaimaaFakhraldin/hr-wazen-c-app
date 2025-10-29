part of 'owner_report_screen.dart';

class _OwnreReportScreenContent extends StatelessWidget {
  const _OwnreReportScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MainScrollBody(
        header: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Column(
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
              const SizedBox(
                height: 10,
              ),
              StartWorkWidget(
                width: context.screenWidth * AppDimens.a9,
                title: 'إنشاء تقرير',
                image: Assets.svg.icAdd.path,
                onTap: () {},
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
        mainView: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          child: Column(
            children: [
              //TODO SWITCH CASE
              FinancialContainerHeader(
                title: 'آخر التحديثات',
                subtitle: 'تابع اهم النقاط و الاحداث',
              ),

              SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IndicatorChart(
                        color: Color(0xFF3CBAB3), // Teal for مبيعات
                        title: 'مستندات مقبولة',
                        value: '156',
                        img: '',
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      IndicatorChart(
                        color: Color(0xFFFFA726), // Orange for استثمار
                        title: 'مستندات معلقة',
                        value: '15,190',
                        img: '',
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      IndicatorChart(
                        color: Color(0xFFE57373), // Red for أخرى
                        title: 'مستندات مرفوضة',
                        value: '15,190',
                        img: '',
                      ),
                    ],
                  ),
                  //  SizedBox(width: 10,),
                  SizedBox(
                    height: 175,
                    width: 175,
                    child: CircularChart(
                      data: [
                        ChartData('مبيعات', 15190, Color(0xFF3CBAB3)),
                        ChartData('استثمار', 13020, Color(0xFFFFA726)),
                        ChartData('أخرى', 2590, Color(0xFFE57373)),
                      ],
                      centerText: '65%',
                      innerRadius: '65%',
                      cornerStyle: CornerStyle.bothFlat,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              FinancialContainerHeader(
                title: 'آخر المستندات',
                subtitle: 'تعرّف على آخر المراجعات ',
                widget: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Color(0xffCBCBDC)),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          Assets.svg.icSearch.path,
                          width: 24,
                          height: 24,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: const Color(0xffCBCBDC)),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          Assets.svg.icSort.path,
                          width: 24,
                          height: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return DocumentCard(
                    documentNumber: '8583920#',
                    documentType: ' مشتريات',
                    createdBy: ' أحمد حسام',
                    status: 'قيد المراجعة',
                    statusColor: Color(0xffFFBF1A),
                    onMorePressed: () {},
                  );
                },
                separatorBuilder: (BuildContext context, int index) => SizedBox(
                  height: 6,
                ),
              ),
            ],
          ),
        ),
        onRefresh: () async {},
      ),
    );
  }
}
