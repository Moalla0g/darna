// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Darna';

  @override
  String get splashSubtitle => 'Smart Door Control';

  @override
  String get frontDoor => 'Front Door';

  @override
  String get tapToUnlock => 'Tap the button below to unlock';

  @override
  String get openDoor => 'Open Door';

  @override
  String get notRegistered => 'Not registered';

  @override
  String get tokenAuthenticated => 'Token-authenticated';

  @override
  String get noDeviceToken =>
      'No device token registered. Register this phone first.';

  @override
  String get pinConfigErrorEnv =>
      'PIN configuration error: DOOR_PIN is missing or invalid in .env.';

  @override
  String get statusReady => 'System Ready';

  @override
  String get statusOpening => 'Opening Door...';

  @override
  String get statusOpened => 'Door Opened';

  @override
  String get statusError => 'Failed to Open';

  @override
  String get enterPinTitle => 'Enter your PIN';

  @override
  String get enterPinSubtitle => 'Enter your 4-digit PIN to unlock Darna';

  @override
  String get pinConfigErrorDisabled =>
      'PIN configuration error. Unlocking disabled.';

  @override
  String get pinIncorrect => 'Incorrect PIN. Please try again.';

  @override
  String pinAttemptsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Incorrect PIN. $count attempts left.',
      one: 'Incorrect PIN. 1 attempt left.',
    );
    return '$_temp0';
  }

  @override
  String pinTooManyAttempts(int seconds) {
    return 'Too many attempts. Try again in ${seconds}s.';
  }

  @override
  String get settings => 'Settings';

  @override
  String get general => 'General';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get darkModeSubtitle => 'Toggle application theme';

  @override
  String get language => 'Language';

  @override
  String get languageSubtitle => 'Choose application language';

  @override
  String get security => 'Security';

  @override
  String get lockSession => 'Lock Session';

  @override
  String get sessionLocked => 'Session Locked';

  @override
  String get lockSessionSubtitle => 'Require PIN on next door unlock';

  @override
  String get sessionLockedSubtitle => 'PIN will be required on next unlock';

  @override
  String get sessionLockedSnack =>
      'Session locked. PIN required on next unlock.';

  @override
  String get deviceManagement => 'Device Management';

  @override
  String get authorizedDevices => 'Authorized Devices';

  @override
  String get authorizedDevicesSubtitle => 'Register, name, and revoke phones';

  @override
  String get footerCredit => 'Darna by Moalla0';

  @override
  String get github => 'GitHub';

  @override
  String githubLinkCopied(String url) {
    return 'GitHub link copied: $url';
  }

  @override
  String get initialSetup => 'Initial Setup';

  @override
  String get darnaSetup => 'Darna Setup';

  @override
  String get setupInstructions =>
      'Enter the setup token shown on the ESP32 Serial Monitor and give this phone a name.';

  @override
  String get setupTokenLabel => 'Setup token';

  @override
  String get setupTokenHint => 'Paste the 64-character token from Serial';

  @override
  String get deviceNameSetupLabel => 'Device name (e.g. Moalla0\'s Phone)';

  @override
  String get registerDevice => 'Register this device';

  @override
  String get setupFooterNote =>
      'This is one-time setup. After this, use the app normally.';

  @override
  String get saveTokenError =>
      'Could not save the device token securely. Please try again.';

  @override
  String get invalidTokenOrConnection =>
      'Invalid token or unable to connect to Darna.';

  @override
  String get addDevice => 'Add device';

  @override
  String get addDeviceTitle => 'Add Device';

  @override
  String get add => 'Add';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get revoke => 'Revoke';

  @override
  String get done => 'Done';

  @override
  String get copy => 'Copy';

  @override
  String get quickCopy => 'Quick Copy';

  @override
  String get share => 'Share';

  @override
  String get tokenCopied => 'Token copied';

  @override
  String get refreshList => 'Refresh list';

  @override
  String get authorizeNewPhone => 'Authorize a New Phone';

  @override
  String get authorizeNewPhoneSubtitle =>
      'Generate a secure pairing token for a family member.';

  @override
  String get registeredDevices => 'Registered Devices';

  @override
  String deviceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices',
      one: '1 device',
      zero: '0 devices',
    );
    return '$_temp0';
  }

  @override
  String get noDevicesFound => 'No authorized devices found';

  @override
  String get noDevicesHint =>
      'Tap \"Add device\" above to grant access to another phone.';

  @override
  String get unnamedDevice => 'Unnamed Device';

  @override
  String get active => 'Active';

  @override
  String get adminBadge => 'Admin';

  @override
  String get authorizedToOpenDoor => 'Authorized to open door';

  @override
  String get adminCannotBeRemoved => 'Primary admin device cannot be removed';

  @override
  String get revoked => 'Revoked';

  @override
  String get revokeDialogTitle => 'Revoke Device Access?';

  @override
  String revokeDialogBody(String name) {
    return 'Are you sure you want to revoke access for \"$name\"?\n\nThis device will immediately lose access to open the door with Darna.';
  }

  @override
  String revokingAccess(String name) {
    return 'Revoking access for \"$name\"...';
  }

  @override
  String deviceRevoked(String name) {
    return '$name has been revoked.';
  }

  @override
  String get noAdminToken =>
      'No admin token found. Please set up this phone first.';

  @override
  String get noDeviceTokenLoad =>
      'No device token found. Please complete setup first.';

  @override
  String get failedToLoadDevices => 'Failed to load devices.';

  @override
  String get addDeviceSubtitle =>
      'Give the phone a name to create its access token.';

  @override
  String get deviceNameLabel => 'Device name';

  @override
  String get deviceNameHint => 'e.g. Brother\'s Phone';

  @override
  String get registeringOnDarna => 'Registering on Darna...';

  @override
  String get generateTokenAndAdd => 'Generate Token & Add Device';

  @override
  String get failedToRegisterDevice => 'Failed to register device on Darna.';

  @override
  String get deviceAddedTitle => 'Device Added!';

  @override
  String tokenReadyFor(String name) {
    return 'Token for \"$name\" is ready.';
  }

  @override
  String get shareTokenInstructions =>
      'Share this token with the device holder. They will enter it into the Darna app on their phone to pair with the door.';

  @override
  String get deviceTokenHeader => 'DEVICE TOKEN (64-CHAR)';

  @override
  String shareTokenMessage(String deviceName, String token) {
    return 'Darna access token for \"$deviceName\":\n\n$token\n\nEnter this token in the Darna app on your phone to connect to the door.';
  }

  @override
  String shareTokenSubject(String deviceName) {
    return 'Darna Door Token - $deviceName';
  }

  @override
  String get doorOpenedSuccess => 'Door opened successfully';

  @override
  String doorControllerError(int statusCode) {
    return 'Door controller returned an error ($statusCode).';
  }

  @override
  String get couldNotConnectHomeWifi =>
      'Couldn\'t connect to your home device. Make sure you\'re on your home Wi-Fi.';

  @override
  String get couldNotConnectHome => 'Couldn\'t connect to your home device.';

  @override
  String get couldNotConnectDarnaWifi =>
      'Couldn\'t connect to Darna. Make sure you\'re on your home Wi-Fi.';

  @override
  String get connectionErrorRetry => 'Connection error. Please try again.';

  @override
  String get connectionTimedOutRetry =>
      'Connection timed out. Please try again.';

  @override
  String get connectionTimedOutCheck =>
      'Connection timed out. Check connection to Darna.';

  @override
  String get somethingWentWrongRetry =>
      'Something went wrong. Please try again.';

  @override
  String get somethingWentWrong => 'Something went wrong.';

  @override
  String get deviceRegisteredSuccess => 'Device registered successfully';

  @override
  String registrationRejected(int statusCode) {
    return 'Registration rejected by the door controller ($statusCode).';
  }

  @override
  String get somethingWentWrongRegistering =>
      'Something went wrong while registering device.';

  @override
  String get deviceRevokedSuccess => 'Device revoked successfully';

  @override
  String revocationRejected(int statusCode) {
    return 'Revocation rejected by the door controller ($statusCode).';
  }

  @override
  String get somethingWentWrongRevoking =>
      'Something went wrong while revoking device.';

  @override
  String get authorizedDeviceFallback => 'Authorized Device';

  @override
  String get tokenVerified => 'Token verified';

  @override
  String get invalidOrUnauthorizedToken =>
      'Invalid or unauthorized device token.';

  @override
  String get somethingWentWrongVerifying =>
      'Something went wrong verifying token.';

  @override
  String get setupComplete => 'Setup complete.';

  @override
  String get setupRejected => 'Setup rejected by the door controller.';
}
