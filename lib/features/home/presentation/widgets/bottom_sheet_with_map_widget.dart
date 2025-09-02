import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/ext/snack_bar_ext.dart';
import 'package:hr_wazen/core/services/location_service.dart';
import 'package:hr_wazen/features/home/presentation/cubits/set_attendence_cubit.dart';
import 'package:hr_wazen/features/home/presentation/cubits/set_attendence_state.dart';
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
    context.read<SetAttendenceCubit>().getCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.71,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimens.radiusXXL),
        ),
      ),
      child: BlocConsumer<SetAttendenceCubit, SetAttendenceState>(
        listener: (context, state) {
          state.whenOrNull(
            success: (message) {
              context.showSnackBarSuccess(message);
              Navigator.pop(context);
            },
            error: (message) {
              context.showSnackBarError(message);
              Navigator.pop(context);
            },
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
            loadingBiometric: () => const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
            successPosition: (position) {
              _currentPosition = position;
              return Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(AppDimens.radiusXXL),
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
                                      .read<SetAttendenceCubit>()
                                      .setAttendenceLogic();
                                },
                                child: TimeContainer(
                                  title: context.l10n.startDay,
                                  time: '--:--',
                                  textColor: Colors.black,
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: TimeContainer(
                                title: context.l10n.endDay,
                                time: '--:--',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: TimeContainer(
                                title: context.l10n.startBreak,
                                time: '--:--',
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: TimeContainer(
                                title: context.l10n.endBreak,
                                time: '--:--',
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
            orElse: () => SizedBox(),
          );
        },
      ),
    );
  }
}

class TimeContainer extends StatelessWidget {
  const TimeContainer({
    required this.title,
    required this.time,
    super.key,
    this.textColor,
  });
  final String title;
  final String time;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.38,
      height: 80,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: AppBorders.borderRadiusXl,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 25,
            spreadRadius: 6,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: AppDimens.x8s,
              color: textColor ?? AppColors.lightGrayColor,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            time,
            style: const TextStyle(
              fontSize: AppDimens.x3s,
              color: AppColors.lightGrayColor,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
