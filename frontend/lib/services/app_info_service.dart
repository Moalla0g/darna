import 'package:flutter/services.dart';

class AppInfoService {
  const AppInfoService._();

  static const MethodChannel _channel = MethodChannel('darna/app_info');

  /// Reads the app's versionName dynamically from the native platform package.
  static Future<String?> getVersion() async {
    try {
      final version = await _channel.invokeMethod<String>('getVersion');
      if (version == null || version.trim().isEmpty) return null;
      return version.trim();
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }
}
