import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Darna'**
  String get appName;

  /// No description provided for @splashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Door Control'**
  String get splashSubtitle;

  /// No description provided for @frontDoor.
  ///
  /// In en, this message translates to:
  /// **'Front Door'**
  String get frontDoor;

  /// No description provided for @tapToUnlock.
  ///
  /// In en, this message translates to:
  /// **'Tap the button below to unlock'**
  String get tapToUnlock;

  /// No description provided for @openDoor.
  ///
  /// In en, this message translates to:
  /// **'Open Door'**
  String get openDoor;

  /// No description provided for @notRegistered.
  ///
  /// In en, this message translates to:
  /// **'Not registered'**
  String get notRegistered;

  /// No description provided for @tokenAuthenticated.
  ///
  /// In en, this message translates to:
  /// **'Token-authenticated'**
  String get tokenAuthenticated;

  /// No description provided for @noDeviceToken.
  ///
  /// In en, this message translates to:
  /// **'No device token registered. Register this phone first.'**
  String get noDeviceToken;

  /// No description provided for @pinConfigErrorEnv.
  ///
  /// In en, this message translates to:
  /// **'PIN configuration error: DOOR_PIN is missing or invalid in .env.'**
  String get pinConfigErrorEnv;

  /// No description provided for @statusReady.
  ///
  /// In en, this message translates to:
  /// **'System Ready'**
  String get statusReady;

  /// No description provided for @statusOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening Door...'**
  String get statusOpening;

  /// No description provided for @statusOpened.
  ///
  /// In en, this message translates to:
  /// **'Door Opened'**
  String get statusOpened;

  /// No description provided for @statusError.
  ///
  /// In en, this message translates to:
  /// **'Failed to Open'**
  String get statusError;

  /// No description provided for @enterPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN'**
  String get enterPinTitle;

  /// No description provided for @enterPinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your 4-digit PIN to unlock Darna'**
  String get enterPinSubtitle;

  /// No description provided for @pinConfigErrorDisabled.
  ///
  /// In en, this message translates to:
  /// **'PIN configuration error. Unlocking disabled.'**
  String get pinConfigErrorDisabled;

  /// No description provided for @pinIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN. Please try again.'**
  String get pinIncorrect;

  /// No description provided for @pinAttemptsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Incorrect PIN. 1 attempt left.} other{Incorrect PIN. {count} attempts left.}}'**
  String pinAttemptsLeft(int count);

  /// No description provided for @pinTooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again in {seconds}s.'**
  String pinTooManyAttempts(int seconds);

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @darkModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Toggle application theme'**
  String get darkModeSubtitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose application language'**
  String get languageSubtitle;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @lockSession.
  ///
  /// In en, this message translates to:
  /// **'Lock Session'**
  String get lockSession;

  /// No description provided for @sessionLocked.
  ///
  /// In en, this message translates to:
  /// **'Session Locked'**
  String get sessionLocked;

  /// No description provided for @lockSessionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Require PIN on next door unlock'**
  String get lockSessionSubtitle;

  /// No description provided for @sessionLockedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'PIN will be required on next unlock'**
  String get sessionLockedSubtitle;

  /// No description provided for @sessionLockedSnack.
  ///
  /// In en, this message translates to:
  /// **'Session locked. PIN required on next unlock.'**
  String get sessionLockedSnack;

  /// No description provided for @deviceManagement.
  ///
  /// In en, this message translates to:
  /// **'Device Management'**
  String get deviceManagement;

  /// No description provided for @authorizedDevices.
  ///
  /// In en, this message translates to:
  /// **'Authorized Devices'**
  String get authorizedDevices;

  /// No description provided for @authorizedDevicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Register, name, and revoke phones'**
  String get authorizedDevicesSubtitle;

  /// No description provided for @footerCredit.
  ///
  /// In en, this message translates to:
  /// **'Darna by Moalla0'**
  String get footerCredit;

  /// No description provided for @github.
  ///
  /// In en, this message translates to:
  /// **'GitHub'**
  String get github;

  /// No description provided for @githubLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'GitHub link copied: {url}'**
  String githubLinkCopied(String url);

  /// No description provided for @initialSetup.
  ///
  /// In en, this message translates to:
  /// **'Initial Setup'**
  String get initialSetup;

  /// No description provided for @darnaSetup.
  ///
  /// In en, this message translates to:
  /// **'Darna Setup'**
  String get darnaSetup;

  /// No description provided for @setupInstructions.
  ///
  /// In en, this message translates to:
  /// **'Enter the setup token shown on the ESP32 Serial Monitor and give this phone a name.'**
  String get setupInstructions;

  /// No description provided for @setupTokenLabel.
  ///
  /// In en, this message translates to:
  /// **'Setup token'**
  String get setupTokenLabel;

  /// No description provided for @setupTokenHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the 64-character token from Serial'**
  String get setupTokenHint;

  /// No description provided for @deviceNameSetupLabel.
  ///
  /// In en, this message translates to:
  /// **'Device name (e.g. Moalla0\'s Phone)'**
  String get deviceNameSetupLabel;

  /// No description provided for @registerDevice.
  ///
  /// In en, this message translates to:
  /// **'Register this device'**
  String get registerDevice;

  /// No description provided for @setupFooterNote.
  ///
  /// In en, this message translates to:
  /// **'This is one-time setup. After this, use the app normally.'**
  String get setupFooterNote;

  /// No description provided for @saveTokenError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the device token securely. Please try again.'**
  String get saveTokenError;

  /// No description provided for @invalidTokenOrConnection.
  ///
  /// In en, this message translates to:
  /// **'Invalid token or unable to connect to Darna.'**
  String get invalidTokenOrConnection;

  /// No description provided for @addDevice.
  ///
  /// In en, this message translates to:
  /// **'Add device'**
  String get addDevice;

  /// No description provided for @addDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Device'**
  String get addDeviceTitle;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @revoke.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get revoke;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @quickCopy.
  ///
  /// In en, this message translates to:
  /// **'Quick Copy'**
  String get quickCopy;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @tokenCopied.
  ///
  /// In en, this message translates to:
  /// **'Token copied'**
  String get tokenCopied;

  /// No description provided for @refreshList.
  ///
  /// In en, this message translates to:
  /// **'Refresh list'**
  String get refreshList;

  /// No description provided for @authorizeNewPhone.
  ///
  /// In en, this message translates to:
  /// **'Authorize a New Phone'**
  String get authorizeNewPhone;

  /// No description provided for @authorizeNewPhoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Generate a secure pairing token for a family member.'**
  String get authorizeNewPhoneSubtitle;

  /// No description provided for @registeredDevices.
  ///
  /// In en, this message translates to:
  /// **'Registered Devices'**
  String get registeredDevices;

  /// No description provided for @deviceCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 devices} =1{1 device} other{{count} devices}}'**
  String deviceCount(int count);

  /// No description provided for @noDevicesFound.
  ///
  /// In en, this message translates to:
  /// **'No authorized devices found'**
  String get noDevicesFound;

  /// No description provided for @noDevicesHint.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Add device\" above to grant access to another phone.'**
  String get noDevicesHint;

  /// No description provided for @unnamedDevice.
  ///
  /// In en, this message translates to:
  /// **'Unnamed Device'**
  String get unnamedDevice;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @adminBadge.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get adminBadge;

  /// No description provided for @authorizedToOpenDoor.
  ///
  /// In en, this message translates to:
  /// **'Authorized to open door'**
  String get authorizedToOpenDoor;

  /// No description provided for @adminCannotBeRemoved.
  ///
  /// In en, this message translates to:
  /// **'Primary admin device cannot be removed'**
  String get adminCannotBeRemoved;

  /// No description provided for @revoked.
  ///
  /// In en, this message translates to:
  /// **'Revoked'**
  String get revoked;

  /// No description provided for @revokeDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Revoke Device Access?'**
  String get revokeDialogTitle;

  /// No description provided for @revokeDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to revoke access for \"{name}\"?\n\nThis device will immediately lose access to open the door with Darna.'**
  String revokeDialogBody(String name);

  /// No description provided for @revokingAccess.
  ///
  /// In en, this message translates to:
  /// **'Revoking access for \"{name}\"...'**
  String revokingAccess(String name);

  /// No description provided for @deviceRevoked.
  ///
  /// In en, this message translates to:
  /// **'{name} has been revoked.'**
  String deviceRevoked(String name);

  /// No description provided for @noAdminToken.
  ///
  /// In en, this message translates to:
  /// **'No admin token found. Please set up this phone first.'**
  String get noAdminToken;

  /// No description provided for @noDeviceTokenLoad.
  ///
  /// In en, this message translates to:
  /// **'No device token found. Please complete setup first.'**
  String get noDeviceTokenLoad;

  /// No description provided for @failedToLoadDevices.
  ///
  /// In en, this message translates to:
  /// **'Failed to load devices.'**
  String get failedToLoadDevices;

  /// No description provided for @addDeviceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Give the phone a name to create its access token.'**
  String get addDeviceSubtitle;

  /// No description provided for @deviceNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Device name'**
  String get deviceNameLabel;

  /// No description provided for @deviceNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Brother\'s Phone'**
  String get deviceNameHint;

  /// No description provided for @registeringOnDarna.
  ///
  /// In en, this message translates to:
  /// **'Registering on Darna...'**
  String get registeringOnDarna;

  /// No description provided for @generateTokenAndAdd.
  ///
  /// In en, this message translates to:
  /// **'Generate Token & Add Device'**
  String get generateTokenAndAdd;

  /// No description provided for @failedToRegisterDevice.
  ///
  /// In en, this message translates to:
  /// **'Failed to register device on Darna.'**
  String get failedToRegisterDevice;

  /// No description provided for @deviceAddedTitle.
  ///
  /// In en, this message translates to:
  /// **'Device Added!'**
  String get deviceAddedTitle;

  /// No description provided for @tokenReadyFor.
  ///
  /// In en, this message translates to:
  /// **'Token for \"{name}\" is ready.'**
  String tokenReadyFor(String name);

  /// No description provided for @shareTokenInstructions.
  ///
  /// In en, this message translates to:
  /// **'Share this token with the device holder. They will enter it into the Darna app on their phone to pair with the door.'**
  String get shareTokenInstructions;

  /// No description provided for @deviceTokenHeader.
  ///
  /// In en, this message translates to:
  /// **'DEVICE TOKEN (64-CHAR)'**
  String get deviceTokenHeader;

  /// No description provided for @shareTokenMessage.
  ///
  /// In en, this message translates to:
  /// **'Darna access token for \"{deviceName}\":\n\n{token}\n\nEnter this token in the Darna app on your phone to connect to the door.'**
  String shareTokenMessage(String deviceName, String token);

  /// No description provided for @shareTokenSubject.
  ///
  /// In en, this message translates to:
  /// **'Darna Door Token - {deviceName}'**
  String shareTokenSubject(String deviceName);

  /// No description provided for @doorOpenedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Door opened successfully'**
  String get doorOpenedSuccess;

  /// No description provided for @doorControllerError.
  ///
  /// In en, this message translates to:
  /// **'Door controller returned an error ({statusCode}).'**
  String doorControllerError(int statusCode);

  /// No description provided for @couldNotConnectHomeWifi.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect to your home device. Make sure you\'re on your home Wi-Fi.'**
  String get couldNotConnectHomeWifi;

  /// No description provided for @couldNotConnectHome.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect to your home device.'**
  String get couldNotConnectHome;

  /// No description provided for @couldNotConnectDarnaWifi.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect to Darna. Make sure you\'re on your home Wi-Fi.'**
  String get couldNotConnectDarnaWifi;

  /// No description provided for @connectionErrorRetry.
  ///
  /// In en, this message translates to:
  /// **'Connection error. Please try again.'**
  String get connectionErrorRetry;

  /// No description provided for @connectionTimedOutRetry.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out. Please try again.'**
  String get connectionTimedOutRetry;

  /// No description provided for @connectionTimedOutCheck.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out. Check connection to Darna.'**
  String get connectionTimedOutCheck;

  /// No description provided for @somethingWentWrongRetry.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get somethingWentWrongRetry;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get somethingWentWrong;

  /// No description provided for @deviceRegisteredSuccess.
  ///
  /// In en, this message translates to:
  /// **'Device registered successfully'**
  String get deviceRegisteredSuccess;

  /// No description provided for @registrationRejected.
  ///
  /// In en, this message translates to:
  /// **'Registration rejected by the door controller ({statusCode}).'**
  String registrationRejected(int statusCode);

  /// No description provided for @somethingWentWrongRegistering.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while registering device.'**
  String get somethingWentWrongRegistering;

  /// No description provided for @deviceRevokedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Device revoked successfully'**
  String get deviceRevokedSuccess;

  /// No description provided for @revocationRejected.
  ///
  /// In en, this message translates to:
  /// **'Revocation rejected by the door controller ({statusCode}).'**
  String revocationRejected(int statusCode);

  /// No description provided for @somethingWentWrongRevoking.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while revoking device.'**
  String get somethingWentWrongRevoking;

  /// No description provided for @authorizedDeviceFallback.
  ///
  /// In en, this message translates to:
  /// **'Authorized Device'**
  String get authorizedDeviceFallback;

  /// No description provided for @tokenVerified.
  ///
  /// In en, this message translates to:
  /// **'Token verified'**
  String get tokenVerified;

  /// No description provided for @invalidOrUnauthorizedToken.
  ///
  /// In en, this message translates to:
  /// **'Invalid or unauthorized device token.'**
  String get invalidOrUnauthorizedToken;

  /// No description provided for @somethingWentWrongVerifying.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong verifying token.'**
  String get somethingWentWrongVerifying;

  /// No description provided for @setupComplete.
  ///
  /// In en, this message translates to:
  /// **'Setup complete.'**
  String get setupComplete;

  /// No description provided for @setupRejected.
  ///
  /// In en, this message translates to:
  /// **'Setup rejected by the door controller.'**
  String get setupRejected;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
