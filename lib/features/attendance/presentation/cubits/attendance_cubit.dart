import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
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
import 'package:local_auth/local_auth.dart';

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
  final LocalAuthentication auth = LocalAuthentication();

  // ─────────────────────────────────────────────────────────────
  // 📍 Fields
  // ─────────────────────────────────────────────────────────────
  StreamSubscription<ClockData>? _clockSubscription;
  double? latitude;
  double? longitude;
  CurrentAttendanceModel? attendenceModelData;
  AttendSummaryModel attendanceSummaryModel = const AttendSummaryModel(
    status: 'Not loaded',
  );
  late UserModel userModel;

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
    emit(const AttendanceState.loading());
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
  Future<void> setAttendenceLogic() async {
    try {
      final isSupported = await auth.isDeviceSupported();
      if (!isSupported) {
        emit(
          AttendanceState.error(
            AppExceptions(message: 'Device not supported for biometrics'),
          ),
        );
        return;
      }

      final canCheckBiometrics = await auth.canCheckBiometrics;
      if (!canCheckBiometrics) {
        emit(
          AttendanceState.error(
            AppExceptions(message: 'Biometrics not available'),
          ),
        );
        return;
      }

      final authenticated = await auth.authenticate(
        localizedReason: 'Authenticate to confirm starting your workday',
        options: const AuthenticationOptions(stickyAuth: true),
      );

      if (!authenticated) {
        emit(
          AttendanceState.error(
            AppExceptions(message: 'Authentication failed'),
          ),
        );
        return;
      }

      // Build form
      final now = DateTime.now();
      final form = SetAttendenceForm(
        date: DateFormat('yyyy-MM-dd').format(now),
        time: DateFormat('hh:mm:ss').format(now),
        deviceIp: await FlutterUdid.consistentUdid,
        longitude: longitude?.toString() ?? '',
        latitude: latitude?.toString() ?? '',
        lang: 'ar',
      );

      emit(const AttendanceState.loadingBiometric());

      final result = await _setAttendenceUseCase.execute(
        setAttendenceFormData: form,
      );

      result.fold(
        (failure) => emit(AttendanceState.error(failure)),
        (response) => emit(
          AttendanceState.success(
            response.message ?? 'تم تسجيل الحضور بنجاح 🎉',
          ),
        ),
      );
    } on PlatformException catch (e) {
      emit(
        AttendanceState.error(AppExceptions(message: 'Error - ${e.message}')),
      );
    } catch (e) {
      emit(AttendanceState.error(AppExceptions(message: e.toString())));
    }
  }

  // ─────────────────────────────────────────────────────────────
  // ☕ Break
  // ─────────────────────────────────────────────────────────────
  Future<void> setBreaks() async {
    try {
      final now = DateTime.now();
      final form = SetAttendenceForm(
        date: DateFormat('yyyy-MM-dd').format(now),
        time: DateFormat('hh:mm:ss').format(now),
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
        (failure) => emit(AttendanceState.error(failure)),
        (response) => emit(
          AttendanceState.success(
            response.message ?? 'تم تسجيل الاستراحه بنجاح 🎉',
          ),
        ),
      );
    } catch (e) {
      emit(AttendanceState.error(AppExceptions(message: e.toString())));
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

        final result = await _getCurrentAttendenceUseCase.execute(
          date: formattedDate,
        );

        result.fold(
          (failure) => emit(AttendanceState.error(failure)),
          (response) {
            attendenceModelData = response.data;
            emit(AttendanceState.successAttendence(attendenceModelData));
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
      final formattedDate = DateFormat('yyyy-MM-dd').format(datetime ?? now);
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
  Future<void> loadCurrentUserModel() async {
    final jsonString = await localStorage.get(StorageKeys.currentUser);
    if (jsonString != null) {
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      userModel = UserModel.fromJson(jsonMap);
    } else {
      userModel = UserModel.fromJson({});
    }
    emit(AttendanceState.loadUserModel(userModel));
  }

  // ─────────────────────────────────────────────────────────────
  // 🧹 Cleanup
  // ─────────────────────────────────────────────────────────────
  @override
  Future<void> close() {
    _clockSubscription?.cancel();
    return super.close();
  }
}
