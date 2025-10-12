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
              error.message ?? ' some error occurred',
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
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 38,
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        clockData.formattedDate,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          color: Color(0xFF888888),
                          fontSize: 14,
                          fontFamily: 'Manrope',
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
                        style: const TextStyle(
                          color: Color(0xFF888888),
                          fontSize: 14,
                          fontFamily: 'Manrope',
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
                    ShiftData(
                      title: 'بدء الدوام',
                      time:
                          attendanceCubit.attendenceModelData?.timeA ??
                          "09:00 AM",
                    ),
                    ShiftData(
                      title: 'نهاية الدوام',
                      time:
                          attendanceCubit.attendenceModelData?.timeA ??
                          "09:00 AM",
                    ),
                    ShiftData(
                      title: 'بدء الإستراحة',
                      time:
                          attendanceCubit.attendenceModelData?.timeA ??
                          "09:00 AM",
                    ),
                    ShiftData(
                      title: 'نهاية الإستراحة',
                      time:
                          attendanceCubit.attendenceModelData?.timeA ??
                          "09:00 AM",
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
        return Container(
          padding: const EdgeInsetsGeometry.symmetric(
            horizontal: 10,
            vertical: 10,
          ),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(27),
            ),
            shadows: const [
              BoxShadow(
                color: Color(0x0A000000),
                blurRadius: 25,
                spreadRadius: 6,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                list[index].title,
                style: TextStyle(
                  color: list[index].isCurrent
                      ? Colors.black
                      : const Color(0xFFABABAB),
                  fontSize: 18,
                  fontFamily: '29LT Bukra',
                  fontWeight: FontWeight.w400,
                  height: 1.60,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Text(
                list[index].time,
                style: TextStyle(
                  color: list[index].isCurrent
                      ? const Color(0xFF888888)
                      : const Color(0xFFABABAB),
                  fontSize: 14,
                  fontFamily: 'Manrope',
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
