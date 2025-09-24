// part of 'vacation_loan_screen.dart';
//
// class _VacationLoanScreenContent extends StatefulWidget {
//   const _VacationLoanScreenContent();
//
//   @override
//   State<_VacationLoanScreenContent> createState() =>
//       _VacationLoanScreenContentState();
// }
//
// class _VacationLoanScreenContentState
//     extends State<_VacationLoanScreenContent> {
//   DateTime _focusedDayFrom = DateTime.now();
//   DateTime _focusedDayTo = DateTime.now();
//   CalendarFormat _calendarFormat = CalendarFormat.month;
//   DateTime? _selectedDayFrom;
//   DateTime? _selectedDayTo;
//   TimeOfDay? formattedTimerOne;
//   TimeOfDay? formattedTimerTwo;
//   bool _showCalendarFrom = false;
//   bool _showCalendarTo = false;
//   final TextEditingController _textController = TextEditingController();
//   final TextEditingController _loanController = TextEditingController();
//   int? permissionVal;
//   int? vacationVal;
//   int? attendanceVal;
//   Map<String, int> permissionMap = {
//     'اجازة': 1,
//     'سلفة': 2,
//     'عهدة': 3,
//     'بصمة': 4,
//   };
//   List<String> permission = ['اجازة', 'سلفة', 'عهدة', 'بصمة'];
//   Map<String, int> vacationMap = {
//     'سنوية': 1,
//     'اضطرارية': 2,
//     'مرضية': 3,
//     'استثنائية': 4,
//     'بدون راتب': 5,
//     'اجازة وضع': 6,
//     'اجازة مولود': 7,
//     'اجازة وفاة': 8,
//   };
//   List<String> vacationList = [
//     'سنوية',
//     'اضطرارية',
//     'مرضية',
//     'استثنائية',
//     'بدون راتب',
//     'اجازة وضع',
//     'اجازة مولود',
//     'اجازة وفاة',
//   ];
//
//   Map<String, int> attendanceMap = {
//     'حضور فترة اولي': 1,
//     'انصراف فترة اولي': 2,
//     'حضور فترة ثانية': 3,
//     'انصراف فترة ثانية': 4,
//   };
//   List<String> attendanceList = [
//     'حضور فترة اولي',
//     'انصراف فترة اولي',
//     'حضور فترة ثانية',
//     'انصراف فترة ثانية',
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.lightPrimary,
//       appBar: AppBar(
//         backgroundColor: AppColors.lightPrimary,
//         title: Text(
//           context.l10n.createRequest,
//           style: const TextStyle(
//             color: AppColors.white,
//             fontSize: AppDimens.fontSize18,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: Container(
//         width: context.screenWidth,
//         height: context.screenHeight,
//         padding: const EdgeInsets.symmetric(
//           horizontal: AppDimens.padding20,
//           vertical: AppDimens.padding10,
//         ),
//         margin: const EdgeInsets.only(top: AppDimens.padding40),
//         decoration: const BoxDecoration(
//           color: AppColors.white,
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(AppDimens.radiusXXXL),
//             topRight: Radius.circular(AppDimens.radiusXXXL),
//           ),
//         ),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               DropdownWidget(
//                 label: context.l10n.requestType,
//                 items: permission,
//                 itemToString: (String x) {
//                   return x;
//                 },
//                 onChanged: (val) {
//                   debugPrint(val);
//                   debugPrint(permissionMap[val].toString());
//                   permissionVal = permissionMap[val];
//                   setState(() {});
//                 },
//                 hint: context.l10n.chooseRequestType,
//               ),
//               const SizedBox(height: AppDimens.padding20),
//               if (permissionVal == 1)
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     DropdownWidget(
//                       label: context.l10n.vacationType,
//                       items: vacationList,
//                       itemToString: (String x) {
//                         return x;
//                       },
//                       onChanged: (val) {
//                         debugPrint(val);
//                         debugPrint(vacationMap[val].toString());
//                         vacationVal = vacationMap[val];
//                         setState(() {});
//                       },
//                       hint: context.l10n.chooseVacationType,
//                     ),
//                     const SizedBox(
//                       height: AppDimens.padding20,
//                     ),
//                     Row(
//                       children: [
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(context.l10n.fromDate),
//                             const SizedBox(height: AppDimens.spaceSmall),
//                             InkWell(
//                               onTap: () {
//                                 setState(() {
//                                   _showCalendarFrom = !_showCalendarFrom;
//                                 });
//                                 if (kDebugMode) {
//                                   print(_showCalendarFrom);
//                                 }
//                               },
//                               child: _buildCalendarFrom(),
//                             ),
//                             const SizedBox(height: AppDimens.padding20),
//                           ],
//                         ),
//                         const Spacer(),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(context.l10n.toDate),
//                             const SizedBox(height: AppDimens.spaceSmall),
//                             InkWell(
//                               onTap: () {
//                                 setState(() {
//                                   _showCalendarTo = !_showCalendarTo;
//                                 });
//                                 if (kDebugMode) {
//                                   print(_showCalendarTo);
//                                 }
//                               },
//                               child: _buildCalendarTo(),
//                             ),
//                             const SizedBox(height: AppDimens.padding20),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//
//               if (permissionVal == 2 || permissionVal == 3)
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(context.l10n.amount),
//                     const SizedBox(height: AppDimens.spaceSmall),
//                     TextFormField(
//                       keyboardType: TextInputType.number,
//                       controller: _loanController,
//                       decoration: InputDecoration(
//                         hint: Text(
//                           context.l10n.enterAmount,
//                           style: const TextStyle(color: AppColors.hintGray),
//                         ),
//                         filled: true,
//                         fillColor: AppColors.lightPrimary.withValues(
//                           alpha: AppDimens.alpha2,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: AppDimens.padding20),
//                   ],
//                 ),
//
//               if (permissionVal == 4)
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     DropdownWidget(
//                       label: context.l10n.attendanceType,
//                       items: attendanceList,
//                       itemToString: (String x) {
//                         return x;
//                       },
//                       onChanged: (val) {
//                         debugPrint(val);
//                         debugPrint(attendanceMap[val].toString());
//                         attendanceVal = attendanceMap[val];
//                         setState(() {});
//                       },
//                       hint: context.l10n.chooseAttendanceType,
//                     ),
//                   ],
//                 ),
//
//               if (_showCalendarFrom) _buildFullWidthCalendarFrom(),
//               if (_showCalendarTo) _buildFullWidthCalendarTo(),
//               const SizedBox(height: AppDimens.padding40),
//               Text(context.l10n.desc),
//               const SizedBox(height: AppDimens.spaceSmall),
//               TextFormField(
//                 maxLines: 6,
//                 controller: _textController,
//                 decoration: InputDecoration(
//                   hint: Text(
//                     context.l10n.descHint,
//                     style: const TextStyle(color: AppColors.hintGray),
//                   ),
//                   filled: true,
//                   fillColor: AppColors.lightPrimary.withValues(
//                     alpha: AppDimens.alpha2,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: AppDimens.x2l),
//               PrimaryButton(
//                 onPressed: () {
//                   debugPrint(_textController.text);
//                 },
//                 text: context.l10n.send,
//                 color: AppColors.lightPrimary,
//               ),
//               const SizedBox(height: AppDimens.padding40),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCalendarFrom() {
//     final formattedMonthYear = DateFormat(
//       'dd MMMM yyyy',
//       'ar',
//     ).format(_focusedDayFrom);
//     return Container(
//       width: context.screenWidth * AppDimens.alpha4,
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: AppColors.lightPrimary.withValues(alpha: AppDimens.alpha2),
//         border: Border.all(
//           color: AppColors.lightPrimary.withValues(alpha: AppDimens.alpha2),
//         ),
//         borderRadius: AppBorders.borderRadiusSm,
//       ),
//       child: Row(
//         children: [
//           const Icon(
//             Icons.date_range_outlined,
//             color: AppColors.permissionIcon,
//           ),
//           const Spacer(),
//           Text(
//             formattedMonthYear,
//             style: const TextStyle(
//               color: AppColors.permissionFont,
//               fontSize: AppDimens.x3s,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCalendarTo() {
//     final formattedMonthYear = DateFormat(
//       'dd MMMM yyyy',
//       'ar',
//     ).format(_focusedDayTo);
//     return Container(
//       width: context.screenWidth * AppDimens.alpha4,
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: AppColors.lightPrimary.withValues(alpha: AppDimens.alpha2),
//         border: Border.all(
//           color: AppColors.lightPrimary.withValues(alpha: AppDimens.alpha2),
//         ),
//         borderRadius: AppBorders.borderRadiusSm,
//       ),
//       child: Row(
//         children: [
//           const Icon(
//             Icons.date_range_outlined,
//             color: AppColors.permissionIcon,
//           ),
//           const Spacer(),
//           Text(
//             formattedMonthYear,
//             style: const TextStyle(
//               color: AppColors.permissionFont,
//               fontSize: AppDimens.x3s,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildFullWidthCalendarFrom() {
//     return ColoredBox(
//       color: AppColors.lightPrimary,
//       child: TableCalendar<void>(
//         locale: 'ar',
//         firstDay: DateTime.utc(2020),
//         lastDay: DateTime.utc(2030, 12, 31),
//         focusedDay: _focusedDayFrom,
//         calendarFormat: _calendarFormat,
//         selectedDayPredicate: (day) => isSameDay(_selectedDayFrom, day),
//         onDaySelected: (selectedDayFrom, focusedDayFrom) {
//           setState(() {
//             _selectedDayFrom = selectedDayFrom;
//             _focusedDayFrom = focusedDayFrom;
//           });
//         },
//         onFormatChanged: (format) {
//           setState(() {
//             _calendarFormat = format;
//           });
//         },
//         onPageChanged: (focusedDayFrom) {
//           _focusedDayFrom = focusedDayFrom;
//         },
//         headerStyle: HeaderStyle(
//           formatButtonVisible: false,
//           titleCentered: true,
//           leftChevronIcon: Container(
//             padding: const EdgeInsets.all(4),
//             decoration: BoxDecoration(
//               border: Border.all(
//                 color: Colors.white.withValues(alpha: AppDimens.alpha2),
//               ),
//               borderRadius: AppBorders.borderRadiusSm,
//             ),
//             child: const Center(
//               child: Icon(Icons.chevron_left, color: AppColors.white),
//             ),
//           ),
//           rightChevronIcon: Container(
//             padding: const EdgeInsets.all(4),
//             decoration: BoxDecoration(
//               border: Border.all(
//                 color: AppColors.white.withValues(alpha: AppDimens.alpha2),
//               ),
//               borderRadius: AppBorders.borderRadiusSm,
//             ),
//             child: const Center(
//               child: Icon(Icons.chevron_right, color: AppColors.white),
//             ),
//           ),
//           titleTextFormatter: (date, locale) =>
//               DateFormat('MMMM yyyy', 'ar').format(date),
//           titleTextStyle: const TextStyle(
//             color: AppColors.white,
//             fontSize: AppDimens.x8s,
//           ),
//         ),
//         calendarStyle: CalendarStyle(
//           defaultTextStyle: const TextStyle(color: AppColors.white),
//           weekendTextStyle: const TextStyle(color: AppColors.white),
//           outsideTextStyle: TextStyle(
//             color: AppColors.white.withValues(alpha: 0.4),
//           ),
//         ),
//         calendarBuilders: CalendarBuilders(
//           selectedBuilder: (context, date, _) {
//             return Container(
//               margin: const EdgeInsets.all(4),
//               decoration: BoxDecoration(
//                 color: Colors.black.withValues(alpha: 0.3),
//                 borderRadius: AppBorders.borderRadiusSm10,
//               ),
//               alignment: Alignment.center,
//               child: Text(
//                 '${date.day}',
//                 style: const TextStyle(color: AppColors.white),
//               ),
//             );
//           },
//           todayBuilder: (context, date, _) {
//             return Container(
//               margin: const EdgeInsets.all(4),
//               decoration: BoxDecoration(
//                 color: AppColors.white.withValues(alpha: 0.4),
//                 borderRadius: AppBorders.borderRadiusSm10,
//               ),
//               alignment: Alignment.center,
//               child: Text(
//                 '${date.day}',
//                 style: const TextStyle(color: AppColors.white),
//               ),
//             );
//           },
//         ),
//         daysOfWeekStyle: const DaysOfWeekStyle(
//           weekdayStyle: TextStyle(color: AppColors.white),
//           weekendStyle: TextStyle(color: AppColors.white),
//         ),
//         daysOfWeekHeight: 32,
//       ),
//     );
//   }
//
//   Widget _buildFullWidthCalendarTo() {
//     return ColoredBox(
//       color: AppColors.lightPrimary,
//       child: TableCalendar<void>(
//         locale: 'ar',
//         firstDay: DateTime.utc(2020),
//         lastDay: DateTime.utc(2030, 12, 31),
//         focusedDay: _focusedDayTo,
//         calendarFormat: _calendarFormat,
//         selectedDayPredicate: (day) => isSameDay(_selectedDayTo, day),
//         onDaySelected: (selectedDayTo, focusedDayTo) {
//           setState(() {
//             _selectedDayTo = selectedDayTo;
//             _focusedDayTo = focusedDayTo;
//           });
//         },
//         onFormatChanged: (format) {
//           setState(() {
//             _calendarFormat = format;
//           });
//         },
//         onPageChanged: (focusedDayTo) {
//           _focusedDayTo = focusedDayTo;
//         },
//         headerStyle: HeaderStyle(
//           formatButtonVisible: false,
//           titleCentered: true,
//           leftChevronIcon: Container(
//             padding: const EdgeInsets.all(4),
//             decoration: BoxDecoration(
//               border: Border.all(
//                 color: Colors.white.withValues(alpha: AppDimens.alpha2),
//               ),
//               borderRadius: AppBorders.borderRadiusSm,
//             ),
//             child: const Center(
//               child: Icon(Icons.chevron_left, color: AppColors.white),
//             ),
//           ),
//           rightChevronIcon: Container(
//             padding: const EdgeInsets.all(4),
//             decoration: BoxDecoration(
//               border: Border.all(
//                 color: AppColors.white.withValues(alpha: AppDimens.alpha2),
//               ),
//               borderRadius: AppBorders.borderRadiusSm,
//             ),
//             child: const Center(
//               child: Icon(Icons.chevron_right, color: AppColors.white),
//             ),
//           ),
//           titleTextFormatter: (date, locale) =>
//               DateFormat('MMMM yyyy', 'ar').format(date),
//           titleTextStyle: const TextStyle(
//             color: AppColors.white,
//             fontSize: AppDimens.x8s,
//           ),
//         ),
//         calendarStyle: CalendarStyle(
//           defaultTextStyle: const TextStyle(color: AppColors.white),
//           weekendTextStyle: const TextStyle(color: AppColors.white),
//           outsideTextStyle: TextStyle(
//             color: AppColors.white.withValues(alpha: 0.4),
//           ),
//         ),
//         calendarBuilders: CalendarBuilders(
//           selectedBuilder: (context, date, _) {
//             return Container(
//               margin: const EdgeInsets.all(4),
//               decoration: BoxDecoration(
//                 color: Colors.black.withValues(alpha: 0.3),
//                 borderRadius: AppBorders.borderRadiusSm10,
//               ),
//               alignment: Alignment.center,
//               child: Text(
//                 '${date.day}',
//                 style: const TextStyle(color: AppColors.white),
//               ),
//             );
//           },
//           todayBuilder: (context, date, _) {
//             return Container(
//               margin: const EdgeInsets.all(4),
//               decoration: BoxDecoration(
//                 color: AppColors.white.withValues(alpha: 0.4),
//                 borderRadius: AppBorders.borderRadiusSm10,
//               ),
//               alignment: Alignment.center,
//               child: Text(
//                 '${date.day}',
//                 style: const TextStyle(color: AppColors.white),
//               ),
//             );
//           },
//         ),
//         daysOfWeekStyle: const DaysOfWeekStyle(
//           weekdayStyle: TextStyle(color: AppColors.white),
//           weekendStyle: TextStyle(color: AppColors.white),
//         ),
//         daysOfWeekHeight: 32,
//       ),
//     );
//   }
// }
