import 'dart:io';

class DeviceInformation {
  DeviceInformation({
    required this.uniqueDeviceId,
    required this.deviceModel,
    required this.osVersion,
    required this.osName,
  });

  factory DeviceInformation.empty() => DeviceInformation(
        uniqueDeviceId: '',
        deviceModel: 'Unknown',
        osVersion: 'Unknown',
        osName: Platform.operatingSystem,
      );
  final String uniqueDeviceId;
  final String deviceModel;
  final String osVersion;
  final String osName;
}
