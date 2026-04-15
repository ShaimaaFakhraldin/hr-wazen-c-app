import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/attendance/data/models/attend_summary_model.dart';
import 'package:hr_wazen/features/attendance/data/models/clock_data.dart';
import 'package:hr_wazen/features/attendance/data/models/current_attendance_model.dart';
import 'package:hr_wazen/features/attendance/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/attendance/domain/use_cases/get_attend_summary_use_case.dart';
import 'package:hr_wazen/features/attendance/domain/use_cases/get_clock_data_use_case.dart';
import 'package:hr_wazen/features/attendance/domain/use_cases/get_current_attendence_use_case.dart';
import 'package:hr_wazen/features/attendance/domain/use_cases/set_attendence_use_case.dart';
import 'package:hr_wazen/features/attendance/domain/use_cases/set_break_use_case.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendence_state.dart';
import 'package:hr_wazen/features/login/data/models/login_model.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
// import 'package:local_auth/local_auth.dart';

@injectable
class AttendanceCubit extends Cubit<AttendanceState> {
  AttendanceCubit(
    this._setAttendenceUseCase,
    this._setBreakUseCase,
    this._getCurrentAttendenceUseCase,
    this._getAttendSummaryUseCase,
    this.localStorage,
    this.getClockDataUseCase,
  ) : super(const AttendanceState.initial());

  // ─────────────────────────────────────────────────────────────
  // 🔧 Dependencies
  // ─────────────────────────────────────────────────────────────
  final SetAttendenceUseCase _setAttendenceUseCase;
  final GetCurrentAttendenceUseCase _getCurrentAttendenceUseCase;
  final SetBreakUseCase _setBreakUseCase;
  final GetClockDataUseCase getClockDataUseCase;
  final GetAttendSummaryUseCase _getAttendSummaryUseCase;
  final LocalStorage localStorage;

  // final LocalAuthentication auth = LocalAuthentication();

  // ─────────────────────────────────────────────────────────────
  // 📍 Fields
  // ─────────────────────────────────────────────────────────────
  StreamSubscription<ClockData>? _clockSubscription;
  double? latitude;
  double? longitude;
  LatLng currentPosition = const LatLng(0, 0);
  CurrentAttendanceModel? attendanceModelData;
  AttendSummaryModel attendanceSummaryModel = const AttendSummaryModel(
    status: 'Not loaded',
  );
  DateTime selectedDate = DateTime.now();
  UserModel userModel = UserModel();

  // ─────────────────────────────────────────────────────────────
  // 🕒 Real-time Clock Stream
  // ─────────────────────────────────────────────────────────────
  Future<void> startClockStream(String currentLanguage) async {
    // Cancel any previous clock stream
    await _clockSubscription?.cancel();

    // Start listening to new clock stream
    _clockSubscription = getClockDataUseCase
        .streamClockData(currentLanguage)
        .listen(
          (clockData) {
            emit(AttendanceState.clockUpdated(clockData));
          },
          onError: (error) {
            emit(
              AttendanceState.error(AppExceptions(message: error.toString())),
            );
          },
        );
  }

  void stopClockStream() {
    _clockSubscription?.cancel();
  }

