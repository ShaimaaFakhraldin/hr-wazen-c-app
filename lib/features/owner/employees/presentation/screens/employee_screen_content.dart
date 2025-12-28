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
          listener: (context, state) {
          },
          builder: (context, state) {
            final bool isRateLoading = state.isLoadingRate;
            final bool isEmpLoading = state.isLoadingEmployees;

            final AttendenceRateModelData? reportDetails = state.rateData;
            final List<OwnerEmployeesEntityDataEmployees> ownerEmployees =
                state.employees;
            final List<OwnerEmployeesEntityDataEmployees> searchOwnerEmployees =
                state.searchEmployees;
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

                        SizedBox(
                          height: 250,
                          width: 250,
                          child: Builder(
                            builder: (context) {
                              if (isRateLoading) {
                                return circularChartPlaceholder(
                                  context,
                                );
                              }

                              final attendance =
                                  (reportDetails?.attendancePercentage ?? 0)
                                      .toDouble();
                              final vacation =
                                  (reportDetails?.vacationPercentage ?? 0)
                                      .toDouble();
                              final absent =
                                  (reportDetails?.absentPercentage ?? 0)
                                      .toDouble();

                              final hasData =
                                  attendance > 0 || vacation > 0 || absent > 0;

                              if (!hasData) {
                                return const Center(
                                  child: Text(
                                    "لا توجد بيانات حتى الآن",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                );
                              }

                              final maxValue = [
                                attendance,
                                vacation,
                                absent,
                              ].reduce((a, b) => a > b ? a : b);

                              return CircularChart(
                                data: [
                                  ChartData(
                                    'حضور',
                                    fixSmall(attendance),
                                    const Color(0xFF3CBAB3),
                                  ),
                                  ChartData(
                                    'إجازات',
                                    fixSmall(vacation),
                                    const Color(0xFFFFA726),
                                  ),
                                  ChartData(
                                    'غياب',
                                    fixSmall(absent),
                                    const Color(0xFFE57373),
                                  ),
                                ],
                                centerText: "${maxValue.toStringAsFixed(0)}%",
                                innerRadius: '65%',
                                textStyle: context.labelSmall!.copyWith(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                ),
                                cornerStyle: CornerStyle.bothFlat,
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 20),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            IndicatorChart(
                              color: const Color(0xFF3CBAB3),
                              title: 'حضور',
                              value:
                                  "${reportDetails?.activeEmployeesCount ?? 0}",
                            ),
                            IndicatorChart(
                              color: const Color(0xFFFFA726),
                              title: 'إجازات',
                              value: "${reportDetails?.vacationCount ?? 0}",
                            ),
                            IndicatorChart(
                              color: const Color(0xFFE57373),
                              title: 'غياب',
                              value: "${reportDetails?.absentCount ?? 0}",
                            ),
                          ],
                        ),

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
                                          return Padding(
                                            padding: const EdgeInsets.only(
                                              top: 20,
                                              left: 20,
                                              right: 20,
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Center(
                                                  child: Text(
                                                    context.l10n.search,
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 10,
                                                ),
                                                InputField(
                                                  hint: 'اكتب رقم او حرف',
                                                  onChanged: (value) {
                                                    context
                                                        .read<EmployeeCubit>()
                                                        .searchEmployees(value);
                                                  },
                                                  suffixIconConstraints:
                                                      const BoxConstraints(
                                                        minWidth: 40,
                                                        minHeight: 40,
                                                      ),
                                                  suffix: InkWell(
                                                    onTap: () {
                                                      print('Search');
                                                      print(
                                                        state.searchEmployees,
                                                      );
                                                      if (controller.text
                                                          .trim()
                                                          .isEmpty)
                                                        return;
                                                      context
                                                          .read<EmployeeCubit>()
                                                          .searchEmployees(
                                                            controller.text,
                                                          );
                                                    },
                                                    child: Container(
                                                      margin: EdgeInsets.only(
                                                        left: 5,
                                                      ),
                                                      width: 40,
                                                      height: 40,
                                                      decoration: BoxDecoration(
                                                        color: context
                                                            .adaptiveContainerIconColor,
                                                        //border: Border.all(color: context.shimmerBase),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ),
                                                      ),
                                                      child: Center(
                                                        child: SvgPicture.asset(
                                                          Assets
                                                              .svg
                                                              .icSearch
                                                              .path,
                                                          width: 24,
                                                          height: 24,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  floatingLabelBehavior:
                                                      FloatingLabelBehavior
                                                          .always,
                                                  controller: controller,
                                                ),
                                                SizedBox(
                                                  height: 10,
                                                ),
                                                const Divider(
                                                  color: ThemeColors
                                                      .multiDropDownColor,
                                                ),
                                                Expanded(
                                                  child: ListView.separated(
                                                    itemCount: state
                                                        .searchEmployees
                                                        .length,
                                                    separatorBuilder: (_, __) =>
                                                        const SizedBox(
                                                          height: 8,
                                                        ),
                                                    itemBuilder: (context, index) {
                                                      final emp = state
                                                          .searchEmployees[index];

                                                      return Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                          border: Border.all(
                                                            color: const Color(
                                                              0xffCBCBDC,
                                                            ).withAlpha(50),
                                                          ),
                                                        ),
                                                        child: ListTile(
                                                          leading: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  10,
                                                                ),
                                                            child: Assets
                                                                .images
                                                                .avatar
                                                                .image(
                                                                  width: 50,
                                                                  height: 50,
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                          ),
                                                          title: Text(
                                                            emp.employeeName ??
                                                                '',
                                                            style:
                                                                const TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 16,
                                                                ),
                                                          ),
                                                          subtitle: Text(
                                                            emp.job?.nameEn ??
                                                                '',
                                                            style:
                                                                const TextStyle(
                                                                  fontSize: 12,
                                                                ),
                                                          ),
                                                          trailing: FaIcon(
                                                            FontAwesomeIcons
                                                                .eye,
                                                            size: AppDimens.x3s,
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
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
                      ? ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: 5,
                          itemBuilder: (_, __) => Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xffCBCBDC).withAlpha(50),
                              ),
                            ),
                            child: ListTile(
                              leading: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: context.shimmerColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              title: Container(
                                height: 14,
                                width: 120,
                                decoration: BoxDecoration(
                                  color: context.shimmerColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                margin: EdgeInsets.symmetric(vertical: 5),
                              ),
                              subtitle: Container(
                                height: 12,
                                width: 80,
                                decoration: BoxDecoration(
                                  color: context.shimmerColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                          separatorBuilder: (_, __) => SizedBox(height: 8),
                        )
                      : ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: ownerEmployees.length,
                          itemBuilder: (context, index) {
                            final emp = ownerEmployees[index];
                            return Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: const Color(0xffCBCBDC).withAlpha(50),
                                ),
                              ),
                              child: ListTile(
                                leading: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Assets.images.avatar.image(
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                title: Text(
                                  emp.employeeName ?? '',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                subtitle: Text(
                                  emp.job?.nameEn ?? '',
                                  style: const TextStyle(fontSize: 12),
                                ),
                                trailing: SvgPicture.asset(
                                  Assets.svg.icMore.path,
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (_, __) => SizedBox(height: 8),
                        ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

