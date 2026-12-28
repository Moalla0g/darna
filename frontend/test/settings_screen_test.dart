import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:darna/core/l10n.dart';
import 'package:darna/core/theme.dart';
import 'package:darna/features/settings/settings_screen.dart';
import 'package:darna/services/session_auth_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SessionAuthService sessionAuth;

  setUp(() {
    SharedPreferences.setMockInitialValues({'isDarkMode': false});
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('darna/app_info'),
      (call) async => call.method == 'getVersion' ? '1.0.0' : null,
    );
    localeNotifier.value = AppLocale.en;
    sessionAuth = SessionAuthService();
    sessionAuth.resetSession();
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('darna/app_info'),
      null,
    );
    localeNotifier.value = AppLocale.en;
  });

  testWidgets('displays Session Locked when unauthenticated',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: SettingsScreen(prefsFuture: SharedPreferences.getInstance()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Security'), findsOneWidget);
    expect(find.text('Session Locked'), findsOneWidget);
    expect(find.text('PIN will be required on next unlock'), findsOneWidget);
  });

  testWidgets('tapping Lock Session locks an authenticated session',
      (WidgetTester tester) async {
    sessionAuth.markAuthenticated();
    expect(sessionAuth.isAuthenticated, isTrue);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: SettingsScreen(prefsFuture: SharedPreferences.getInstance()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Lock Session'), findsOneWidget);
    await tester.tap(find.text('Lock Session'));
    await tester.pumpAndSettle();

    expect(sessionAuth.isAuthenticated, isFalse);
    expect(find.text('Session Locked'), findsOneWidget);
    expect(
      find.text('Session locked. PIN required on next unlock.'),
      findsOneWidget,
    );
  });

  testWidgets('displays GeoTounes-style footer with Moalla0 credit and GitHub badge',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: SettingsScreen(prefsFuture: SharedPreferences.getInstance()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Darna by Moalla0'), 200);
    expect(find.text('Darna by Moalla0'), findsOneWidget);
    expect(find.text('GitHub'), findsOneWidget);
    expect(find.byIcon(Icons.north_east_rounded), findsOneWidget);
    expect(find.text('v1.0.0'), findsOneWidget);
  });

  testWidgets('switches language between English, French, and Arabic',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: SettingsScreen(prefsFuture: SharedPreferences.getInstance()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);

    // Switch to French
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Français').last);
    await tester.pumpAndSettle();

    expect(localeNotifier.value, AppLocale.fr);
    expect(find.text('Paramètres'), findsOneWidget);
    expect(find.text('Langue'), findsOneWidget);

    // Switch to Arabic
    await tester.tap(find.text('Français'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('العربية').last);
    await tester.pumpAndSettle();

    expect(localeNotifier.value, AppLocale.ar);
    expect(localeNotifier.value.isRtl, isTrue);
    expect(find.text('الإعدادات'), findsOneWidget);
    expect(find.text('اللغة'), findsOneWidget);
  });

  testWidgets('displays dynamic version from platform channel',
      (WidgetTester tester) async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('darna/app_info'),
      (call) async => call.method == 'getVersion' ? '2.4.1' : null,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: SettingsScreen(prefsFuture: SharedPreferences.getInstance()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('v2.4.1'), 200);
    expect(find.text('v2.4.1'), findsOneWidget);
  });
}
