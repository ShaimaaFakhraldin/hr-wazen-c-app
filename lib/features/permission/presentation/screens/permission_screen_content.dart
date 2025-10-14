part of 'permission_screen.dart';

class _PermissionScreenContent extends StatefulWidget {
  const _PermissionScreenContent();

  @override
  State<_PermissionScreenContent> createState() =>
      _PermissionScreenContentState();
}

class _PermissionScreenContentState extends State<_PermissionScreenContent> {
  DateTime _focusedDay = DateTime.now();
  DateTime _focusedDayFrom = DateTime.now();
  DateTime _focusedDayTo = DateTime.now();
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime? _selectedDay;
  DateTime? _selectedDayFrom;
  DateTime? _selectedDayTo;
  TimeOfDay? formattedTimerOne;
  TimeOfDay? formattedTimerTwo;
  bool _showCalendar = false;
  bool _showCalendarFrom = false;
  bool _showCalendarTo = false;
  final TextEditingController _textController = TextEditingController();
  int? permissionVal;

  @override
  Widget build(BuildContext context) {
    Map<String, int> permissionMap = {
      context.l10n.earlyExit: 1,
      context.l10n.lateAttendance: 2,
      context.l10n.workErrand: 3,
      context.l10n.exitAndReturn: 4,
      context.l10n.absence: 5,
    };
    List<String> permission = [
      context.l10n.earlyExit,
      context.l10n.lateAttendance,
      context.l10n.workErrand,
      context.l10n.exitAndReturn,
      context.l10n.absence,
    ];
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.lightPrimary,
      //  appBar:SecondaryAppbar (title: context.l10n.createRequest),
      body: Column(
        children: [
          SecondaryAppbar(title: context.l10n.createRequest),
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppDimens.r3XL),
                topRight: Radius.circular(AppDimens.r3XL),
              ),
              child: Container(
                color: Colors.white,
                width: context.screenWidth,
                child: Container(
                  decoration: BoxDecoration(
                    color: context.surface,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(AppDimens.sm),
                      topRight: Radius.circular(AppDimens.sm),
                    ),
                  ),
                  child: SingleChildScrollView(
                    physics: ClampingScrollPhysics(),
                    child: BlocConsumer<PermissionCubit, PermissionState>(
                      listener: (context, state) {
                        state.maybeWhen(
                          setPermissionRequest: (permissionResponse) {
                            context.successToast(
                              message: '${permissionResponse.message}',
                            );
                            //  context.router.replace(DashboardRoute());
                            // context.router.pushPath(RoutePaths.home);
                            context.router.pop(true);
                          },
                          errorResponse: (message) {
                            context.errorToast(
                              message: message,
                            );
                          },
                          orElse: () {},
                        );
                      },
                      builder: (context, state) {
                        final isLoading = state.maybeWhen(
                          loading: () => true,
                          orElse: () => false,
                        );
                        return SingleChildScrollView(
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.manual,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 20,
                          ),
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
                                    ? permissionMap.entries
                                          .firstWhere(
                                            (entry) =>
                                                entry.value == permissionVal,
                                            orElse: () => const MapEntry('', 0),
                                          )
                                          .key
                                    : null,
                                onChanged: (val) {
                                  debugPrint(val);
                                  debugPrint(permissionMap[val].toString());
                                  permissionVal = permissionMap[val];
                                  setState(() {});
                                },
                                hint: context.l10n.chooseRequestType,
                              ),
                              const SizedBox(height: AppDimens.x2s),
                              if (permissionVal == 3)
                                Column(
                                  children: [
                                    Row(
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text('${context.l10n.date} ⓘ'),
                                            const SizedBox(
                                              height: AppDimens.x5_5s,
                                            ),
                                            InkWell(
                                              onTap: () {
                                                setState(() {
                                                  _showCalendarFrom =
                                                      !_showCalendarFrom;
                                                });
                                                if (kDebugMode) {
                                                  print(_showCalendarFrom);
                                                }
                                              },
                                              child: _buildCalendarFrom(),
                                            ),
                                            const SizedBox(
                                              height: AppDimens.x2s,
                                            ),
                                          ],
                                        ),
                                        const Spacer(),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(context.l10n.date),
                                            const SizedBox(
                                              height: AppDimens.x5_5s,
                                            ),
                                            InkWell(
                                              onTap: () {
                                                setState(() {
                                                  _showCalendarTo =
                                                      !_showCalendarTo;
                                                });
                                                if (kDebugMode) {
                                                  print(_showCalendarTo);
                                                }
                                              },
                                              child: _buildCalendarTo(),
                                            ),
                                            const SizedBox(
                                              height: AppDimens.x2s,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                )
                              else
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('${context.l10n.date} ⓘ'),
                                    const SizedBox(height: AppDimens.x5_5s),
                                    InkWell(
                                      onTap: () {
                                        setState(() {
                                          _showCalendar = !_showCalendar;
                                        });
                                        if (kDebugMode) {
                                          print(_showCalendar);
                                        }
                                      },
                                      child: _buildCalendarHeader(),
                                    ),
                                    const SizedBox(height: AppDimens.x2s),
                                  ],
                                ),
                              if (_showCalendar) _buildFullWidthCalendar(),
                              if (_showCalendarFrom)
                                _buildFullWidthCalendarFrom(),
                              if (_showCalendarTo) _buildFullWidthCalendarTo(),
                              if (permissionVal == 5)
                                const SizedBox()
                              else if (permissionVal == 1)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('${context.l10n.fromTime} ⓘ'),
                                    const SizedBox(height: AppDimens.x5_5s),
                                    InkWell(
                                      onTap: () async {
                                        formattedTimerOne =
                                            await _buildTimePicker(
                                              formattedTimerOne,
                                            );
                                        setState(() {});
                                        if (kDebugMode) {
                                          print(formattedTimerOne);
                                        }
                                      },
                                      child: _buildTimerFirstHeader(
                                        width: context.screenWidth * 0.9,
                                      ),
                                    ),
                                  ],
                                )
                              else
                                Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('${context.l10n.fromTime} ⓘ'),
                                        const SizedBox(height: AppDimens.x5_5s),
                                        InkWell(
                                          onTap: () async {
                                            formattedTimerOne =
                                                await _buildTimePicker(
                                                  formattedTimerOne,
                                                );
                                            setState(() {});
                                            if (kDebugMode) {
                                              print(formattedTimerOne);
                                            }
                                          },
                                          child: _buildTimerFirstHeader(),
                                        ),
                                      ],
                                    ),
                                    const Spacer(),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('${context.l10n.toTime} ⓘ'),
                                        const SizedBox(height: AppDimens.x5_5s),
                                        InkWell(
                                          onTap: () async {
                                            formattedTimerTwo =
                                                await _buildTimePicker(
                                                  formattedTimerTwo,
                                                );
                                            setState(() {});
                                            if (kDebugMode) {
                                              print(formattedTimerTwo);
                                            }
                                          },
                                          child: _buildTimerSecondHeader(),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              const SizedBox(height: AppDimens.p4XL),
                              Text('${context.l10n.desc} ⓘ'),
                              const SizedBox(height: AppDimens.x5_5s),
                              TextFormField(
                                maxLines: 5,
                                controller: _textController,
                                decoration: InputDecoration(
                                  hint: Text(
                                    context.l10n.descHint,
                                    style: const TextStyle(
                                      color: AppColors.hintGray,
                                    ),
                                  ),
                                  filled: true,
                                  fillColor: AppColors.lightPrimary.withValues(
                                    alpha: AppDimens.a1,
                                  ),
                                ),
                              ),

                              //  const SizedBox(height: AppDimens.c4XL),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      // body: MainScrollBody(
      //   header: SecondaryAppbar(title: context.l10n.createRequest),
      //   mainView: SingleChildScrollView(
      //     keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual,
      //     padding: EdgeInsets.symmetric(
      //       horizontal: 28,
      //       vertical: 20,
      //     ),
      //     child: BlocConsumer<PermissionCubit, PermissionState>(
      //       listener: (context, state) {
      //         state.maybeWhen(
      //           setPermissionRequest: (permissionResponse) {
      //             context.successToast(message: '${permissionResponse.message}');
      //             //   navigation
      //             // context.router.navigateNamed(RoutePaths.home);
      //             context.router.pushPath(RoutePaths.home);
      //           },
      //           errorResponse: (message) {
      //             context.errorToast(
      //               message: message,
      //             );
      //           },
      //           orElse: () {},
      //         );
      //       },
      //       builder: (context, state) {
      //         final isLoading = state.maybeWhen(
      //           loading: () => true,
      //           orElse: () => false,
      //         );
      //         return Column(
      //           crossAxisAlignment: CrossAxisAlignment.start,
      //           children: [
      //             DropdownWidget(
      //               label: '${context.l10n.requestType} ⓘ',
      //               items: permission,
      //               itemToString: (String x) {
      //                 return x;
      //               },
      //               selectedItem: permissionVal != null
      //                   ? permissionMap.entries
      //                   .firstWhere(
      //                     (entry) => entry.value == permissionVal,
      //                 orElse: () => const MapEntry('', 0),
      //               )
      //                   .key
      //                   : null,
      //               onChanged: (val) {
      //                 debugPrint(val);
      //                 debugPrint(permissionMap[val].toString());
      //                 permissionVal = permissionMap[val];
      //                 setState(() {});
      //               },
      //               hint: context.l10n.chooseRequestType,
      //             ),
      //             const SizedBox(height: AppDimens.x2s),
      //             if (permissionVal == 3)
      //               Column(
      //                 children: [
      //                   Row(
      //                     children: [
      //                       Column(
      //                         crossAxisAlignment: CrossAxisAlignment.start,
      //                         children: [
      //                           Text('${context.l10n.date} ⓘ'),
      //                           const SizedBox(height: AppDimens.x5_5s),
      //                           InkWell(
      //                             onTap: () {
      //                               setState(() {
      //                                 _showCalendarFrom = !_showCalendarFrom;
      //                               });
      //                               if (kDebugMode) {
      //                                 print(_showCalendarFrom);
      //                               }
      //                             },
      //                             child: _buildCalendarFrom(),
      //                           ),
      //                           const SizedBox(height: AppDimens.x2s),
      //                         ],
      //                       ),
      //                       const Spacer(),
      //                       Column(
      //                         crossAxisAlignment: CrossAxisAlignment.start,
      //                         children: [
      //                           Text(context.l10n.date),
      //                           const SizedBox(height: AppDimens.x5_5s),
      //                           InkWell(
      //                             onTap: () {
      //                               setState(() {
      //                                 _showCalendarTo = !_showCalendarTo;
      //                               });
      //                               if (kDebugMode) {
      //                                 print(_showCalendarTo);
      //                               }
      //                             },
      //                             child: _buildCalendarTo(),
      //                           ),
      //                           const SizedBox(height: AppDimens.x2s),
      //                         ],
      //                       ),
      //                     ],
      //                   ),
      //                 ],
      //               )
      //             else
      //               Column(
      //                 crossAxisAlignment: CrossAxisAlignment.start,
      //                 children: [
      //                   Text('${context.l10n.date} ⓘ'),
      //                   const SizedBox(height: AppDimens.x5_5s),
      //                   InkWell(
      //                     onTap: () {
      //                       setState(() {
      //                         _showCalendar = !_showCalendar;
      //                       });
      //                       if (kDebugMode) {
      //                         print(_showCalendar);
      //                       }
      //                     },
      //                     child: _buildCalendarHeader(),
      //                   ),
      //                   const SizedBox(height: AppDimens.x2s),
      //                 ],
      //               ),
      //             if (_showCalendar) _buildFullWidthCalendar(),
      //             if (_showCalendarFrom) _buildFullWidthCalendarFrom(),
      //             if (_showCalendarTo) _buildFullWidthCalendarTo(),
      //             if (permissionVal == 5)
      //               const SizedBox()
      //             else if (permissionVal == 1)
      //               Column(
      //                 crossAxisAlignment: CrossAxisAlignment.start,
      //                 children: [
      //                   Text('${context.l10n.fromTime} ⓘ'),
      //                   const SizedBox(height: AppDimens.x5_5s),
      //                   InkWell(
      //                     onTap: () async {
      //                       formattedTimerOne = await _buildTimePicker(
      //                         formattedTimerOne,
      //                       );
      //                       setState(() {});
      //                       if (kDebugMode) {
      //                         print(formattedTimerOne);
      //                       }
      //                     },
      //                     child: _buildTimerFirstHeader(
      //                       width: context.screenWidth * 0.9,
      //                     ),
      //                   ),
      //                 ],
      //               )
      //             else
      //               Row(
      //                 children: [
      //                   Column(
      //                     crossAxisAlignment: CrossAxisAlignment.start,
      //                     children: [
      //                       Text('${context.l10n.fromTime} ⓘ'),
      //                       const SizedBox(height: AppDimens.x5_5s),
      //                       InkWell(
      //                         onTap: () async {
      //                           formattedTimerOne = await _buildTimePicker(
      //                             formattedTimerOne,
      //                           );
      //                           setState(() {});
      //                           if (kDebugMode) {
      //                             print(formattedTimerOne);
      //                           }
      //                         },
      //                         child: _buildTimerFirstHeader(),
      //                       ),
      //                     ],
      //                   ),
      //                   const Spacer(),
      //                   Column(
      //                     crossAxisAlignment: CrossAxisAlignment.start,
      //                     children: [
      //                       Text('${context.l10n.toTime} ⓘ'),
      //                       const SizedBox(height: AppDimens.x5_5s),
      //                       InkWell(
      //                         onTap: () async {
      //                           formattedTimerTwo = await _buildTimePicker(
      //                             formattedTimerTwo,
      //                           );
      //                           setState(() {});
      //                           if (kDebugMode) {
      //                             print(formattedTimerTwo);
      //                           }
      //                         },
      //                         child: _buildTimerSecondHeader(),
      //                       ),
      //                     ],
      //                   ),
      //                 ],
      //               ),
      //             const SizedBox(height: AppDimens.p4XL),
      //             Text('${context.l10n.desc} ⓘ'),
      //             const SizedBox(height: AppDimens.x5_5s),
      //             TextFormField(
      //               maxLines: 5,
      //               controller: _textController,
      //               decoration: InputDecoration(
      //                 hint: Text(
      //                   context.l10n.descHint,
      //                   style: const TextStyle(color: AppColors.hintGray),
      //                 ),
      //                 filled: true,
      //                 fillColor: AppColors.lightPrimary.withValues(
      //                   alpha: AppDimens.a2,
      //                 ),
      //               ),
      //             ),
      //
      //             //  const SizedBox(height: AppDimens.c4XL),
      //           ],
      //         );
      //       },
      //     ),
      //   ),
      //   onRefresh: () async {},
      // ),
      bottomNavigationBar: BlocBuilder<PermissionCubit, PermissionState>(
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            loading: () => true,
            orElse: () => false,
          );

          return Container(
            color: AppColors.white,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            child: SafeArea(
              top: false,
              child: PrimaryButton(
                isLoading: isLoading,
                onPressed: () {
                  debugPrint(_textController.text);
                  if (permissionVal != 3) {
                    context.read<PermissionCubit>().sendPermissionRequestsData(
                      SendPermissionData(
                        requestType: permissionVal,
                        dateFrom: DateFormat(
                          'yyyy-MM-dd',
                          'en',
                        ).format(_selectedDay ?? _focusedDayFrom),
                        dateTo: '',
                        timeFrom: formatTimeOfDay(formattedTimerOne),
                        timeTo: formatTimeOfDay(formattedTimerTwo),
                        note: _textController.text,
                      ),
                    );
                  } else {
                    context.read<PermissionCubit>().sendPermissionRequestsData(
                      SendPermissionData(
                        requestType: permissionVal,
                        dateFrom: DateFormat(
                          'yyyy-MM-dd',
                          'en',
                        ).format(_selectedDay ?? _focusedDayFrom),
                        dateTo: DateFormat(
                          'yyyy-MM-dd',
                          'en',
                        ).format(_selectedDayTo ?? _focusedDayTo),
                        timeFrom: formatTimeOfDay(formattedTimerOne),
                        timeTo: formatTimeOfDay(formattedTimerTwo),
                        note: _textController.text,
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
  }

  String formatTimeOfDay(TimeOfDay? time) {
    if (time == null) return '';
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat('HH:mm:ss').format(dt);
  }

  Widget _buildTimerFirstHeader({double? width}) {
    return Container(
      width: width ?? context.screenWidth * 0.4,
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
            formattedTimerOne?.format(context) ?? context.l10n.selectTime,
            style: const TextStyle(
              color: AppColors.permissionFont,
              fontSize: AppDimens.x3s,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimerSecondHeader() {
    return Container(
      width: context.screenWidth * 0.4,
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
            formattedTimerTwo?.format(context) ?? context.l10n.selectTime,
            style: const TextStyle(
              color: AppColors.permissionFont,
              fontSize: AppDimens.x3s,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarHeader() {
    final formattedMonthYear = DateFormat(
      'dd-MM-yyyy',
      'en',
    ).format(_focusedDay);
    return Container(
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

  Widget _buildCalendarFrom() {
    final formattedMonthYear = DateFormat(
      'dd-MM-yyyy',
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
          const Icon(
            Icons.date_range_outlined,
            color: AppColors.permissionIcon,
          ),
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
      'dd-MM-yyyy',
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
          const Icon(
            Icons.date_range_outlined,
            color: AppColors.permissionIcon,
          ),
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

  Widget _buildFullWidthCalendar() {
    return ColoredBox(
      color: AppColors.lightPrimary,
      child: TableCalendar<void>(
        locale: 'en',
        firstDay: DateTime.utc(2020),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: _focusedDay,
        calendarFormat: _calendarFormat,
        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
        onDaySelected: (selectedDay, focusedDay) {
          setState(() {
            _selectedDay = selectedDay;
            _focusedDay = focusedDay;
          });
        },
        onFormatChanged: (format) {
          setState(() {
            _calendarFormat = format;
          });
        },
        onPageChanged: (focusedDay) {
          _focusedDay = focusedDay;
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

  Widget _buildFullWidthCalendarFrom() {
    return ColoredBox(
      color: AppColors.lightPrimary,
      child: TableCalendar<void>(
        locale: 'ar',
        firstDay: DateTime.utc(2020),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: _focusedDayFrom,
        calendarFormat: _calendarFormat,
        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
        onDaySelected: (selectedDayFrom, focusedDayFrom) {
          setState(() {
            _selectedDay = selectedDayFrom;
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

  Future<TimeOfDay?> _buildTimePicker(TimeOfDay? time) {
    return showTimePicker(
      initialEntryMode: TimePickerEntryMode.input,
      context: context,
      initialTime: time ?? TimeOfDay.now(),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child ?? Container(),
        );
      },
    );
  }
}
