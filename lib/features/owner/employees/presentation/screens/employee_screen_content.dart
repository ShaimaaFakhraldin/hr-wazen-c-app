part of 'employee_screen.dart';

class _EmployeeScrennContent extends StatefulWidget {
  const _EmployeeScrennContent({super.key});

  @override
  State<_EmployeeScrennContent> createState() => _EmployeeScrennContentState();
}


class _EmployeeScrennContentState extends State<_EmployeeScrennContent> {
  int selectedYear = DateTime.now().year;
  String selectedValue = 'شهري';

  final List<String> options = [
    'شهري',
    'ربع سنوي',
    'نصف سنوي',
    'سنوي',
  ];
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
          padding: EdgeInsets.symmetric(vertical: AppDimens.xs, horizontal: AppDimens.x2s),
          child: Column(
            children: [
              SectionTitleContainerHeader(
                title: 'معدل الحضور',
                subtitle: 'الحضور ممتاز والالتزام واضح',
                widget:  Expanded(
                  flex: 3,
                  child: GenericDropdownWidget<String>(
                    label: '',
                    showLabel: false,
                    currentValue: selectedValue,
                    borderColor:ThemeColors.primary,
                    textColorOnBackground: ThemeColors.primary,
                    items: options,
                    itemBuilder: ( String value) {
                      return Text(
                        value,
                        style: context.labelSmall?.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          height: 1.60,
                        ),
                      );
                    },
                    selectedItemBuilder: (String value) {
                      return Text(
                        value,
                        style: context.labelSmall?.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          height: 1.60,
                        ),
                      );
                    },
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          selectedValue = value;
                        });
                      }
                    },
                  ),
                ),
                // widget: Container(
                //   height: context.screenHeight*0.06,
                //    width:  context.screenHeight*0.14,
                //   //padding: const EdgeInsets.symmetric(horizontal: 20),
                //   decoration: BoxDecoration(
                //     color: Colors.white,
                //     borderRadius: BorderRadius.circular(12),
                //     border: Border.all(color: context.primary.withValues(alpha: 0.3), width: 1.5),
                //   ),
                //   child: DropdownButtonHideUnderline(
                //     child: DropdownButton<String>(
                //       isExpanded: true,
                //       value: selectedValue,
                //       icon: Icon(
                //         Icons.keyboard_arrow_down_rounded,
                //         color: context.primary,
                //         size: 24,
                //       ),
                //       style:  TextStyle(
                //         fontSize: AppDimens.fS,
                //         fontWeight: FontWeight.w600,
                //         color: Colors.black,
                //       ),
                //       items: options.map((value) {
                //         return DropdownMenuItem<String>(
                //           value: value,
                //           child: Center(
                //             child: Text(
                //               value,
                //               style: const TextStyle(fontSize: 14),
                //             ),
                //           ),
                //         );
                //       }).toList(),
                //       onChanged: (value) {
                //         if (value != null) {
                //           setState(() {
                //             selectedValue = value;
                //           });
                //         }
                //       },
                //     ),
                //   ),
                // ),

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
                  textStyle:  context.labelSmall!.copyWith(
                    color: context.adaptiveText,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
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
              SectionTitleContainerHeader(
                title: 'قائمة الموظفين',
                subtitle: 'استمر بتقدير المتميزين, الأثر دايمًا كبير ',
                widget: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: context.adaptiveBackground,
                    border: Border.all(color: context.shimmerBase),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      Assets.svg.icSearch.path,
                      width: 24,
                      height: 24,
                      colorFilter: ColorFilter.mode(
                        context.onSurface,
                        BlendMode.srcIn,
                      ),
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
                            color: context.adaptiveBackground,
                            border: Border.all(color: context.shimmerBase),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            Assets.svg.icMore.path,
                            colorFilter: ColorFilter.mode(
                              context.onSurface,
                              BlendMode.srcIn,
                            ),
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
