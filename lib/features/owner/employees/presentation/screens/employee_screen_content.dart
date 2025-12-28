part of 'employee_screen.dart';

class _EmployeeScrennContent extends StatefulWidget {
  const _EmployeeScrennContent({super.key});

  @override
  State<_EmployeeScrennContent> createState() => _EmployeeScrennContentState();
}

class _EmployeeScrennContentState extends State<_EmployeeScrennContent> {
  String selectedValue = 'يومي';
  final TextEditingController controller = TextEditingController();
  final List<String> options = [
    'يومي',
    'شهري',
    'ربع سنوي',
    'نصف سنوي',
    'سنوي',
  ];

  String _mapFilter(String value) {
    switch (value) {
      case 'يومي':
        return 'day';
      case 'شهري':
        return 'month';
      case 'ربع سنوي':
        return 'quarter_year';
      case 'نصف سنوي':
        return 'half_year';
      case 'سنوي':
        return 'year';
      default:
        return 'year';
    }
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = context.read<EmployeeCubit>();
      cubit.getEmployeeAttendenceRate(
        _mapFilter(selectedValue),
        showLoader: true,
      );
      cubit.getEmployees(showLoader: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EmployeeCubit>().ownerEmployeesEntityData;

    return Scaffold(
      appBar: const CustomAppBar(),
      body: MainScrollBody(
        onRefresh: () async {
          await context.read<EmployeeCubit>().getEmployeeAttendenceRate(
            _mapFilter(selectedValue),
          );
          // await context.read<EmployeeCubit>().getEmployees();
        },

        header: CustomActionAppBarWidget(
          statistics: [
            {
              'number': '${cubit?.employeesCount ?? 0}',
              'unitgmycv': 'موظف',
              'label': 'إجمالي الموظفين',
            },
            {
              'number': '${cubit?.activeEmployeesCount ?? 0}',
              'unit': 'موظف',
              'label': 'النشطين اليوم',
            },
            {
              'number': '${cubit?.attendancePercentage ?? 0}',
              'unit': '',
              'label': 'نسبة الحضور',
            },
            {'number': '8.6', 'unit': '\\10', 'label': 'متوسط الأداء'},
          ],
          showCalendarByDefault: false,
          onDateSelected: (_, __) {},
        ),

        mainView: BlocConsumer<EmployeeCubit, EmployeeState>(
          listener: (context, state) {},
          builder: (context, state) {
            final bool isRateLoading = state.isLoadingRate;
            final bool isEmpLoading = state.isLoadingEmployees;

            final AttendenceRateModelData? reportDetails = state.rateData;
            final List<OwnerEmployeesEntityDataEmployees> ownerEmployees =
                state.employees;
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                vertical: AppDimens.xs,
                horizontal: AppDimens.x2s,
              ),
              child: Column(
                children: [
                  ///  Skeleton only for rate section
                  Skeletonizer(
                    enabled: isRateLoading,
                    child: Column(
                      children: [
                        SectionTitleContainerHeader(
                          title: 'معدل الحضور',
                          subtitle: 'الحضور ممتاز والالتزام واضح',
                          widget: Expanded(
                            flex: 3,
                            child: GenericDropdownWidget<String>(
                              showLabel: false,
                              currentValue: selectedValue,
                              textColorOnBackground: ThemeColors.primary,
                              items: options,
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() => selectedValue = value);

                                  context
                                      .read<EmployeeCubit>()
                                      .getEmployeeAttendenceRate(
                                        _mapFilter(value),
                                      );

                                  // context.read<EmployeeCubit>().getEmployees();
                                }
                              },
                              itemBuilder: (value) => Text(value),
                              selectedItemBuilder: (value) => Text(value),
                              label: '',
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        chartWidget(isRateLoading, reportDetails),
                        const SizedBox(height: 20),
                        ChartDetailsWidget(reportDetails),
                        const SizedBox(height: 25),

                        SectionTitleContainerHeader(
                          title: 'قائمة الموظفين',
                          subtitle:
                              'استمر بتقدير المتميزين, الأثر دايمًا كبير ',
                          widget: InkWell(
                            onTap: () {
                              showModalBottomSheet<void>(
                                context: context,
                                isScrollControlled: true,
                                builder: (context) {
                                  return FractionallySizedBox(
                                    heightFactor: 0.83, // 80% of screen height
                                    child: BlocProvider.value(
                                      value: context.read<EmployeeCubit>(),

                                      child: BlocBuilder<EmployeeCubit, EmployeeState>(
                                        builder: (context, state) {
                                          return bottomSheetContentWidget(context,state,controller);
                                        },
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            child: Container(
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
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                      ],
                    ),
                  ),

                  ///  Employees list with placeholder
                  isEmpLoading
                      ? employeeLoadingList( context)
                      : employeeListWidget(  ownerEmployees ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
