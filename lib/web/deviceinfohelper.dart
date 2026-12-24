import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';

class DeviceInfoHelper {
  DeviceInfoHelper({DeviceInfoPlugin? plugin})
      : _plugin = plugin ?? DeviceInfoPlugin();

  final DeviceInfoPlugin _plugin;

  Future<String> buildDeviceInfoString() async {
    try {
      if (kIsWeb) {
        final web = await _plugin.webBrowserInfo;
        return web.appCodeName ?? web.platform ?? 'unknown';
      }

      switch (defaultTargetPlatform) {
        case TargetPlatform.android:
          final info = await _plugin.androidInfo;
          return info.id;
        case TargetPlatform.iOS:
          final info = await _plugin.iosInfo;
          return info.utsname.version;
        case TargetPlatform.macOS:
          final info = await _plugin.macOsInfo;
          return info.kernelVersion;
        case TargetPlatform.windows:
          final info = await _plugin.windowsInfo;
          return info.buildNumber.toString();
        case TargetPlatform.linux:
          final info = await _plugin.linuxInfo;
          return info.buildId ?? info.versionId ?? 'unknown';
        default:
          return defaultTargetPlatform.name;
      }
    } catch (_) {
      return 'unknown';
    }
  }
}