  // ─────────────────────────────────────────────────────────────
  // 📍 Location
  // ─────────────────────────────────────────────────────────────
  Future<void> getCurrentLocation() async {
    emit(const AttendanceState.currentLocationLoading());
    try {
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied ||
            permission == LocationPermission.deniedForever) {
          emit(
            AttendanceState.error(
              AppExceptions(message: 'Location permission denied'),
            ),
          );
          return;
        }
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      currentPosition = LatLng(position.latitude, position.longitude);
      emit(
        AttendanceState.successPosition(
          position: LatLng(position.latitude, position.longitude),
        ),
      );
      latitude = position.latitude;
      longitude = position.longitude;
    } catch (e) {
      emit(AttendanceState.error(AppExceptions(message: e.toString())));
    }
  }

  // ─────────────────────────────────────────────────────────────
  // 👇 Set Attendance (with Biometrics)
  // ─────────────────────────────────────────────────────────────
  Future<void> setAttendanceLogic() async {
    try {
      // Build form
      final now = DateTime.now();
      final form = SetAttendenceForm(
        date: DateFormat('yyyy-MM-dd').format(now),
        time: DateFormat('HH:mm:ss').format(now),
        deviceIp: await FlutterUdid.consistentUdid,
        longitude: longitude?.toString() ?? '',
        latitude: latitude?.toString() ?? '',
        lang: 'ar',
      );

      emit(const AttendanceState.loadingSetAttendanceLogic());

      final result = await _setAttendenceUseCase.execute(
        setAttendenceFormData: form,
      );

      result.fold(
        (failure) => emit(AttendanceState.errorSetAttendanceLogic(failure)),
        (response) => emit(
          AttendanceState.successSetAttendanceLogic(
            response.message ?? 'تم تسجيل بنجاح 🎉',
          ),
        ),
      );
      await getCurrentAttendance();
    } on PlatformException catch (e) {
      emit(
        AttendanceState.errorSetAttendanceLogic(
          AppExceptions(message: 'Error - ${e.message}'),
        ),
      );
    } catch (e) {
      emit(
        AttendanceState.errorSetAttendanceLogic(
          AppExceptions(message: e.toString()),
        ),
      );
    }
  }

  Future<void> setBreaks() async {
    try {
      final now = DateTime.now();
      final form = SetAttendenceForm(
        date: DateFormat('yyyy-MM-dd').format(now),
        time: DateFormat('HH:mm:ss').format(now),
        deviceIp: await FlutterUdid.consistentUdid,
        longitude: longitude?.toString() ?? '',
        latitude: latitude?.toString() ?? '',
        lang: 'ar',
      );

      emit(const AttendanceState.loadingBreak());
      final result = await _setBreakUseCase.execute(
        setAttendenceFormData: form,
      );

      result.fold(
        (failure) => emit(AttendanceState.errorBreak(failure)),
        (response) => emit(
          AttendanceState.successBreak(
            response.message ?? 'تم تسجيل الاستراحه بنجاح 🎉',
          ),
        ),
      );
      await getCurrentAttendance();
    } catch (e) {
      emit(AttendanceState.errorBreak(AppExceptions(message: e.toString())));
    }
  }

  // ─────────────────────────────────────────────────────────────
  // 📅 Current Attendance
  // ─────────────────────────────────────────────────────────────
  Future<void> getCurrentAttendance() async {
    final token = await localStorage.get(StorageKeys.token);
    if (token != null) {
      try {
        emit(const AttendanceState.loadingAttendence());
        final now = DateTime.now();
        final formattedDate = DateFormat('yyyy-MM-dd').format(now);
        final time =  '${now.hour}:${now.minute}:${now.second}';

        final result = await _getCurrentAttendenceUseCase.execute(
          date: formattedDate,
          time: time
        );

        result.fold(
          (failure) => emit(AttendanceState.error(failure)),
          (response) {
            attendanceModelData = response.data;
            emit(AttendanceState.successAttendence(attendanceModelData));
          },
        );
      } catch (e) {
        emit(AttendanceState.error(AppExceptions(message: e.toString())));
      }
    }
  }

  // ─────────────────────────────────────────────────────────────
  // 🧾 Attendance Summary
  // ─────────────────────────────────────────────────────────────
  Future<void> getAttendSummary(bool inStart, {DateTime? datetime}) async {
    final token = await localStorage.get(StorageKeys.token);
    if (token != null) {
      await _loadAttendSummary(inStart, datetime: datetime);
    } else {
      attendanceSummaryModel = const AttendSummaryModel(status: 'Not loaded');
      emit(AttendanceState.attendSummaryLoaded(attendanceSummaryModel));
    }
  }

  Future<void> _loadAttendSummary(bool inStart, {DateTime? datetime}) async {
    try {
      final now = DateTime.now();
      selectedDate = datetime ?? now;
      final formattedDate = DateFormat('yyyy-MM-dd').format(selectedDate);
      if (!inStart) emit(const AttendanceState.attendSummaryLoading());

      final result = await _getAttendSummaryUseCase.execute(formattedDate);

      result.fold(
        (failure) {
          attendanceSummaryModel = const AttendSummaryModel(status: 'error');
          emit(
            AttendanceState.attendSummaryError(failure, attendanceSummaryModel),
          );
        },
        (response) {
          if (response.data != null) {
            attendanceSummaryModel = response.data!.copyWith(status: 'Loaded');
            emit(AttendanceState.attendSummaryLoaded(attendanceSummaryModel));
          } else {
            attendanceSummaryModel = const AttendSummaryModel(status: 'error');
            emit(
              AttendanceState.attendSummaryError(
                AppExceptions(message: 'No data'),
                attendanceSummaryModel,
              ),
            );
          }
        },
      );
    } catch (e) {
      attendanceSummaryModel = const AttendSummaryModel(status: 'error');
      emit(
        AttendanceState.attendSummaryError(
          AppExceptions(message: e.toString()),
          attendanceSummaryModel,
        ),
      );
    }
  }

  // ─────────────────────────────────────────────────────────────
  // 👤 Current User
  // ─────────────────────────────────────────────────────────────
  // attendance_cubit.dart
  Future<void> loadCurrentUserModel() async {
    debugPrint("🟡 Attempting to load user model...");

    try {
      final userJson = await localStorage.get(StorageKeys.currentUser);

      if (userJson == null || userJson.isEmpty) {
        debugPrint("❌ No user data found in storage!");
        return;
      }

      debugPrint("🟢 Raw JSON found: $userJson");

      final Map<String, dynamic> userMap = jsonDecode(userJson) as Map<String, dynamic>;
      final userData = UserModel.fromJson(userMap);

      this.userModel = userData;

      // We emit the state to force the AppBar to rebuild
      emit(AttendanceState.loadUserModel(userData));

      debugPrint("✅ Header Updated for: ${userData.nameEn}");
    } catch (e) {
      debugPrint("🔴 Error in loadCurrentUserModel: $e");
    }
  }
  // ─────────────────────────────────────────────────────────────
  // 🧹 Cleanup
  void reset() {

    userModel = UserModel();

    emit(const AttendanceState.initial());
    debugPrint(" AttendanceCubit: User data cleared.");
  }
  // ─────────────────────────────────────────────────────────────
  @override
  Future<void> close() {
    _clockSubscription?.cancel();
    return super.close();
  }
}
