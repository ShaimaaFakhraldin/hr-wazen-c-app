import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/ext/snack_bar_ext.dart';
import 'package:hr_wazen/core/services/location_service.dart';
import 'package:hr_wazen/features/home/data/models/get_current_attendence_model.dart';
import 'package:hr_wazen/features/home/presentation/cubits/set_attendence_cubit.dart';
import 'package:hr_wazen/features/home/presentation/cubits/set_attendence_state.dart';
import 'package:hr_wazen/features/home/presentation/widgets/time_widget.dart';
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
              //Navigator.pop(context);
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
            loadingAttendence:() => const Center(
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
                                  textColor: Colors.black,
                                  startTime:context.read<SetAttendenceCubit>().attendenceModelData!.timeB!,
                                  endTime: '',
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  context
                                      .read<SetAttendenceCubit>()
                                      .setAttendenceLogic();
                                },
                                child: TimeContainer(
                                  title: context.l10n.endDay,
                                  startTime: context.read<SetAttendenceCubit>().attendenceModelData!.timeB!,
                                  endTime: '',
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: InkWell(
                        //         onTap: (){
                        //           context
                        //               .read<SetAttendenceCubit>()
                        //               .setBreaks();
                        //         },
                        //         child: TimeContainer(
                        //           title: 'Break',
                        //           startTime: '', endTime: '',
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        // BlocBuilder<SetAttendenceCubit, SetAttendenceState>(
                        //   builder: (context, state) {
                        //     return state.maybeWhen(
                        //       breaksLoaded: (data) => Row(
                        //         crossAxisAlignment: CrossAxisAlignment.start,
                        //         children: [
                        //           _buildBreaksSection(
                        //             context,
                        //             'First Period Breaks',
                        //             data?.breaksFirstPeriod ?? [],
                        //             isFirstPeriod: true,
                        //           ),
                        //           const SizedBox(height: 20),
                        //           _buildBreaksSection(
                        //             context,
                        //             'Second Period Breaks',
                        //             data?.breaksSecondPeriod ?? [],
                        //             isFirstPeriod: false,
                        //           ),
                        //         ],
                        //       ),
                        //       orElse: () => const SizedBox(),
                        //     );
                        //   },
                        // ),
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

  Widget _buildBreaksSection(
    BuildContext context,
    String title,
    List<BreakPeriod>? breaks, {
    required bool isFirstPeriod,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        for (int i = 0; i < breaks!.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              onTap: () {
                if (i == breaks.length - 1) {
                  // context
                  //     .read<SetAttendenceCubit>()
                  //     .addBreak(isFirstPeriod: isFirstPeriod);
                }
              },
              child: TimeContainer(
                title: 'Break ${i + 1}',
                startTime: (breaks[i].start?.isEmpty ?? true)
                    ? '--:--'
                    : breaks[i].start!,
                endTime: (breaks[i].end?.isEmpty ?? true)
                    ? '--:--'
                    : breaks[i].end!,
                textColor: Colors.black,
              ),
            ),
          ),
      ],
    );
  }
}
