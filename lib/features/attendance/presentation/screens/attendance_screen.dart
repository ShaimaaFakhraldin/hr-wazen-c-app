// 🔥 Refactored Attendance Screen - DRY Version
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/ext/snack_bar_ext.dart';
import 'package:hr_wazen/features/timeline/data/models/check_password_request.dart';
import 'package:hr_wazen/features/attendance/data/models/clock_data.dart';
import 'package:hr_wazen/features/attendance/data/models/current_attendance_model.dart';
import 'package:hr_wazen/features/attendance/data/models/shift_data.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendence_state.dart';
import 'package:hr_wazen/features/language/presentation/cubit/language_cubit.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/biometric/biometric_cubit.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/biometric/biometric_state.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
import 'package:hr_wazen/shared/dialogs/dialog_loading.dart';
import 'package:hr_wazen/shared/dialogs/helper_dialog.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:hr_wazen/shared/project/tab_section_widget.dart';
import 'package:lottie/lottie.dart' hide Marker;

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen>
    with SingleTickerProviderStateMixin {
  GoogleMapController? mapController;
  late final TabController _tabController;
  late AttendanceCubit attendanceCubit;
  late Locale currentLanguage;
  Future<void> Function()? _pendingFunction;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    attendanceCubit = context.read<AttendanceCubit>();
    currentLanguage = context.read<LanguageCubit>().appLanguage;
    attendanceCubit
      ..getCurrentLocation()
      ..getCurrentAttendance();
    context.read<BiometricCubit>().checkBiometricEnabled();
    Future.microtask(() {
      attendanceCubit.startClockStream(currentLanguage.languageCode);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    attendanceCubit.stopClockStream();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BiometricCubit, BiometricState>(
        listener: (context, state) {
          state.whenOrNull(

            authenticateSuccess: (
                bool isSuccess,
                Future<void> Function() function,
                ) async {
              await function();
            },

            successCheckPassword: (
                String message,
                Future<void> Function() function,
                ) async {
              context.successToast(message: message);
              await function();
            },

            errorNotEnableFromDevice: () {
              _showPasswordDialog(context, _pendingFunction);
            },

            errorNotEnableFromSetting: () {
              _showPasswordDialog(context, _pendingFunction);
            },

            errorBiometricAuth: (_) {
              context.errorToast(message: 'فشل التحقق بالبصمة');
            },

            errorInvalid: () {
              context.errorToast(message: 'بيانات غير صحيحة');
            },
          );
        },
      builder: (context, state) {
        return Column(
          children: [
            _buildMapSection(),
            Expanded(child: _buildViewTimes()),
          ],
        );
      },
    );
  }

  void _showPasswordDialog(
      BuildContext context,
      Future<void> Function()? function,
      ) {
    if (function == null) return;

    HelperDialog.showPasswordDialog(
      context,
      onSubmit: (password) async {
        await context.read<BiometricCubit>().loginWithPassword(
          password: CheckPasswordRequest(password: password),
          function: function,
        );
      },
    );
  }


  // ============================================================
  Widget _buildMapSection() {
    return BlocConsumer<AttendanceCubit, AttendanceState>(
      listener: (context, state) {
        state.whenOrNull(
          successPosition: (pos) {
            mapController?.animateCamera(CameraUpdate.newLatLng(pos));
          },
          success: (msg) {
            context.showSnackBarSuccess(msg);
            Navigator.pop(context);
          },

          error: (err) {
            context.showSnackBarError(
              err.message ?? context.l10n.someErrorOccurred,
            );
          },
        );
      },
      buildWhen: (prev, curr) => curr.maybeWhen(
        successPosition: (_) => true,
        currentLocationLoading: () => true,
        error: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        final loading = state.maybeWhen(
          currentLocationLoading: () => true,
          orElse: () => false,
        );
        final location = state.maybeWhen(
          successPosition: (pos) => pos,
          orElse: () => const LatLng(0, -0),
        );

        return SizedBox(
          height: 250,
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppDimens.f3XL),
            ),
            child: Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: location,
                    zoom: 14,
                  ),
                  markers: {
                    Marker(
                      markerId: const MarkerId('current_location'),
                      position: location,
                    ),
                  },
                  onMapCreated: (controller) => mapController = controller,
                  myLocationButtonEnabled: false,
                ),
                if (loading) const Center(child: CircularProgressIndicator()),
                Positioned(
                  top: 10,
                  right: 10,
                  child: PrimaryButton(
                    width: 85,
                    height: 50,
                    onPressed: () async {
                      await attendanceCubit.getCurrentLocation();
                      await attendanceCubit.getCurrentAttendance();
                    },
                    text: 'Reload',
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ============================================================
  Widget _buildViewTimes() {
    return BlocConsumer<AttendanceCubit, AttendanceState>(
      listener: (context, state) {
        state.whenOrNull(
          loadingBreak: () {
            DialogLoading.showLoading(context: context);
          },
          loadingSetAttendanceLogic: () {
            DialogLoading.showLoading(context: context);
          },
          successSetAttendanceLogic: (msg) {
            DialogLoading.hideLoading();
            context.successToast(message: msg);
          },
          successBreak: (msg) {
            DialogLoading.hideLoading();
            context.successToast(message: msg);
          },
          errorSetAttendanceLogic: (err) {
            DialogLoading.hideLoading();
            context.errorToast(
              message: err.message ?? context.l10n.someErrorOccurred,
            );
          },
          errorBreak: (err) {
            DialogLoading.hideLoading();
            context.errorToast(
              message: err.message ?? context.l10n.someErrorOccurred,
            );
          },
        );
      },
      buildWhen: (prev, curr) => curr.maybeWhen(
        clockUpdated: (_) => true,
        loadingSetAttendanceLogic: () => true,
        error: (_) => true,
        success: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        final clockData = state.maybeWhen(
          clockUpdated: (data) => data,
          orElse: () => attendanceCubit.getClockDataUseCase.getCurrentClockData(
            currentLanguage.languageCode,
          ),
        );

        return Column(
          children: [
            _buildClockHeader(clockData),
            Expanded(
              flex: 3,
              child: TabSectionWidget(
                tabController: _tabController,
                borderRadius: 12,
                tabsNames: const [
                  'فترة أولي',
                  'فترة ثانية',
                  'دوام إضافي',
                ],
                firstTabSection: _buildGrid(
                  _buildTabShifts(TabType.first),
                ),
                secondTabSection: _buildGrid(
                  _buildTabShifts(TabType.second),
                ),
                thirdTabSection: _buildGrid(
                  _buildTabShifts(TabType.overtime),
                ),
                onTabbedChanged: (_) => setState(() {}),
              ),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // Generic Tab Builder
  // ============================================================
  List<ShiftData> _buildTabShifts(TabType type) {
    final model =
        attendanceCubit.attendanceModelData ?? const CurrentAttendanceModel();
    String? startA;
    String? endA;
    String? startB;
    String? endB;
    String? startD;
    String? endD;
    String? startC;
    String? endC;
    late List<BreaksPeriodModel> breaksList;
    final breaks=model.allowBreaks;
    switch (type) {
      case TabType.first:
        startA = model.startTimeA;
        endA = model.endTimeA;
        startB = model.startTimeB;
        endB = model.endTimeB;
        breaksList = model.breaksFirstPeriod;
      case TabType.second:
        startC = model.startTimeC;
        endC = model.endTimeC;
        startD = model.startTimeD;
        endD = model.endTimeD;
        breaksList = model.breaksSecondPeriod;
      case TabType.overtime:
        startA = model.startOvertime;
        endA = model.endOvertime;
        breaksList = [];
    }

    // current time as HH:mm:ss
    final now = TimeOfDay.now();

    bool checkIsCurrent(String? timeStr) {
      if (timeStr == null) return false;
      final parts = timeStr.split(':');
      if (parts.length < 2) return false;
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      return now.hour == hour && now.minute == minute;
    }

    bool checkEndAfterNow(String? endStr) {
      if (endStr == null) return false;
      final parts = endStr.split(':');
      if (parts.length < 2) return false;
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      final endTime = TimeOfDay(hour: hour, minute: minute);
      return (now.hour < endTime.hour) ||
          (now.hour == endTime.hour && now.minute <= endTime.minute);
    }
    final list = <ShiftData>[];

    if(type==TabType.first)
    {
     list.addAll([
           ShiftData(

             title: 'بدء الدوام',
             time: model.timeA ?? '--:--',
             isCurrent: model.isCurrent(startA) && checkEndAfterNow(endA),
             function: attendanceCubit.setAttendanceLogic,
           ),
           ShiftData(
             title: 'نهاية الدوام',
             time: model.timeB ?? '--:--',
             isCurrent: model.isCurrent(startB) && checkEndAfterNow(endB),
             function: attendanceCubit.setAttendanceLogic,
           ),
         ]
     );
    }
    else if (type == TabType.second) {
      list.addAll([
        ShiftData(
          title: 'بدء الدوام',
          time: model.timeC ?? '--:--',
          isCurrent: model.isCurrent(startC) && checkEndAfterNow(endC),
          function: attendanceCubit.setAttendanceLogic,
        ),
        ShiftData(
          title: 'نهاية الدوام',
          time: model.timeD ?? '--:--',
          isCurrent: model.isCurrent(startD) && checkEndAfterNow(endD),
          function: attendanceCubit.setAttendanceLogic,
        ),
      ]);
    } else if (type == TabType.overtime) {
      list.addAll([
        ShiftData(
          title: 'بدء الدوام الإضافي',
          time: startA ?? '--:--',
          isCurrent: model.isCurrent(startA) && checkEndAfterNow(endA),
          function: attendanceCubit.setAttendanceLogic,
        ),
        ShiftData(
          title: 'نهاية الدوام الإضافي',
          time: endA ?? '--:--',
          isCurrent: model.isCurrent(endA) && checkEndAfterNow(endA),
          function: attendanceCubit.setAttendanceLogic,
        ),
      ]);
    }


    // Add dynamic breaks
    if (breaksList.isNotEmpty) {
      list.addAll(
        breaksList
            .asMap()
            .entries
            .map((entry) {
              final i = entry.key + 1;
              final b = entry.value;
              return [
                ShiftData(
                  title: '#$i بدء الإستراحة',
                  time: b.start ?? '--:--',
                  isCurrent:
                      (model.isCurrent(startA)) &&
                      (b.end == null || b.end!.isEmpty) &&
                      b.start == null,
                  function: attendanceCubit.setBreaks,
                ),
                ShiftData(
                  title: '#$i نهاية الإستراحة',
                  time: b.end ?? '--:--',
                  isCurrent:
                      // model.isCurrent(endA) &&
                      // checkEndAfterNow(endB) &&
                      (b.start != null || b.start!.isNotEmpty) &&
                      b.end == '' ,
                  function: attendanceCubit.setBreaks,
                ),
              ];
            })
            .expand((x) => x),
      );
    }


    // Always add dummy breaks at end for first & second tabs
    if (type != TabType.overtime) {
      list.addAll([
        ShiftData(
          title: 'بدء الإستراحة',
          time: '--:--',
          isCurrent: breaks==1,
          function: attendanceCubit.setBreaks,
        ),
        ShiftData(
          title: 'نهاية الإستراحة',
          time: '--:--',
          isCurrent: breaks==1,
          function: attendanceCubit.setBreaks,
        ),
      ]);
    }

    return list;
  }

  // ============================================================
  Widget _buildClockHeader(ClockData clockData) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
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
                style: context.labelMedium?.copyWith(
                  color: context.labelMedium?.color?.withAlpha(120),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                clockData.utcOffset,
                style: context.labelMedium?.copyWith(
                  color: context.labelMedium?.color?.withAlpha(120),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(List<ShiftData> list) {
    final biometricCubit = context.read<BiometricCubit>();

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
        final item = list[index];
        return InkWell(
          onTap: item.isCurrent
              ? () async {
            _pendingFunction = item.function;

            await biometricCubit.loginWithBiometrics(
              cancelTitle: context.l10n.cancel,
              title: 'wazen',
              useYourBiometricCredentials: 'useYourBiometricCredentials',
              function: item.function,
            );
          }
              : () {
            context.errorToast(message: 'Need to select current period');
          },
          child: MainCardWidget(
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
                    fontSize: 16,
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
          ),
        );
      },
    );
  }
}

// ============================================================
// Tab Type Enum
// ============================================================
enum TabType { first, second, overtime }
