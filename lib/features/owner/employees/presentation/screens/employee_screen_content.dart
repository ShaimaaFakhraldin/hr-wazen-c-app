part of 'employee_screen.dart';

class _EmployeeScrennContent extends StatefulWidget {
  const _EmployeeScrennContent({super.key});

  @override
  State<_EmployeeScrennContent> createState() => _EmployeeScrennContentState();
}

class _EmployeeScrennContentState extends State<_EmployeeScrennContent> {
  final TextEditingController controller = TextEditingController();
// 1. Keep these keys static and English
  final List<String> options = [
    'daily',
    'monthly',
    'quarterly',
    'half_yearly',
    'yearly',
  ];

// 2. Initialize with the static key
  String selectedValue = 'daily';

// 3. This maps the static key to the specific word the API wants
  String _mapFilter(String key) {
    switch (key) {
      case 'daily': return 'day';
      case 'monthly': return 'month';
      case 'quarterly': return 'quarter_year';
      case 'half_yearly': return 'half_year';
      case 'yearly': return 'year';
      default: return 'day';
    }
  }

// 4. This maps the static key to the translation for the UI
  String _getLabel(BuildContext context, String key) {
    switch (key) {
      case 'daily': return context.l10n.daily;
      case 'monthly': return context.l10n.monthly;
      case 'quarterly': return context.l10n.quarterly;
      case 'half_yearly': return context.l10n.halfYearly;
      case 'yearly': return context.l10n.yearly;
      default: return key;
    }
  }

  @override
  void initState() {
    super.initState();

      final cubit = context.read<EmployeeCubit>();
      cubit.getEmployeeAttendenceRate(
        _mapFilter(selectedValue),
        showLoader: true,
      );
      cubit.getEmployees(showLoader: true);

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
              'unit': context.l10n.employee,
              'label': context.l10n.totalEmployees,
            },
            {
              'number': '${cubit?.activeEmployeesCount ?? 0}',
              'unit': context.l10n.employee,
              'label': context.l10n.activeToday,
            },
            {
              'number': '${cubit?.attendancePercentage ?? 0}',
              'unit': '',
              'label':context.l10n.attendanceRate,
            },
            {'number': '8.6', 'unit': '\\10', 'label': context.l10n.averagePerformance},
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
                          title:context.l10n.attendanceTitle,
                          subtitle:context.l10n.attendanceSubtitle,
                          widget: SizedBox(
                            width: 120,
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
                              itemBuilder: (key) => Text(_getLabel(context, key)),
                              selectedItemBuilder: (key) => Text(_getLabel(context, key)),
                              label: '',
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        chartWidget(isRateLoading, reportDetails),
                        const SizedBox(height: 20),
                        ChartDetailsWidget(reportDetails,context),
                        const SizedBox(height: 25),

                        SectionTitleContainerHeader(
                          title: context.l10n.employeesListTitle,
                          subtitle:context.l10n.employeesListSubtitle,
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
