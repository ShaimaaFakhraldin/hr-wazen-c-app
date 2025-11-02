import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/ext/snack_bar_ext.dart';
import 'package:hr_wazen/features/attendance/data/models/shift_data.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendence_state.dart';

import 'package:hr_wazen/features/language/presentation/cubit/language_cubit.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/project/tab_section_widget.dart';
import 'package:intl/intl.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen>
    with SingleTickerProviderStateMixin {
  LocalStorage? localStorage;
  GoogleMapController? mapController;
  late Locale currentLanguage;
  late final TabController _tabController;
  late AttendanceCubit attendanceCubit;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    attendanceCubit = context.read<AttendanceCubit>();
    currentLanguage = context.read<LanguageCubit>().appLanguage;
    Future.microtask(() {
      attendanceCubit.startClockStream(
        currentLanguage.languageCode,
      );
    });
    attendanceCubit.getCurrentAttendance();
  }

  @override
  void dispose() {
    _tabController.dispose();
    attendanceCubit.stopClockStream();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttendanceCubit, AttendanceState>(
      listener: (context, state) {
        state.whenOrNull(
          success: (message) {
            context.showSnackBarSuccess(message);
            Navigator.pop(context);
          },
          error: (error) {
            context.showSnackBarError(
              error.message ?? context.l10n.someErrorOccurred,
            );
            Navigator.pop(context);
          },
        );
      },
      builder: (context, state) {
        final attendanceData = attendanceCubit.attendenceModelData;
        final currentPosition = state.maybeWhen(
          successPosition: (position) => const LatLng(30.033333, 31.233334),
          orElse: () => const LatLng(30.033333, 31.233334),
        );
        // Get clock data from state if available, otherwise fallback
        final clockData = state.maybeWhen(
          clockUpdated: (data) => data,
          orElse: () => attendanceCubit.getClockDataUseCase.getCurrentClockData(
            currentLanguage.languageCode,
          ),
        );
        return Column(
          children: [
            Expanded(
              flex: 2,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppDimens.f3XL),
                ),
                child: GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: currentPosition,
                    zoom: 14,
                  ),
                  markers: {
                    Marker(
                      markerId: const MarkerId('current_location'),
                      position: currentPosition,
                    ),
                  },
                  onMapCreated: (controller) {
                    mapController = controller;
                  },
                  myLocationButtonEnabled: false,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 5,
              ),
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    clockData.formattedTime,
                    style: context.labelLarge?.copyWith(
                      fontSize: 38,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        clockData.formattedDate,
                        textAlign: TextAlign.right,
                        style: context.labelMedium?.copyWith(
                          color: context.labelMedium?.color?.withValues(
                            alpha: .5,
                          ),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          height: 1.60,
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        clockData.utcOffset,
                        textAlign: TextAlign.right,
                        style: context.labelMedium?.copyWith(
                          color: context.labelMedium?.color?.withValues(
                            alpha: .5,
                          ),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          height: 1.60,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: TabSectionWidget(
                tabController: _tabController,
                tabsNames: const [
                  'فترة أولي',
                  'فترة ثانية',
                  'دوام إضافي',
                ],
                borderRadius: 12,
                firstTabSection: BlocProvider<AttendanceCubit>.value(
                  value: attendanceCubit,
                  child: body([
                    const ShiftData(
                      title: 'بدء الدوام',
                      time: '09:00 AM',
                      isCurrent: true,
                    ),
                    const ShiftData(title: 'نهاية الدوام', time: '01:00 PM'),
                    const ShiftData(
                      title: 'بدء الإستراحة',
                      time: '01:00 PM',
                    ),
                    const ShiftData(
                      title: 'نهاية الإستراحة',
                      time: '01:00 PM',
                    ),
                  ]),
                ),
                secondTabSection: BlocProvider<AttendanceCubit>.value(
                  value: attendanceCubit,
                  child: body([
                    const ShiftData(
                      title: 'بدء الدوام',
                      time: '01:00 PM',
                    ),
                    const ShiftData(
                      title: 'نهاية الدوام',
                      time: '01:00 PM',
                    ),
                    const ShiftData(
                      title: 'بدء الإستراحة',
                      time: '01:00 PM',
                    ),
                    const ShiftData(
                      title: 'نهاية الإستراحة',
                      time: '01:00 PM',
                    ),
                  ]),
                ),
                thirdTabSection: BlocProvider<AttendanceCubit>.value(
                  value: attendanceCubit,
                  child: body([
                    const ShiftData(title: 'بدء الدوام', time: '09:00 AM'),
                    const ShiftData(title: 'نهاية الدوام', time: '01:00 PM'),
                    const ShiftData(
                      title: 'بدء الإستراحة',
                      time: '01:00 PM',
                    ),
                    const ShiftData(
                      title: 'نهاية الإستراحة',
                      time: '01:00 PM',
                    ),
                  ]),
                ),

                onTabbedChanged: (_) {
                  setState(() {});
                },
              ),
            ),

            // Actions
          ],
        );
      },
    );
  }

  Widget body(List<ShiftData> list) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 153 / 91,
      ),
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      itemBuilder: (context, index) {
        return MainCardWidget(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                list[index].title,
                style: context.labelMedium?.copyWith(
                  color: list[index].isCurrent
                      ? context.labelMedium?.color
                      : context.labelMedium?.color?.withValues(
                          alpha: .4,
                        ),
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  height: 1.60,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Text(
                list[index].time,
                style: context.labelMedium?.copyWith(
                  color: list[index].isCurrent
                      ? context.labelMedium?.color
                      : context.labelMedium?.color?.withValues(
                          alpha: .4,
                        ),

                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  height: 1.60,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void viewTimes() {
    // return     Padding(
    //   padding: EdgeInsets.symmetric(
    //     vertical: 40,
    //     horizontal: context.screenWidth * 0.08,
    //   ),
    //   child: Column(
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     children: [
    //       Text(
    //         DateFormat(
    //           'hh:mm:ss a',
    //           currentLanguage.toString(),
    //         ).format(DateTime.now()),
    //         style: const TextStyle(
    //           fontSize: AppDimens.x2s,
    //           fontWeight: FontWeight.bold,
    //           color: AppColors.black,
    //         ),
    //       ),
    //
    //       Row(
    //         children: [
    //           Text(
    //             DateFormat(
    //               ' d MMMM yyyy ',
    //               currentLanguage.toString(),
    //             ).format(DateTime.now()),
    //             style: const TextStyle(
    //               fontSize: AppDimens.x7s,
    //               color: Colors.grey,
    //             ),
    //           ),
    //           const SizedBox(width: 5),
    //           const Text(
    //             'UTC/GMT +2 hours',
    //             style: TextStyle(
    //               fontSize: AppDimens.x7s,
    //               color: Colors.grey,
    //             ),
    //           ),
    //         ],
    //       ),
    //       const SizedBox(height: 10),
    //       Row(
    //         children: [
    //           Expanded(
    //             child: InkWell(
    //               onTap: () {
    //                 context
    //                     .read<AttendanceCubit>()
    //                     .setAttendenceLogic();
    //               },
    //               child: TimeContainer(
    //                 title: context.l10n.startDay,
    //                 textColor: Colors.black,
    //                 startTime: '',
    //                 endTime: '',
    //               ),
    //             ),
    //           ),
    //           const SizedBox(width: 15),
    //           Expanded(
    //             child: InkWell(
    //               onTap: () {
    //                 context
    //                     .read<AttendanceCubit>()
    //                     .setAttendenceLogic();
    //               },
    //               child: TimeContainer(
    //                 title: context.l10n.endDay,
    //                 startTime: '',
    //                 endTime: '',
    //                 textColor: Colors.black,
    //               ),
    //             ),
    //           ),
    //         ],
    //       ),
    //       const SizedBox(height: 10),
    //       if (attendanceData?.allowBreaks == 1)
    //         Row(
    //           children: [
    //             Expanded(
    //               child: InkWell(
    //                 onTap: () {
    //                   attendanceCubit.setBreaks();
    //                 },
    //                 child: TimeContainer(
    //                   title: context.l10n.startBreak,
    //                   textColor: Colors.black,
    //                   startTime: '',
    //                   endTime: '',
    //                 ),
    //               ),
    //             ),
    //             const SizedBox(width: 15),
    //             Expanded(
    //               child: InkWell(
    //                 onTap: () {
    //                   attendanceCubit.setBreaks();
    //                 },
    //                 child: TimeContainer(
    //                   title: context.l10n.endBreak,
    //                   startTime: '',
    //                   endTime: '',
    //                   textColor: Colors.black,
    //                 ),
    //               ),
    //             ),
    //           ],
    //         ),
    //     ],
    //   ),
    // );
  }
}
