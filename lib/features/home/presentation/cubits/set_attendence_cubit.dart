import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hr_wazen/features/home/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/home/domain/use_cases/set_attendence_use_case.dart';
import 'package:hr_wazen/features/home/presentation/cubits/set_attendence_state.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:local_auth/local_auth.dart';

@injectable
class SetAttendenceCubit extends Cubit<SetAttendenceState> {
  SetAttendenceCubit(this._setAttendenceUseCase)
    : super(const SetAttendenceState.initial());

  final SetAttendenceUseCase _setAttendenceUseCase;
  final LocalAuthentication auth = LocalAuthentication();
  double? latitude;
  double? longitude;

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
}
