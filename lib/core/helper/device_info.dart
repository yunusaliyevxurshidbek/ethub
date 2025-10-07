import 'dart:io';
import 'package:android_id/android_id.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:uuid/uuid.dart';
import '../utils/my_shared_preferences.dart';


class DeviceMeta {
  final String deviceId;
  final String deviceName;
  final String deviceOs;
  final String appVersion;
  final String deviceType;

  DeviceMeta({
    required this.deviceId,
    required this.deviceName,
    required this.deviceOs,
    required this.appVersion,
    required this.deviceType,
  });

  Map<String, dynamic> toJson() {
    return {
      "device_id": deviceId,
      "name": deviceName,
      "os": deviceOs,
      "app_version": appVersion,
      "device_type": deviceType,
    };
  }
}

Future<String> _getOrCreateDeviceUuid() async {
  const key = 'device_uuid';
  final existing = MySharedPreferences.getString(key);
  if (existing != null && existing.isNotEmpty) return existing;

  final newId = const Uuid().v4();
  await MySharedPreferences.setString(key, newId);
  return newId;
}

String getDeviceType() {
  if (Platform.isAndroid) return "android";
  if (Platform.isIOS) return "ios";
  return "web";
}

Future<DeviceMeta> getDeviceMeta() async {
  final deviceInfo = DeviceInfoPlugin();
  final packageInfo = await PackageInfo.fromPlatform();

  String deviceId = '';
  String deviceName = 'Unknown Device';
  String deviceOs = Platform.operatingSystem;

  if (Platform.isAndroid) {
    final info = await deviceInfo.androidInfo;

    String? androidId;
    try {
      const _androidIdPlugin = AndroidId();
      androidId = await _androidIdPlugin.getId();
    } catch (_) {
      androidId = null;
    }

    deviceId = androidId ?? await _getOrCreateDeviceUuid();
    deviceName = "${info.manufacturer} ${info.model}";
    deviceOs = "Android ${info.version.release} (API ${info.version.sdkInt})";
  }

  else if (Platform.isIOS) {
    final info = await deviceInfo.iosInfo;

    deviceId = info.identifierForVendor ?? await _getOrCreateDeviceUuid();
    deviceName = info.name ?? info.model ?? "iPhone";
    deviceOs = "${info.systemName} ${info.systemVersion}";
  }

  else {
    deviceId = await _getOrCreateDeviceUuid();
    deviceName = "Web Client";
    deviceOs = Platform.operatingSystem;
  }

  final version = packageInfo.version;
  final buildNumber = packageInfo.buildNumber;
  final appVersion = '$version+$buildNumber';

  return DeviceMeta(
    deviceId: deviceId,
    deviceName: deviceName,
    deviceOs: deviceOs,
    appVersion: appVersion,
    deviceType: getDeviceType(),
  );
}
