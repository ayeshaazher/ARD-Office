import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:device_info_plus/device_info_plus.dart';

class PermissionUtil {
  static Future<bool> check() async {
    late PermissionStatus storage;
    late PermissionStatus estorage;
    late PermissionStatus media;
    if (Platform.isAndroid) {
      // Only check for storage > Android 13
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      if (androidInfo.version.sdkInt >= 33) {
        estorage = await (Permission.manageExternalStorage).request();
        media = await (Permission.accessMediaLocation).request();
        if (estorage.isGranted && media.isGranted) {
          return true;
        }
      } else {
        storage = await (Permission.storage).request();
        if (storage.isGranted) {
          return true;
        }
      }
    }
    if (Platform.isIOS) {
      bool storage = await Permission.storage.status.isGranted;
      if (storage) {
        return true;
      } else {
        return false;
      }
    } else {
      return true;
    }
  }
}
