part of 'employee_screen.dart';

class _EmployeeScrennContent extends StatefulWidget {
  const _EmployeeScrennContent({super.key});

  @override
  State<_EmployeeScrennContent> createState() => _EmployeeScrennContentState();
}

int selectedYear = DateTime.now().year;

class _EmployeeScrennContentState extends State<_EmployeeScrennContent> {
  final years = List<int>.generate(10, (index) => 2020 + index);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: MainScrollBody(
        onRefresh: () async {},
        header: CustomActionAppBarWidget(
          statistics: const [
            {
              'number': '250',
              'unit': 'موظف',
              'label': 'إجمالي الموظفين',
            },
            {
              'number': '250',
              'unit':'موظف',
              'label': 'النشطين اليوم',
            },
            {
              'number': '92%',
              'unit': '',
              'label': 'نسبة الحضور',
            },
            {
              'number': '8.6',
              'unit': '\\10',
              'label': 'متوسط الأداء',
            },
          ],
          onDateSelected:
              (DateTime selectedDay, DateTime focusedDay) {
            context.read<AttendanceCubit>().getAttendSummary(
              false,
              datetime: selectedDay,
            );
          }, showCalendarByDefault: false,
        ),
        mainView: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 23, horizontal: 20),
          child: Column(
            children: [
              FinancialContainerHeader(
                title: 'معدل الحضور',
                subtitle: 'الحضور ممتاز والالتزام واضح',
                widget: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: context.primary, width: 1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButton<int>(
                    value: selectedYear,
                    icon: Icon(
                      Icons.keyboard_arrow_down,
                      color: context.primary,
                    ),
                    underline: const SizedBox(), // removes default underline
                    isDense: true,
                    items: years.map((year) {
                      return DropdownMenuItem<int>(
                        value: year,
                        child: Text(
                          '$year',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          selectedYear = value;
                        });
                      }
                    },
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              SizedBox(
                height: 250,
                width: 250,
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
              SizedBox(
                height: 20,
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IndicatorChart(
                    color: Color(0xFF3CBAB3),
                    title: 'حضور',
                    value: '156',
                  ),
                  IndicatorChart(
                    color: Color(0xFFFFA726),
                    title: 'إجازات',
                    value: '2',
                  ),
                  IndicatorChart(
                    color: Color(0xFFE57373),
                    title: 'غياب',
                    value: '50',
                  ),
                ],
              ),
              SizedBox(
                height: 23,
              ),
              FinancialContainerHeader(
                title: 'قائمة الموظفين',
                subtitle: 'استمر بتقدير المتميزين, الأثر دايمًا كبير ',
                widget: Container(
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
              ),
              SizedBox(
                height: 18,
              ),
              ListView.separated(
                shrinkWrap: true,
                physics: ClampingScrollPhysics(),
                itemCount: employees.length,
                itemBuilder: (context, index) {
                  final emp = employees[index];
                  return Container(
                    // margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Color(0xffCBCBDC).withValues(alpha: 0.2),
                      ),
                    ),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          width: 50,
                            height: 50,
                            color: Color(0xff9B9B9B).withValues(alpha: 0.15),
                            child: Image.asset(emp.imageUrl)
                        ),
                      ),
                      title: Text(
                        emp.name,
                        style: TextStyle(fontWeight: FontWeight.w600,fontSize: 16),
                      ),
                      subtitle: Text(emp.position,style: TextStyle(
                        fontSize: 12
                      ),),
                      trailing: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Color(0xffCBCBDC)),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            Assets.svg.icMore.path,
                          ),
                        ),
                      ),
                      onTap: () {
                        // You can navigate to employee details page here
                      },
                    ),
                  );
                },
                separatorBuilder: (BuildContext context, int index) => SizedBox(
                  height: 6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
