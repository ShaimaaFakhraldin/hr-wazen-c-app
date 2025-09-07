import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:hr_wazen/core/data/models/device_information.dart';
import 'package:hr_wazen/core/ext/string_ext.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class DeviceInfoService {
  DeviceInfoService(this.deviceInfoPlugin);

  final DeviceInfoPlugin deviceInfoPlugin;

  Future<DeviceInformation> getDeviceInfo() async {
    if (Platform.isAndroid) {
      final androidInfo = await deviceInfoPlugin.androidInfo;
      return DeviceInformation(
        uniqueDeviceId: androidInfo.id.toHashUtF8(),
        deviceModel: androidInfo.model,
        osVersion: androidInfo.version.sdkInt.toString(),
        osName: androidInfo.manufacturer,
      );
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfoPlugin.iosInfo;
      return DeviceInformation(
        uniqueDeviceId:
            iosInfo.identifierForVendor?.toHashUtF8() ?? ''.toHashUtF8(),
        deviceModel: iosInfo.model,
        osVersion: iosInfo.systemVersion,
        osName: iosInfo.systemName,
      );
    } else {
      return DeviceInformation.empty();
    }
  }
}
