import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:darna/core/constants.dart';
import 'package:darna/core/l10n.dart';

class Esp32Service {
  final http.Client _client = http.Client();

  Future<(bool, String)> openDoor({required String token}) async {
    final uri = Uri.parse(
      '${AppConstants.esp32BaseUrl}${AppConstants.openDoorEndpoint}',
    );
    try {
      final response = await _client
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          )
          .timeout(const Duration(seconds: 12));
      if (response.statusCode == 200) {
        return (true, L10n.current.doorOpenedSuccess);
      }
      try {
        final data = jsonDecode(response.body);
        if (data is Map && data['message'] != null) {
          return (false, data['message'] as String);
        }
      } catch (_) {}
      return (
        false,
        L10n.current.doorControllerError(response.statusCode),
      );
    } on SocketException {
      return (
        false,
        L10n.current.couldNotConnectHomeWifi,
      );
    } on http.ClientException {
      return (false, L10n.current.connectionErrorRetry);
    } on TimeoutException {
      return (false, L10n.current.connectionTimedOutRetry);
    } catch (_) {
      return (false, L10n.current.somethingWentWrongRetry);
    }
  }

  Future<(bool, List<Map<String, dynamic>>, String)> listDevices({
    required String token,
  }) async {
    final uri = Uri.parse(
      '${AppConstants.esp32BaseUrl}${AppConstants.devicesEndpoint}',
    );
    try {
      final response = await _client
          .get(uri, headers: {'Authorization': 'Bearer $token'})
          .timeout(const Duration(seconds: 12));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final devices =
            (data['devices'] as List<dynamic>?)
                ?.map((e) => Map<String, dynamic>.from(e as Map))
                .toList() ??
            <Map<String, dynamic>>[];
        return (true, devices, '');
      }
      try {
        final data = jsonDecode(response.body);
        if (data is Map && data['message'] != null) {
          return (false, <Map<String, dynamic>>[], data['message'] as String);
        }
      } catch (_) {}
      return (false, <Map<String, dynamic>>[], L10n.current.failedToLoadDevices);
    } on SocketException {
      return (
        false,
        <Map<String, dynamic>>[],
        L10n.current.couldNotConnectHome,
      );
    } on TimeoutException {
      return (
        false,
        <Map<String, dynamic>>[],
        L10n.current.connectionTimedOutCheck,
      );
    } catch (_) {
      return (false, <Map<String, dynamic>>[], L10n.current.somethingWentWrong);
    }
  }

  Future<(bool, String)> registerDevice({
    required String token,
    required String name,
    required String newToken,
  }) async {
    final uri = Uri.parse(
      '${AppConstants.esp32BaseUrl}${AppConstants.devicesEndpoint}/register',
    );
    try {
      final response = await _client
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode({'name': name, 'token': newToken}),
          )
          .timeout(const Duration(seconds: 12));
      if (response.statusCode == 200) {
        return (true, L10n.current.deviceRegisteredSuccess);
      }
      try {
        final data = jsonDecode(response.body);
        if (data is Map && data['message'] != null) {
          return (false, data['message'] as String);
        }
      } catch (_) {}
      return (
        false,
        L10n.current.registrationRejected(response.statusCode),
      );
    } on SocketException {
      return (
        false,
        L10n.current.couldNotConnectDarnaWifi,
      );
    } on TimeoutException {
      return (false, L10n.current.connectionTimedOutCheck);
    } catch (_) {
      return (false, L10n.current.somethingWentWrongRegistering);
    }
  }

  Future<(bool, String)> revokeDevice({
    required String token,
    int? deviceId,
    String? targetToken,
  }) async {
    final uri = Uri.parse(
      '${AppConstants.esp32BaseUrl}${AppConstants.devicesEndpoint}/revoke',
    );
    try {
      final bodyMap = <String, dynamic>{};
      if (deviceId != null) {
        bodyMap['id'] = deviceId;
      }
      if (targetToken != null && targetToken.isNotEmpty) {
        bodyMap['token'] = targetToken;
      }
      final response = await _client
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode(bodyMap),
          )
          .timeout(const Duration(seconds: 12));
      if (response.statusCode == 200) {
        return (true, L10n.current.deviceRevokedSuccess);
      }
      try {
        final data = jsonDecode(response.body);
        if (data is Map && data['message'] != null) {
          return (false, data['message'] as String);
        }
      } catch (_) {}
      return (
        false,
        L10n.current.revocationRejected(response.statusCode),
      );
    } on SocketException {
      return (
        false,
        L10n.current.couldNotConnectDarnaWifi,
      );
    } on TimeoutException {
      return (false, L10n.current.connectionTimedOutCheck);
    } catch (_) {
      return (false, L10n.current.somethingWentWrongRevoking);
    }
  }

  // Verify an existing authorized bearer token with the ESP32.
  Future<
    (bool, String /* deviceName */, bool /* isAdmin */, String /* message */)
  >
  verifyAuthToken({required String token}) async {
    final uri = Uri.parse('${AppConstants.esp32BaseUrl}/api/v1/auth/verify');
    try {
      final response = await _client
          .get(uri, headers: {'Authorization': 'Bearer $token'})
          .timeout(const Duration(seconds: 12));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final deviceName =
            data['deviceName'] as String? ?? L10n.current.authorizedDeviceFallback;
        final isAdmin = data['isAdmin'] as bool? ?? false;
        return (true, deviceName, isAdmin, L10n.current.tokenVerified);
      }
      try {
        final data = jsonDecode(response.body);
        if (data is Map && data['message'] != null) {
          return (false, '', false, data['message'] as String);
        }
      } catch (_) {}
      return (false, '', false, L10n.current.invalidOrUnauthorizedToken);
    } on SocketException {
      return (
        false,
        '',
        false,
        L10n.current.couldNotConnectDarnaWifi,
      );
    } on TimeoutException {
      return (
        false,
        '',
        false,
        L10n.current.connectionTimedOutCheck,
      );
    } catch (_) {
      return (false, '', false, L10n.current.somethingWentWrongVerifying);
    }
  }

  // One-time initial setup: register the first (admin) device using a setup
  // token obtained from the ESP32 Serial Monitor. No bearer auth required.
  Future<(bool, String /* deviceToken */, String)> setupRegister({
    required String setupToken,
    required String deviceName,
  }) async {
    final uri = Uri.parse('${AppConstants.esp32BaseUrl}/api/v1/setup/register');
    try {
      final response = await _client
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'setupToken': setupToken,
              'deviceName': deviceName,
            }),
          )
          .timeout(const Duration(seconds: 12));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final deviceToken = data['deviceToken'] as String? ?? '';
        return (true, deviceToken, L10n.current.setupComplete);
      }
      return (false, '', L10n.current.setupRejected);
    } on SocketException {
      return (false, '', L10n.current.couldNotConnectHome);
    } on TimeoutException {
      return (false, '', L10n.current.connectionTimedOutCheck);
    } catch (_) {
      return (false, '', L10n.current.somethingWentWrong);
    }
  }
}
