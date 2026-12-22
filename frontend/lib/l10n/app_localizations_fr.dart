// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Darna';

  @override
  String get splashSubtitle => 'Contrôle de porte intelligent';

  @override
  String get frontDoor => 'Porte d\'entrée';

  @override
  String get tapToUnlock =>
      'Appuyez sur le bouton ci-dessous pour déverrouiller';

  @override
  String get openDoor => 'Ouvrir la porte';

  @override
  String get notRegistered => 'Non enregistré';

  @override
  String get tokenAuthenticated => 'Authentifié par jeton';

  @override
  String get noDeviceToken =>
      'Aucun jeton d\'appareil enregistré. Enregistrez d\'abord ce téléphone.';

  @override
  String get pinConfigErrorEnv =>
      'Erreur de configuration du PIN : DOOR_PIN est manquant ou invalide dans .env.';

  @override
  String get statusReady => 'Système prêt';

  @override
  String get statusOpening => 'Ouverture de la porte...';

  @override
  String get statusOpened => 'Porte ouverte';

  @override
  String get statusError => 'Échec de l\'ouverture';

  @override
  String get enterPinTitle => 'Entrez votre PIN';

  @override
  String get enterPinSubtitle =>
      'Entrez votre code PIN à 4 chiffres pour déverrouiller Darna';

  @override
  String get pinConfigErrorDisabled =>
      'Erreur de configuration du PIN. Déverrouillage désactivé.';

  @override
  String get pinIncorrect => 'PIN incorrect. Veuillez réessayer.';

  @override
  String pinAttemptsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'PIN incorrect. $count tentatives restantes.',
      one: 'PIN incorrect. 1 tentative restante.',
    );
    return '$_temp0';
  }

  @override
  String pinTooManyAttempts(int seconds) {
    return 'Trop de tentatives. Réessayez dans ${seconds}s.';
  }

  @override
  String get settings => 'Paramètres';

  @override
  String get general => 'Général';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get darkModeSubtitle => 'Changer le thème de l\'application';

  @override
  String get language => 'Langue';

  @override
  String get languageSubtitle => 'Choisir la langue de l\'application';

  @override
  String get security => 'Sécurité';

  @override
  String get lockSession => 'Verrouiller la session';

  @override
  String get sessionLocked => 'Session verrouillée';

  @override
  String get lockSessionSubtitle => 'Exiger le PIN au prochain déverrouillage';

  @override
  String get sessionLockedSubtitle =>
      'Le PIN sera exigé au prochain déverrouillage';

  @override
  String get sessionLockedSnack =>
      'Session verrouillée. PIN requis au prochain déverrouillage.';

  @override
  String get deviceManagement => 'Gestion des appareils';

  @override
  String get authorizedDevices => 'Appareils autorisés';

  @override
  String get authorizedDevicesSubtitle =>
      'Enregistrer, nommer et révoquer des téléphones';

  @override
  String get footerCredit => 'Darna par Moalla0';

  @override
  String get github => 'GitHub';

  @override
  String githubLinkCopied(String url) {
    return 'Lien GitHub copié : $url';
  }

  @override
  String get initialSetup => 'Configuration initiale';

  @override
  String get darnaSetup => 'Configuration de Darna';

  @override
  String get setupInstructions =>
      'Entrez le jeton de configuration affiché dans le moniteur série de l\'ESP32 et donnez un nom à ce téléphone.';

  @override
  String get setupTokenLabel => 'Jeton de configuration';

  @override
  String get setupTokenHint =>
      'Collez le jeton de 64 caractères depuis le port série';

  @override
  String get deviceNameSetupLabel =>
      'Nom de l\'appareil (ex. Téléphone de Moalla0)';

  @override
  String get registerDevice => 'Enregistrer cet appareil';

  @override
  String get setupFooterNote =>
      'Cette configuration est unique. Ensuite, utilisez l\'application normalement.';

  @override
  String get saveTokenError =>
      'Impossible d\'enregistrer le jeton en toute sécurité. Veuillez réessayer.';

  @override
  String get invalidTokenOrConnection =>
      'Jeton invalide ou impossible de se connecter à Darna.';

  @override
  String get addDevice => 'Ajouter un appareil';

  @override
  String get addDeviceTitle => 'Ajouter un appareil';

  @override
  String get add => 'Ajouter';

  @override
  String get retry => 'Réessayer';

  @override
  String get cancel => 'Annuler';

  @override
  String get revoke => 'Révoquer';

  @override
  String get done => 'Terminé';

  @override
  String get copy => 'Copier';

  @override
  String get quickCopy => 'Copie rapide';

  @override
  String get share => 'Partager';

  @override
  String get tokenCopied => 'Jeton copié';

  @override
  String get refreshList => 'Actualiser la liste';

  @override
  String get authorizeNewPhone => 'Autoriser un nouveau téléphone';

  @override
  String get authorizeNewPhoneSubtitle =>
      'Générer un jeton de jumelage sécurisé pour un proche.';

  @override
  String get registeredDevices => 'Appareils enregistrés';

  @override
  String deviceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appareils',
      one: '1 appareil',
      zero: '0 appareil',
    );
    return '$_temp0';
  }

  @override
  String get noDevicesFound => 'Aucun appareil autorisé trouvé';

  @override
  String get noDevicesHint =>
      'Appuyez sur « Ajouter un appareil » ci-dessus pour autoriser un autre téléphone.';

  @override
  String get unnamedDevice => 'Appareil sans nom';

  @override
  String get active => 'Actif';

  @override
  String get adminBadge => 'Admin';

  @override
  String get authorizedToOpenDoor => 'Autorisé à ouvrir la porte';

  @override
  String get adminCannotBeRemoved =>
      'L\'appareil administrateur principal ne peut pas être supprimé';

  @override
  String get revoked => 'Révoqué';

  @override
  String get revokeDialogTitle => 'Révoquer l\'accès ?';

  @override
  String revokeDialogBody(String name) {
    return 'Voulez-vous vraiment révoquer l\'accès pour « $name » ?\n\nCet appareil perdra immédiatement l\'accès pour ouvrir la porte avec Darna.';
  }

  @override
  String revokingAccess(String name) {
    return 'Révocation de l\'accès pour « $name »...';
  }

  @override
  String deviceRevoked(String name) {
    return '$name a été révoqué.';
  }

  @override
  String get noAdminToken =>
      'Aucun jeton administrateur trouvé. Configurez d\'abord ce téléphone.';

  @override
  String get noDeviceTokenLoad =>
      'Aucun jeton d\'appareil trouvé. Veuillez d\'abord terminer la configuration.';

  @override
  String get failedToLoadDevices => 'Échec du chargement des appareils.';

  @override
  String get addDeviceSubtitle =>
      'Donnez un nom au téléphone pour créer son jeton d\'accès.';

  @override
  String get deviceNameLabel => 'Nom de l\'appareil';

  @override
  String get deviceNameHint => 'ex. Téléphone de mon frère';

  @override
  String get registeringOnDarna => 'Enregistrement sur Darna...';

  @override
  String get generateTokenAndAdd => 'Générer le jeton et ajouter';

  @override
  String get failedToRegisterDevice =>
      'Échec de l\'enregistrement de l\'appareil sur Darna.';

  @override
  String get deviceAddedTitle => 'Appareil ajouté !';

  @override
  String tokenReadyFor(String name) {
    return 'Le jeton pour « $name » est prêt.';
  }

  @override
  String get shareTokenInstructions =>
      'Partagez ce jeton avec le propriétaire de l\'appareil. Il devra le saisir dans l\'application Darna sur son téléphone pour le jumeler à la porte.';

  @override
  String get deviceTokenHeader => 'JETON D\'APPAREIL (64 CAR.)';

  @override
  String shareTokenMessage(String deviceName, String token) {
    return 'Jeton d\'accès Darna pour « $deviceName » :\n\n$token\n\nSaisissez ce jeton dans l\'application Darna sur votre téléphone pour vous connecter à la porte.';
  }

  @override
  String shareTokenSubject(String deviceName) {
    return 'Jeton Darna - $deviceName';
  }

  @override
  String get doorOpenedSuccess => 'Porte ouverte avec succès';

  @override
  String doorControllerError(int statusCode) {
    return 'Le contrôleur de porte a renvoyé une erreur ($statusCode).';
  }

  @override
  String get couldNotConnectHomeWifi =>
      'Impossible de se connecter à votre appareil. Vérifiez que vous êtes sur votre Wi-Fi domestique.';

  @override
  String get couldNotConnectHome =>
      'Impossible de se connecter à votre appareil.';

  @override
  String get couldNotConnectDarnaWifi =>
      'Impossible de se connecter à Darna. Vérifiez que vous êtes sur votre Wi-Fi domestique.';

  @override
  String get connectionErrorRetry => 'Erreur de connexion. Veuillez réessayer.';

  @override
  String get connectionTimedOutRetry =>
      'Délai de connexion dépassé. Veuillez réessayer.';

  @override
  String get connectionTimedOutCheck =>
      'Délai dépassé. Vérifiez la connexion à Darna.';

  @override
  String get somethingWentWrongRetry =>
      'Une erreur s\'est produite. Veuillez réessayer.';

  @override
  String get somethingWentWrong => 'Une erreur s\'est produite.';

  @override
  String get deviceRegisteredSuccess => 'Appareil enregistré avec succès';

  @override
  String registrationRejected(int statusCode) {
    return 'Enregistrement refusé par le contrôleur ($statusCode).';
  }

  @override
  String get somethingWentWrongRegistering =>
      'Une erreur s\'est produite lors de l\'enregistrement.';

  @override
  String get deviceRevokedSuccess => 'Appareil révoqué avec succès';

  @override
  String revocationRejected(int statusCode) {
    return 'Révocation refusée par le contrôleur ($statusCode).';
  }

  @override
  String get somethingWentWrongRevoking =>
      'Une erreur s\'est produite lors de la révocation.';

  @override
  String get authorizedDeviceFallback => 'Appareil autorisé';

  @override
  String get tokenVerified => 'Jeton vérifié';

  @override
  String get invalidOrUnauthorizedToken =>
      'Jeton d\'appareil invalide ou non autorisé.';

  @override
  String get somethingWentWrongVerifying =>
      'Une erreur s\'est produite lors de la vérification du jeton.';

  @override
  String get setupComplete => 'Configuration terminée.';

  @override
  String get setupRejected =>
      'Configuration refusée par le contrôleur de porte.';
}
