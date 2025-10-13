part of 'vacation_loan_screen.dart';

class _VacationLoanScreenContent extends StatefulWidget {
  const _VacationLoanScreenContent();

  @override
  State<_VacationLoanScreenContent> createState() =>
      _VacationLoanScreenContentState();
}

class _VacationLoanScreenContentState
    extends State<_VacationLoanScreenContent> {
  DateTime _focusedDayFrom = DateTime.now();
  DateTime _focusedDayTo = DateTime.now();
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime? _selectedDayFrom;
  DateTime? _selectedDayTo;
  TimeOfDay? formattedTimerOne;
  TimeOfDay? formattedTimerTwo;
  bool _showCalendarFrom = false;
  bool _showCalendarTo = false;
  final TextEditingController _textController = TextEditingController();
  final TextEditingController _loanController = TextEditingController();
  int? permissionVal;
  int? vacationVal;
  String? attendanceVal;


  @override
  void initState() {
    context.read<VacationLoanCubit>().getAttendancevacationData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Map<String, int> permissionMap = {
      context.l10n.vacation: 6,
      context.l10n.custody: 7,
      context.l10n.advance: 8,
      context.l10n.fingerprint: 9,
    };
    List<String> permission = [context.l10n.vacation, context.l10n.custody, context.l10n.advance, context.l10n.fingerprint];
    Map<String, int> vacationMap = {
      context.l10n.annual:1,
      context.l10n.emergency:2,
      context.l10n.sick:3,
      context.l10n.exceptional:4,
      context.l10n.withoutSalary:5,
      context.l10n.maternityLeave:6,
      context.l10n.paternityLeave:7,
      context.l10n.bereavementLeave:8
    };
    List<String> vacationList = [
     context.l10n.annual,
      context.l10n.emergency,
      context.l10n.sick,
      context.l10n.exceptional,
      context.l10n.withoutSalary,
     context.l10n.maternityLeave,
      context.l10n.paternityLeave,
      context.l10n.bereavementLeave,
    ];

    Map<String, String> attendanceMap = {
      context.l10n.firstShiftAttendance:'A',
      context.l10n.firstShiftDeparture:'B',
      context.l10n.secondShiftAttendance:'C',
      context.l10n.secondShiftDeparture:'D',
    };
    List<String> attendanceList = [
      context.l10n.firstShiftAttendance,
     context.l10n.firstShiftDeparture,
      context.l10n.secondShiftAttendance,
      context.l10n.secondShiftDeparture,
    ];
    return BlocConsumer<VacationLoanCubit, VacationLoanState>(
      listener: (context, state) {
        state.maybeWhen(
          setPostRequest: (requestResponse) {
            context.successToast(message: '${requestResponse.message}');
            context.router.pop(true);
          },
          errorResponse: (message) {
            context.errorToast(message: message);
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );
        return Scaffold(
          backgroundColor: AppColors.lightPrimary,
          body:Column(
            children: [
              SecondaryAppbar(title: context.l10n.createRequest),
              Expanded(child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppDimens.r3XL),
                    topRight: Radius.circular(AppDimens.r3XL),
                  ),
                child: Container(
                    decoration: BoxDecoration(
                      color: context.surface,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(AppDimens.sm),
                        topRight: Radius.circular(AppDimens.sm),
                      ),
                    ),child: SingleChildScrollView(
                     physics: ClampingScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DropdownWidget(
                            label: '${context.l10n.requestType} ⓘ',
                            items: permission,
                            itemToString: (String x) {
                              return x;
                            },
                            selectedItem: permissionVal != null
                                ? permissionMap.keys.firstWhere(
                                    (k) => permissionMap[k] == permissionVal,
                                  )
                                : null,
                            onChanged: (val) {
                              vacationVal = null;
                              attendanceVal = null;
                              print(attendanceVal);
                              print(vacationVal);
                              debugPrint(val);
                              debugPrint(permissionMap[val].toString());
                              permissionVal = permissionMap[val];
                              setState(() {});
                            },
                            hint: context.l10n.chooseRequestType,
                          ),
                          const SizedBox(height: AppDimens.x2s),
                          if (permissionVal == 6)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                state.maybeWhen(
                                  attendanceVacationLoading: () => const Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.lightPrimary,
                                    ),
                                  ),
                                  getAttendanceVacationData: (attendanceVacationModel) {
                                    return DropdownWidget(
                                      label: '${context.l10n.vacationType} ⓘ',
                                      items:
                                          attendanceVacationModel.data!.vacationsTypes!,
                                      itemToString:
                                          (
                                            VacationAndAttendanceModelDataVacationsTypes?
                                            x,
                                          ) {
                                            return x!.name.toString();
                                          },
                                      selectedItem: attendanceVacationModel.data!.vacationsTypes!
                                          .firstWhere(
                                            (item) => item?.id == vacationVal,
                                        orElse: () => null,
                                      ),
                                      onChanged: (val) {
                                        debugPrint(val?.id.toString());
                                        // debugPrint(vacationMap[val].toString());
                                        vacationVal = val?.id;
                                        debugPrint(vacationVal.toString());
                                        setState(() {});
                                      },

                                      hint: context.l10n.chooseVacationType,
                                    );
                                  },
                                  orElse: () {
                                    return DropdownWidget(
                                      label: context.l10n.vacationType,
                                      items: vacationList,
                                      itemToString: (String x) {
                                        return x;
                                      },
                                      selectedItem: vacationVal != null
                                          ? vacationMap.keys.firstWhere(
                                              (k) => vacationMap[k] == vacationVal,
                                            )
                                          : null,
                                      onChanged: (val) {
                                        // debugPrint(val);
                                        // debugPrint(vacationMap[val].toString());
                                        vacationVal = vacationMap[val];
                                        setState(() {});
                                      },
                                      hint: context.l10n.chooseVacationType,
                                    );
                                  },
                                ),

                                const SizedBox(
                                  height: AppDimens.x2s,
                                ),
                                Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(context.l10n.fromDate),
                                        const SizedBox(height: AppDimens.x5_5s),
                                        InkWell(
                                          onTap: () {
                                            setState(() {
                                              _showCalendarFrom = !_showCalendarFrom;
                                            });
                                            if (kDebugMode) {
                                              print(_showCalendarFrom);
                                            }
                                          },
                                          child: _buildCalendarFrom(),
                                        ),
                                        const SizedBox(height: AppDimens.x2s),
                                      ],
                                    ),
                                    const Spacer(),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(context.l10n.toDate),
                                        const SizedBox(height: AppDimens.x5_5s),
                                        InkWell(
                                          onTap: () {
                                            setState(() {
                                              _showCalendarTo = !_showCalendarTo;
                                            });
                                            if (kDebugMode) {
                                              print(_showCalendarTo);
                                            }
                                          },
                                          child: _buildCalendarTo(),
                                        ),
                                        const SizedBox(height: AppDimens.x2s),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),

                          if (permissionVal == 7 || permissionVal == 8)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${context.l10n.amount} ⓘ'),
                                const SizedBox(height: AppDimens.x5_5s),
                                InputField(
                                  keyboardType: TextInputType.number,
                                  controller: _loanController,
                                    hint:context.l10n.enterAmount,
                                   // filled: true,
                                    fillColor: AppColors.white.withValues(
                                      alpha: AppDimens.a2,
                                    ),
                                  ),

                                const SizedBox(height: AppDimens.x2s),
                              ],
                            ),
                          if (permissionVal == 9)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                state.maybeWhen(
                                  attendanceVacationLoading: () => const Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.lightPrimary,
                                    ),
                                  ),
                                  getAttendanceVacationData: (attendanceVacationModel) {
                                    return AttendanceDropdownWidget(
                                      label: context.l10n.attendanceType,
                                      items:
                                          attendanceVacationModel.data!.attendanceType!,
                                      itemToString:
                                          (
                                            VacationAndAttendanceModelDataAttendanceType?
                                            x,
                                          ) {
                                            return x!.name.toString();
                                          },
                                      selectedItem: attendanceVacationModel.data!.attendanceType!
                                          .firstWhere(
                                            (item) => item?.id == attendanceVal,
                                        orElse: () => null,
                                      ),
                                      onChanged: (val) {
                                        debugPrint(val?.id.toString());
                                        // debugPrint(vacationMap[val].toString());
                                        attendanceVal = val?.id;
                                        debugPrint(attendanceVal.toString());
                                        setState(() {});
                                      },
                                      hint: context.l10n.chooseAttendanceType,
                                    );
                                  },
                                  orElse: () {
                                    return AttendanceDropdownWidget(
                                      label: '${context.l10n.attendanceType} ⓘ',
                                      items: attendanceList,
                                      itemToString: (String x) {
                                        return x;
                                      },
                                      selectedItem: attendanceVal != null
                                          ? attendanceMap.keys.firstWhere(
                                              (k) => attendanceMap[k] == attendanceVal,
                                            )
                                          : null,
                                      onChanged: (val) {
                                        debugPrint(val);
                                        debugPrint(attendanceMap[val].toString());
                                        attendanceVal = attendanceMap[val];
                                        setState(() {});
                                      },
                                      hint: context.l10n.chooseAttendanceType,
                                    );
                                  },
                                ),
                              ],
                            ),

                          if (_showCalendarFrom) _buildFullWidthCalendarFrom(),
                          if (_showCalendarTo) _buildFullWidthCalendarTo(),
                          const SizedBox(height: AppDimens.p4XL),
                          Text('${context.l10n.desc} ⓘ'),
                          const SizedBox(height: AppDimens.x5_5s),
                          InputField(
                            maxLines: 6,
                            controller: _textController,
                              hint:
                                context.l10n.descHint,
                              fillColor: AppColors.lightPrimary.withValues(
                                alpha: AppDimens.a1,
                              ),
                            ),

                        ],
                      ),
                    ),
                ),
              ))
            ],
          ),
          //body : MainScrollBody(
          //   header: SecondaryAppbar(title: context.l10n.createRequest),
          //   mainView: SingleChildScrollView(
          //     keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual,
          //     padding: EdgeInsets.symmetric(horizontal: 28, vertical: 20),
          //     child: Column(
          //       crossAxisAlignment: CrossAxisAlignment.start,
          //       children: [
          //         DropdownWidget(
          //           label: '${context.l10n.requestType} ⓘ',
          //           items: permission,
          //           itemToString: (String x) {
          //             return x;
          //           },
          //           selectedItem: permissionVal != null
          //               ? permissionMap.keys.firstWhere(
          //                   (k) => permissionMap[k] == permissionVal,
          //                 )
          //               : null,
          //           onChanged: (val) {
          //             vacationVal = null;
          //             attendanceVal = null;
          //             print(attendanceVal);
          //             print(vacationVal);
          //             debugPrint(val);
          //             debugPrint(permissionMap[val].toString());
          //             permissionVal = permissionMap[val];
          //             setState(() {});
          //           },
          //           hint: context.l10n.chooseRequestType,
          //         ),
          //         const SizedBox(height: AppDimens.x2s),
          //         if (permissionVal == 6)
          //           Column(
          //             crossAxisAlignment: CrossAxisAlignment.start,
          //             children: [
          //               state.maybeWhen(
          //                 attendanceVacationLoading: () => const Center(
          //                   child: CircularProgressIndicator(
          //                     color: AppColors.lightPrimary,
          //                   ),
          //                 ),
          //                 getAttendanceVacationData: (attendanceVacationModel) {
          //                   return DropdownWidget(
          //                     label: '${context.l10n.vacationType} ⓘ',
          //                     items:
          //                         attendanceVacationModel.data!.vacationsTypes!,
          //                     itemToString:
          //                         (
          //                           VacationAndAttendanceModelDataVacationsTypes?
          //                           x,
          //                         ) {
          //                           return x!.name.toString();
          //                         },
          //                     selectedItem: attendanceVacationModel.data!.vacationsTypes!
          //                         .firstWhere(
          //                           (item) => item?.id == vacationVal,
          //                       orElse: () => null,
          //                     ),
          //                     onChanged: (val) {
          //                       debugPrint(val?.id.toString());
          //                       // debugPrint(vacationMap[val].toString());
          //                       vacationVal = val?.id;
          //                       debugPrint(vacationVal.toString());
          //                       setState(() {});
          //                     },
          //
          //                     hint: context.l10n.chooseVacationType,
          //                   );
          //                 },
          //                 orElse: () {
          //                   return DropdownWidget(
          //                     label: context.l10n.vacationType,
          //                     items: vacationList,
          //                     itemToString: (String x) {
          //                       return x;
          //                     },
          //                     selectedItem: vacationVal != null
          //                         ? vacationMap.keys.firstWhere(
          //                             (k) => vacationMap[k] == vacationVal,
          //                           )
          //                         : null,
          //                     onChanged: (val) {
          //                       // debugPrint(val);
          //                       // debugPrint(vacationMap[val].toString());
          //                       vacationVal = vacationMap[val];
          //                       setState(() {});
          //                     },
          //                     hint: context.l10n.chooseVacationType,
          //                   );
          //                 },
          //               ),
          //
          //               const SizedBox(
          //                 height: AppDimens.x2s,
          //               ),
          //               Row(
          //                 children: [
          //                   Column(
          //                     crossAxisAlignment: CrossAxisAlignment.start,
          //                     children: [
          //                       Text(context.l10n.fromDate),
          //                       const SizedBox(height: AppDimens.x5_5s),
          //                       InkWell(
          //                         onTap: () {
          //                           setState(() {
          //                             _showCalendarFrom = !_showCalendarFrom;
          //                           });
          //                           if (kDebugMode) {
          //                             print(_showCalendarFrom);
          //                           }
          //                         },
          //                         child: _buildCalendarFrom(),
          //                       ),
          //                       const SizedBox(height: AppDimens.x2s),
          //                     ],
          //                   ),
          //                   const Spacer(),
          //                   Column(
          //                     crossAxisAlignment: CrossAxisAlignment.start,
          //                     children: [
          //                       Text(context.l10n.toDate),
          //                       const SizedBox(height: AppDimens.x5_5s),
          //                       InkWell(
          //                         onTap: () {
          //                           setState(() {
          //                             _showCalendarTo = !_showCalendarTo;
          //                           });
          //                           if (kDebugMode) {
          //                             print(_showCalendarTo);
          //                           }
          //                         },
          //                         child: _buildCalendarTo(),
          //                       ),
          //                       const SizedBox(height: AppDimens.x2s),
          //                     ],
          //                   ),
          //                 ],
          //               ),
          //             ],
          //           ),
          //
          //         if (permissionVal == 7 || permissionVal == 8)
          //           Column(
          //             crossAxisAlignment: CrossAxisAlignment.start,
          //             children: [
          //               Text('${context.l10n.amount} ⓘ'),
          //               const SizedBox(height: AppDimens.x5_5s),
          //               InputField(
          //                 keyboardType: TextInputType.number,
          //                 controller: _loanController,
          //                   hint:context.l10n.enterAmount,
          //                  // filled: true,
          //                   fillColor: AppColors.white.withValues(
          //                     alpha: AppDimens.a2,
          //                   ),
          //                 ),
          //
          //               const SizedBox(height: AppDimens.x2s),
          //             ],
          //           ),
          //         if (permissionVal == 9)
          //           Column(
          //             crossAxisAlignment: CrossAxisAlignment.start,
          //             children: [
          //               state.maybeWhen(
          //                 attendanceVacationLoading: () => const Center(
          //                   child: CircularProgressIndicator(
          //                     color: AppColors.lightPrimary,
          //                   ),
          //                 ),
          //                 getAttendanceVacationData: (attendanceVacationModel) {
          //                   return AttendanceDropdownWidget(
          //                     label: context.l10n.attendanceType,
          //                     items:
          //                         attendanceVacationModel.data!.attendanceType!,
          //                     itemToString:
          //                         (
          //                           VacationAndAttendanceModelDataAttendanceType?
          //                           x,
          //                         ) {
          //                           return x!.name.toString();
          //                         },
          //                     selectedItem: attendanceVacationModel.data!.attendanceType!
          //                         .firstWhere(
          //                           (item) => item?.id == attendanceVal,
          //                       orElse: () => null,
          //                     ),
          //                     onChanged: (val) {
          //                       debugPrint(val?.id.toString());
          //                       // debugPrint(vacationMap[val].toString());
          //                       attendanceVal = val?.id;
          //                       debugPrint(attendanceVal.toString());
          //                       setState(() {});
          //                     },
          //                     hint: context.l10n.chooseAttendanceType,
          //                   );
          //                 },
          //                 orElse: () {
          //                   return AttendanceDropdownWidget(
          //                     label: '${context.l10n.attendanceType} ⓘ',
          //                     items: attendanceList,
          //                     itemToString: (String x) {
          //                       return x;
          //                     },
          //                     selectedItem: attendanceVal != null
          //                         ? attendanceMap.keys.firstWhere(
          //                             (k) => attendanceMap[k] == attendanceVal,
          //                           )
          //                         : null,
          //                     onChanged: (val) {
          //                       debugPrint(val);
          //                       debugPrint(attendanceMap[val].toString());
          //                       attendanceVal = attendanceMap[val];
          //                       setState(() {});
          //                     },
          //                     hint: context.l10n.chooseAttendanceType,
          //                   );
          //                 },
          //               ),
          //             ],
          //           ),
          //
          //         if (_showCalendarFrom) _buildFullWidthCalendarFrom(),
          //         if (_showCalendarTo) _buildFullWidthCalendarTo(),
          //         const SizedBox(height: AppDimens.p4XL),
          //         Text('${context.l10n.desc} ⓘ'),
          //         const SizedBox(height: AppDimens.x5_5s),
          //         InputField(
          //           maxLines: 6,
          //           controller: _textController,
          //             hint:
          //               context.l10n.descHint,
          //             fillColor: AppColors.lightPrimary.withValues(
          //               alpha: AppDimens.a1,
          //             ),
          //           ),
          //
          //       ],
          //     ),
          //   ),
          //   onRefresh: () async {},
          // ),
          bottomNavigationBar:
              BlocBuilder<VacationLoanCubit, VacationLoanState>(
                builder: (context, state) {
                  final isLoading = state.maybeWhen(
                    loading: () => true,
                    orElse: () => false,
                  );

                  return Container(
                    color: AppColors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 16,
                    ),
                    child: SafeArea(
                      top: false,
                      child: PrimaryButton(
                        isLoading: isLoading,
                        onPressed: () {
                          debugPrint(_textController.text);
                          if (permissionVal == 7 || permissionVal == 8) {
                            context
                                .read<VacationLoanCubit>()
                                .sendPostRequestsData(
                                  SendRequestData(
                                    requestType: permissionVal,
                                    amount: _loanController.text,
                                    note: _textController.text,
                                  ),
                                );
                          }
                          if (permissionVal == 6) {
                            context
                                .read<VacationLoanCubit>()
                                .sendPostRequestsData(
                                  SendRequestData(
                                    requestType: permissionVal,
                                    subRequestType: vacationVal,
                                    dateFrom: DateFormat(
                                      'yyyy-MM-dd',
                                      'en',
                                    ).format(_focusedDayFrom),
                                    dateTo: DateFormat(
                                      'yyyy-MM-dd',
                                      'en',
                                    ).format(_focusedDayTo),
                                    note: _textController.text,
                                  ),
                                );
                          }
                          if (permissionVal == 9) {
                            context
                                .read<VacationLoanCubit>()
                                .sendPostRequestsData(
                                  SendRequestData(
                                    requestType: permissionVal,
                                    subRequestType: attendanceVal,
                                    date: DateFormat(
                                      'yyyy-MM-dd',
                                      'en',
                                    ).format(DateTime.now()),
                                    time: formatTimeOfDay(TimeOfDay.now()),
                                    note: _textController.text,
                                    latitude: '30.21',
                                    longitude: '22.01',
                                  ),
                                );
                          }
                        },
                        text: context.l10n.send,
                        color: AppColors.lightPrimary,
                      ),
                    ),
                  );
                },
              ),
        );
      },
    );
  }

  String formatTimeOfDay(TimeOfDay? time) {
    if (time == null) return '';
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat('HH:mm:ss').format(dt);
  }

  Widget _buildCalendarFrom() {
    final formattedMonthYear = DateFormat(
      'yyyy-MM-dd',
      'en',
    ).format(_focusedDayFrom);
    return Container(
      width: context.screenWidth * AppDimens.a4,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: AppDimens.a2),
        border: Border.all(
          color: AppColors.grayTextTitle.withValues(alpha: AppDimens.a2),
        ),
        borderRadius: AppBorders.borderRadiusSm,
      ),
      child: Row(
        children: [
          SvgPicture.asset(Assets.svg.icTimer.path),
          const Spacer(),
          Text(
            formattedMonthYear,
            style: const TextStyle(
              color: AppColors.permissionFont,
              fontSize: AppDimens.x3s,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarTo() {
    final formattedMonthYear = DateFormat(
      'yyyy-MM-dd',
      'en',
    ).format(_focusedDayTo);
    return Container(
      width: context.screenWidth * AppDimens.a4,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: AppDimens.a2),
        border: Border.all(
          color: AppColors.grayTextTitle.withValues(alpha: AppDimens.a2),
        ),
        borderRadius: AppBorders.borderRadiusSm,
      ),
      child: Row(
        children: [
          SvgPicture.asset(Assets.svg.icTimer.path),
          const Spacer(),
          Text(
            formattedMonthYear,
            style: const TextStyle(
              color: AppColors.permissionFont,
              fontSize: AppDimens.x3s,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFullWidthCalendarFrom() {
    return ColoredBox(
      color: AppColors.lightPrimary,
      child: TableCalendar<void>(
        locale: 'en',
        firstDay: DateTime.utc(2020),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: _focusedDayFrom,
        calendarFormat: _calendarFormat,
        selectedDayPredicate: (day) => isSameDay(_selectedDayFrom, day),
        onDaySelected: (selectedDayFrom, focusedDayFrom) {
          setState(() {
            _selectedDayFrom = selectedDayFrom;
            _focusedDayFrom = focusedDayFrom;
          });
        },
        onFormatChanged: (format) {
          setState(() {
            _calendarFormat = format;
          });
        },
        onPageChanged: (focusedDayFrom) {
          _focusedDayFrom = focusedDayFrom;
        },
        headerStyle: HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          leftChevronIcon: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.white.withValues(alpha: AppDimens.a2),
              ),
              borderRadius: AppBorders.borderRadiusSm,
            ),
            child: const Center(
              child: Icon(Icons.chevron_left, color: AppColors.white),
            ),
          ),
          rightChevronIcon: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.white.withValues(alpha: AppDimens.a2),
              ),
              borderRadius: AppBorders.borderRadiusSm,
            ),
            child: const Center(
              child: Icon(Icons.chevron_right, color: AppColors.white),
            ),
          ),
          titleTextFormatter: (date, locale) =>
              DateFormat('MMMM yyyy', 'en').format(date),
          titleTextStyle: const TextStyle(
            color: AppColors.white,
            fontSize: AppDimens.iDefault,
          ),
        ),
        calendarStyle: CalendarStyle(
          defaultTextStyle: const TextStyle(color: AppColors.white),
          weekendTextStyle: const TextStyle(color: AppColors.white),
          outsideTextStyle: TextStyle(
            color: AppColors.white.withValues(alpha: 0.4),
          ),
        ),
        calendarBuilders: CalendarBuilders(
          selectedBuilder: (context, date, _) {
            return Container(
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                borderRadius: AppBorders.borderRadiusSm10,
              ),
              alignment: Alignment.center,
              child: Text(
                '${date.day}',
                style: const TextStyle(color: AppColors.white),
              ),
            );
          },
          todayBuilder: (context, date, _) {
            return Container(
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.4),
                borderRadius: AppBorders.borderRadiusSm10,
              ),
              alignment: Alignment.center,
              child: Text(
                '${date.day}',
                style: const TextStyle(color: AppColors.white),
              ),
            );
          },
        ),
        daysOfWeekStyle: const DaysOfWeekStyle(
          weekdayStyle: TextStyle(color: AppColors.white),
          weekendStyle: TextStyle(color: AppColors.white),
        ),
        daysOfWeekHeight: 32,
      ),
    );
  }

  Widget _buildFullWidthCalendarTo() {
    return ColoredBox(
      color: AppColors.lightPrimary,
      child: TableCalendar<void>(
        locale: 'en',
        firstDay: DateTime.utc(2020),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: _focusedDayTo,
        calendarFormat: _calendarFormat,
        selectedDayPredicate: (day) => isSameDay(_selectedDayTo, day),
        onDaySelected: (selectedDayTo, focusedDayTo) {
          setState(() {
            _selectedDayTo = selectedDayTo;
            _focusedDayTo = focusedDayTo;
          });
        },
        onFormatChanged: (format) {
          setState(() {
            _calendarFormat = format;
          });
        },
        onPageChanged: (focusedDayTo) {
          _focusedDayTo = focusedDayTo;
        },
        headerStyle: HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          leftChevronIcon: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.white.withValues(alpha: AppDimens.a2),
              ),
              borderRadius: AppBorders.borderRadiusSm,
            ),
            child: const Center(
              child: Icon(Icons.chevron_left, color: AppColors.white),
            ),
          ),
          rightChevronIcon: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.white.withValues(alpha: AppDimens.a2),
              ),
              borderRadius: AppBorders.borderRadiusSm,
            ),
            child: const Center(
              child: Icon(Icons.chevron_right, color: AppColors.white),
            ),
          ),
          titleTextFormatter: (date, locale) =>
              DateFormat('MMMM yyyy', 'en').format(date),
          titleTextStyle: const TextStyle(
            color: AppColors.white,
            fontSize: AppDimens.iDefault,
          ),
        ),
        calendarStyle: CalendarStyle(
          defaultTextStyle: const TextStyle(color: AppColors.white),
          weekendTextStyle: const TextStyle(color: AppColors.white),
          outsideTextStyle: TextStyle(
            color: AppColors.white.withValues(alpha: 0.4),
          ),
        ),
        calendarBuilders: CalendarBuilders(
          selectedBuilder: (context, date, _) {
            return Container(
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                borderRadius: AppBorders.borderRadiusSm10,
              ),
              alignment: Alignment.center,
              child: Text(
                '${date.day}',
                style: const TextStyle(color: AppColors.white),
              ),
            );
          },
          todayBuilder: (context, date, _) {
            return Container(
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.4),
                borderRadius: AppBorders.borderRadiusSm10,
              ),
              alignment: Alignment.center,
              child: Text(
                '${date.day}',
                style: const TextStyle(color: AppColors.white),
              ),
            );
          },
        ),
        daysOfWeekStyle: const DaysOfWeekStyle(
          weekdayStyle: TextStyle(color: AppColors.white),
          weekendStyle: TextStyle(color: AppColors.white),
        ),
        daysOfWeekHeight: 32,
      ),
    );
  }
}
