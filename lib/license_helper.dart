import 'package:device_info_plus/device_info_plus.dart';

class LicenseHelper {
  static Future<String> getMachineId() async {
    final deviceInfo = DeviceInfoPlugin();
    final windowsInfo = await deviceInfo.windowsInfo;
    return "${windowsInfo.deviceId}_${windowsInfo.computerName}";
  }
}
