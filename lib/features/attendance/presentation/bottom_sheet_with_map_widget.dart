import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/ext/snack_bar_ext.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendence_state.dart';
import 'package:hr_wazen/features/dashboard/presentation/widgets/time_widget.dart';

import 'package:hr_wazen/features/language/presentation/cubit/language_cubit.dart';
import 'package:intl/intl.dart';

class BottomSheetWithMapScreen extends StatefulWidget {
  const BottomSheetWithMapScreen({super.key});

  @override
  State<BottomSheetWithMapScreen> createState() => _BottomSheetWithMapState();
}

class _BottomSheetWithMapState extends State<BottomSheetWithMapScreen> {
  LatLng? _currentPosition;
  LocalStorage? localStorage;
  GoogleMapController? mapController;
  dynamic currentLanguage;

  @override
  void initState() {
    super.initState();
    currentLanguage = context.read<LanguageCubit>().appLanguage;
    context.read<AttendanceCubit>().getCurrentAttendence();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.71,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimens.f3XL),
        ),
      ),
      child: BlocConsumer<AttendanceCubit, AttendanceState>(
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
          return state.maybeWhen(
            loading: () => Center(
              child: CircularProgressIndicator(color: context.primary),
            ),
            loadingBiometric: () => Center(
              child: CircularProgressIndicator(color: context.primary),
            ),
            loadingBreak: () => Center(
              child: CircularProgressIndicator(color: context.primary),
            ),
            successPosition: (position) {
              _currentPosition = position;
              final attendenceData = context
                  .read<AttendanceCubit>()
                  .attendenceModelData;
              return Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(AppDimens.f3XL),
                      ),
                      child: GoogleMap(
                        initialCameraPosition: CameraPosition(
                          target: _currentPosition!,
                          zoom: 14,
                        ),
                        markers: {
                          Marker(
                            markerId: const MarkerId('current_location'),
                            position: _currentPosition!,
                          ),
                        },
                        onMapCreated: (controller) {
                          mapController = controller;
                        },
                        myLocationButtonEnabled: false,
                      ),
                    ),
                  ),
                  // Clock & date
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 40,
                      horizontal: context.screenWidth * 0.08,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DateFormat(
                            'hh:mm:ss a',
                            currentLanguage.toString(),
                          ).format(DateTime.now()),
                          style: const TextStyle(
                            fontSize: AppDimens.x2s,
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          ),
                        ),

                        Row(
                          children: [
                            Text(
                              DateFormat(
                                ' d MMMM yyyy ',
                                currentLanguage.toString(),
                              ).format(DateTime.now()),
                              style: const TextStyle(
                                fontSize: AppDimens.x7s,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(width: 5),
                            const Text(
                              'UTC/GMT +2 hours',
                              style: TextStyle(
                                fontSize: AppDimens.x7s,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  context
                                      .read<AttendanceCubit>()
                                      .setAttendenceLogic();
                                },
                                child: TimeContainer(
                                  title: context.l10n.startDay,
                                  textColor: Colors.black,
                                  startTime: '',
                                  endTime: '',
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  context
                                      .read<AttendanceCubit>()
                                      .setAttendenceLogic();
                                },
                                child: TimeContainer(
                                  title: context.l10n.endDay,
                                  startTime: '',
                                  endTime: '',
                                  textColor: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        if (attendenceData?.allowBreaks == 1)
                          Row(
                            children: [
                              Expanded(
                                child: InkWell(
                                  onTap: () {
                                    context.read<AttendanceCubit>().setBreaks();
                                  },
                                  child: TimeContainer(
                                    title: context.l10n.startBreak,
                                    textColor: Colors.black,
                                    startTime: '',
                                    endTime: '',
                                  ),
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: InkWell(
                                  onTap: () {
                                    context.read<AttendanceCubit>().setBreaks();
                                  },
                                  child: TimeContainer(
                                    title: context.l10n.endBreak,
                                    startTime: '',
                                    endTime: '',
                                    textColor: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),

                  // Actions
                ],
              );
            },
            orElse: SizedBox.new,
          );
        },
      ),
    );
  }
}
