import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hr_wazen/features/home/data/models/get_current_attendence_model.dart';
import 'package:hr_wazen/features/home/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/home/domain/use_cases/get_current_attendence_use_case.dart';
import 'package:hr_wazen/features/home/domain/use_cases/set_attendence_use_case.dart';
import 'package:hr_wazen/features/home/domain/use_cases/set_break_use_case.dart';
import 'package:hr_wazen/features/home/presentation/cubits/set_attendence_state.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:local_auth/local_auth.dart';

@injectable
class SetAttendenceCubit extends Cubit<SetAttendenceState> {
  SetAttendenceCubit(
    this._setAttendenceUseCase,
    this._setBreakUseCase,
    this._getCurrentAttendenceUseCase,
  ) : super(const SetAttendenceState.initial());

  final SetAttendenceUseCase _setAttendenceUseCase;
  final GetCurrentAttendenceUseCase _getCurrentAttendenceUseCase;
  final SetBreakUseCase _setBreakUseCase;
  final LocalAuthentication auth = LocalAuthentication();
  double? latitude;
  double? longitude;
  GetCurrentAttendenceModelData? attendenceModelData;

  Future<void> getCurrentLocation() async {
    emit(const SetAttendenceState.loading());
    try {
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied ||
            permission == LocationPermission.deniedForever) {
          emit(const SetAttendenceState.error('Location permission denied'));
          return;
        }
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      emit(
        SetAttendenceState.successPosition(
          position: LatLng(position.latitude, position.longitude),
        ),
      );
    //  await getCurrentAttendence();
      latitude = position.latitude;
      longitude = position.longitude;
    } catch (e) {
      emit(SetAttendenceState.error(e.toString()));
    }
  }

  Future<void> setAttendenceLogic() async {
    try {
      final isSupported = await auth.isDeviceSupported();
      if (!isSupported) {
        emit(
          const SetAttendenceState.error('Device not supported for biometrics'),
        );
        return;
      }
      final canCheckBiometrics = await auth.canCheckBiometrics;
      if (!canCheckBiometrics) {
        emit(const SetAttendenceState.error('Biometrics not available'));
        return;
      }
      final authenticated = await auth.authenticate(
        localizedReason: 'Authenticate to confirm starting your workday',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );

      if (!authenticated) {
        emit(const SetAttendenceState.error('Authentication failed'));
        return;
      }
      // build form
      final now = DateTime.now();
      final formattedDate = DateFormat('yyyy-MM-dd').format(now);
      final formattedTime = DateFormat('hh:mm:ss').format(now);

      final form = SetAttendenceForm(
        date: formattedDate,
        time: formattedTime,
        deviceIp: await FlutterUdid.consistentUdid,
        longitude: longitude?.toString() ?? '',
        latitude: latitude?.toString() ?? '',
        lang: 'ar',
      );

      emit(const SetAttendenceState.loadingBiometric());
      final result = await _setAttendenceUseCase.execute(
        setAttendenceFormData: form,
      );

      result.fold(
        (failure) => emit(
          SetAttendenceState.error(
            failure.message ?? 'Unexpected error occurred',
          ),
        ),
        (response) => emit(
          SetAttendenceState.success(
            response.message ?? 'تم تسجيل الحضور بنجاح 🎉',
          ),
        ),
      );
    } on PlatformException catch (e) {
      emit(SetAttendenceState.error('Error - ${e.message}'));
    } catch (e) {
      emit(SetAttendenceState.error(e.toString()));
    }
  }

  Future<void> setBreaks() async {
    try {
      final now = DateTime.now();
      final formattedDate = DateFormat('yyyy-MM-dd').format(now);
      final formattedTime = DateFormat('hh:mm:ss').format(now);

      final form = SetAttendenceForm(
        date: formattedDate,
        time: formattedTime,
        deviceIp: await FlutterUdid.consistentUdid,
        longitude: longitude?.toString() ?? '',
        latitude: latitude?.toString() ?? '',
        lang: 'ar',
      );

      emit(const SetAttendenceState.loadingBreak());
      final result = await _setBreakUseCase.execute(
        setAttendenceFormData: form,
      );

      result.fold(
        (failure) => emit(
          SetAttendenceState.error(
            failure.message ?? 'Unexpected error occurred',
          ),
        ),
        (response) => emit(
          SetAttendenceState.success(
            response.message ?? 'تم تسجيل الاستراحه بنجاح 🎉',
          ),
        ),
      );
    } on PlatformException catch (e) {
      emit(SetAttendenceState.error('Error - ${e.message}'));
    } catch (e) {
      emit(SetAttendenceState.error(e.toString()));
    }
  }

  Future<void> getCurrentAttendence() async {
    try {
      final now = DateTime.now();
      final formattedDate = DateFormat('yyyy-MM-dd').format(now);

      emit(const SetAttendenceState.loadingAttendence());
      final result = await _getCurrentAttendenceUseCase.execute(
        date: formattedDate,
      );

      result.fold(
        (failure) => emit(
          SetAttendenceState.error(
            failure.message ?? 'Unexpected error occurred',
          ),
        ),
        (response){ emit(
            SetAttendenceState.successAttendence(response.data ?? GetCurrentAttendenceModelData()), );
          attendenceModelData=response.data;
        }
      );
    } catch (e) {
      emit(SetAttendenceState.error(e.toString()));
    }
  }
  // void addBreak({required bool isFirstPeriod}) {
  //   state.maybeWhen(
  //     breaksLoaded: (first, second) {
  //       final updatedFirst = List<Map<String, String>>.from(first);
  //       final updatedSecond = List<Map<String, String>>.from(second);
  //
  //       if (isFirstPeriod) {
  //         updatedFirst.add({"start": "--:--", "end": "--:--"});
  //       } else {
  //         updatedSecond.add({"start": "--:--", "end": "--:--"});
  //       }
  //
  //       emit(SetAttendenceState.breaksLoaded(
  //         breaksFirstPeriod: updatedFirst,
  //         breaksSecondPeriod: updatedSecond,
  //       ));
  //     },
  //     orElse: () {},
  //   );
  // }
}
