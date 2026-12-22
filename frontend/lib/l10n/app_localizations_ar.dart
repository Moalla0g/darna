// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'Darna';

  @override
  String get splashSubtitle => 'تحكم ذكي في الباب';

  @override
  String get frontDoor => 'الباب الرئيسي';

  @override
  String get tapToUnlock => 'اضغط على الزر أدناه لفتح الباب';

  @override
  String get openDoor => 'فتح الباب';

  @override
  String get notRegistered => 'غير مسجل';

  @override
  String get tokenAuthenticated => 'موثّق بالرمز';

  @override
  String get noDeviceToken => 'لا يوجد رمز جهاز مسجل. سجّل هذا الهاتف أولاً.';

  @override
  String get pinConfigErrorEnv =>
      'خطأ في إعداد رمز PIN: المتغير DOOR_PIN مفقود أو غير صالح في .env.';

  @override
  String get statusReady => 'النظام جاهز';

  @override
  String get statusOpening => 'جارٍ فتح الباب...';

  @override
  String get statusOpened => 'تم فتح الباب';

  @override
  String get statusError => 'فشل فتح الباب';

  @override
  String get enterPinTitle => 'أدخل رمز PIN';

  @override
  String get enterPinSubtitle => 'أدخل رمز PIN المكون من 4 أرقام لفتح Darna';

  @override
  String get pinConfigErrorDisabled => 'خطأ في إعداد رمز PIN. تم تعطيل الفتح.';

  @override
  String get pinIncorrect => 'رمز PIN غير صحيح. يرجى المحاولة مرة أخرى.';

  @override
  String pinAttemptsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'رمز PIN غير صحيح. بقي $count محاولة.',
      few: 'رمز PIN غير صحيح. بقيت $count محاولات.',
      two: 'رمز PIN غير صحيح. بقيت محاولتان.',
      one: 'رمز PIN غير صحيح. بقيت محاولة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String pinTooManyAttempts(int seconds) {
    return 'محاولات كثيرة جداً. حاول مجدداً خلال $seconds ث.';
  }

  @override
  String get settings => 'الإعدادات';

  @override
  String get general => 'عام';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get darkModeSubtitle => 'تبديل مظهر التطبيق';

  @override
  String get language => 'اللغة';

  @override
  String get languageSubtitle => 'اختر لغة التطبيق';

  @override
  String get security => 'الأمان';

  @override
  String get lockSession => 'قفل الجلسة';

  @override
  String get sessionLocked => 'الجلسة مقفلة';

  @override
  String get lockSessionSubtitle => 'طلب رمز PIN عند الفتح التالي';

  @override
  String get sessionLockedSubtitle => 'سيُطلب رمز PIN عند الفتح التالي';

  @override
  String get sessionLockedSnack =>
      'تم قفل الجلسة. سيُطلب رمز PIN عند الفتح التالي.';

  @override
  String get deviceManagement => 'إدارة الأجهزة';

  @override
  String get authorizedDevices => 'الأجهزة المصرح لها';

  @override
  String get authorizedDevicesSubtitle =>
      'تسجيل الهواتف وتسميتها وإلغاء صلاحيتها';

  @override
  String get footerCredit => 'Darna بواسطة Moalla0';

  @override
  String get github => 'GitHub';

  @override
  String githubLinkCopied(String url) {
    return 'تم نسخ رابط GitHub: $url';
  }

  @override
  String get initialSetup => 'الإعداد الأولي';

  @override
  String get darnaSetup => 'إعداد Darna';

  @override
  String get setupInstructions =>
      'أدخل رمز الإعداد الظاهر في شاشة ESP32 التسلسلية وأعطِ هذا الهاتف اسماً.';

  @override
  String get setupTokenLabel => 'رمز الإعداد';

  @override
  String get setupTokenHint =>
      'الصق الرمز المكون من 64 حرفاً من المنفذ التسلسلي';

  @override
  String get deviceNameSetupLabel => 'اسم الجهاز (مثال: هاتف Moalla0)';

  @override
  String get registerDevice => 'تسجيل هذا الجهاز';

  @override
  String get setupFooterNote =>
      'هذا الإعداد لمرة واحدة فقط. بعد ذلك استخدم التطبيق بشكل طبيعي.';

  @override
  String get saveTokenError =>
      'تعذر حفظ رمز الجهاز بأمان. يرجى المحاولة مرة أخرى.';

  @override
  String get invalidTokenOrConnection =>
      'رمز غير صالح أو تعذر الاتصال بـ Darna.';

  @override
  String get addDevice => 'إضافة جهاز';

  @override
  String get addDeviceTitle => 'إضافة جهاز';

  @override
  String get add => 'إضافة';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get revoke => 'إلغاء الصلاحية';

  @override
  String get done => 'تم';

  @override
  String get copy => 'نسخ';

  @override
  String get quickCopy => 'نسخ سريع';

  @override
  String get share => 'مشاركة';

  @override
  String get tokenCopied => 'تم نسخ الرمز';

  @override
  String get refreshList => 'تحديث القائمة';

  @override
  String get authorizeNewPhone => 'تصريح هاتف جديد';

  @override
  String get authorizeNewPhoneSubtitle =>
      'أنشئ رمز اقتران آمن لأحد أفراد العائلة.';

  @override
  String get registeredDevices => 'الأجهزة المسجلة';

  @override
  String deviceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جهازاً',
      few: '$count أجهزة',
      two: 'جهازان',
      one: 'جهاز واحد',
      zero: '0 أجهزة',
    );
    return '$_temp0';
  }

  @override
  String get noDevicesFound => 'لم يتم العثور على أجهزة مصرح لها';

  @override
  String get noDevicesHint =>
      'اضغط على \"إضافة جهاز\" أعلاه لمنح الصلاحية لهاتف آخر.';

  @override
  String get unnamedDevice => 'جهاز بدون اسم';

  @override
  String get active => 'نشط';

  @override
  String get adminBadge => 'مسؤول';

  @override
  String get authorizedToOpenDoor => 'مصرح له بفتح الباب';

  @override
  String get adminCannotBeRemoved => 'لا يمكن إزالة جهاز المسؤول الرئيسي';

  @override
  String get revoked => 'ملغى';

  @override
  String get revokeDialogTitle => 'إلغاء صلاحية الجهاز؟';

  @override
  String revokeDialogBody(String name) {
    return 'هل أنت متأكد من إلغاء صلاحية \"$name\"؟\n\nسيفقد هذا الجهاز فوراً القدرة على فتح الباب عبر Darna.';
  }

  @override
  String revokingAccess(String name) {
    return 'جارٍ إلغاء صلاحية \"$name\"...';
  }

  @override
  String deviceRevoked(String name) {
    return 'تم إلغاء صلاحية $name.';
  }

  @override
  String get noAdminToken =>
      'لم يتم العثور على رمز المسؤول. يرجى إعداد هذا الهاتف أولاً.';

  @override
  String get noDeviceTokenLoad =>
      'لم يتم العثور على رمز الجهاز. يرجى إكمال الإعداد أولاً.';

  @override
  String get failedToLoadDevices => 'فشل تحميل الأجهزة.';

  @override
  String get addDeviceSubtitle =>
      'أعطِ الهاتف اسماً لإنشاء رمز الوصول الخاص به.';

  @override
  String get deviceNameLabel => 'اسم الجهاز';

  @override
  String get deviceNameHint => 'مثال: هاتف أخي';

  @override
  String get registeringOnDarna => 'جارٍ التسجيل في Darna...';

  @override
  String get generateTokenAndAdd => 'إنشاء الرمز وإضافة الجهاز';

  @override
  String get failedToRegisterDevice => 'فشل تسجيل الجهاز على Darna.';

  @override
  String get deviceAddedTitle => 'تمت إضافة الجهاز!';

  @override
  String tokenReadyFor(String name) {
    return 'الرمز الخاص بـ \"$name\" جاهز.';
  }

  @override
  String get shareTokenInstructions =>
      'شارك هذا الرمز مع صاحب الجهاز. سيقوم بإدخاله في تطبيق Darna على هاتفه للاقتران بالباب.';

  @override
  String get deviceTokenHeader => 'رمز الجهاز (64 حرفاً)';

  @override
  String shareTokenMessage(String deviceName, String token) {
    return 'رمز الوصول إلى Darna لـ \"$deviceName\":\n\n$token\n\nأدخل هذا الرمز في تطبيق Darna على هاتفك للاتصال بالباب.';
  }

  @override
  String shareTokenSubject(String deviceName) {
    return 'رمز باب Darna - $deviceName';
  }

  @override
  String get doorOpenedSuccess => 'تم فتح الباب بنجاح';

  @override
  String doorControllerError(int statusCode) {
    return 'أرجع متحكم الباب خطأ ($statusCode).';
  }

  @override
  String get couldNotConnectHomeWifi =>
      'تعذر الاتصال بجهاز منزلك. تأكد من اتصالك بشبكة Wi-Fi المنزلية.';

  @override
  String get couldNotConnectHome => 'تعذر الاتصال بجهاز منزلك.';

  @override
  String get couldNotConnectDarnaWifi =>
      'تعذر الاتصال بـ Darna. تأكد من اتصالك بشبكة Wi-Fi المنزلية.';

  @override
  String get connectionErrorRetry => 'خطأ في الاتصال. يرجى المحاولة مرة أخرى.';

  @override
  String get connectionTimedOutRetry =>
      'انتهت مهلة الاتصال. يرجى المحاولة مرة أخرى.';

  @override
  String get connectionTimedOutCheck =>
      'انتهت مهلة الاتصال. تحقق من الاتصال بـ Darna.';

  @override
  String get somethingWentWrongRetry => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get somethingWentWrong => 'حدث خطأ ما.';

  @override
  String get deviceRegisteredSuccess => 'تم تسجيل الجهاز بنجاح';

  @override
  String registrationRejected(int statusCode) {
    return 'تم رفض التسجيل من قِبل متحكم الباب ($statusCode).';
  }

  @override
  String get somethingWentWrongRegistering => 'حدث خطأ أثناء تسجيل الجهاز.';

  @override
  String get deviceRevokedSuccess => 'تم إلغاء صلاحية الجهاز بنجاح';

  @override
  String revocationRejected(int statusCode) {
    return 'تم رفض إلغاء الصلاحية من قِبل متحكم الباب ($statusCode).';
  }

  @override
  String get somethingWentWrongRevoking => 'حدث خطأ أثناء إلغاء صلاحية الجهاز.';

  @override
  String get authorizedDeviceFallback => 'جهاز مصرح له';

  @override
  String get tokenVerified => 'تم التحقق من الرمز';

  @override
  String get invalidOrUnauthorizedToken =>
      'رمز الجهاز غير صالح أو غير مصرح به.';

  @override
  String get somethingWentWrongVerifying => 'حدث خطأ أثناء التحقق من الرمز.';

  @override
  String get setupComplete => 'اكتمل الإعداد.';

  @override
  String get setupRejected => 'تم رفض الإعداد من قِبل متحكم الباب.';
}
