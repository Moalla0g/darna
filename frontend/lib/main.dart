import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:darna/core/l10n.dart';
import 'package:darna/core/theme.dart';
import 'package:darna/features/splash/splash_screen.dart';

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier<ThemeMode>(
  ThemeMode.light,
);

Future<SharedPreferences> _prefsFuture = SharedPreferences.getInstance();
Future<SharedPreferences> get sharedPrefs => _prefsFuture;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  final prefs = await SharedPreferences.getInstance();
  final isDarkMode = prefs.getBool('isDarkMode') ?? false;
  themeNotifier.value = isDarkMode ? ThemeMode.dark : ThemeMode.light;
  localeNotifier.value = AppLocale.fromCode(prefs.getString('appLocale'));
  runApp(const DarnaApp());
}

class DarnaApp extends StatelessWidget {
  const DarnaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([themeNotifier, localeNotifier]),
      builder: (_, _) {
        final appLocale = localeNotifier.value;
        return MaterialApp(
          title: 'Darna',
          debugShowCheckedModeBanner: false,
          locale: appLocale.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeNotifier.value,
          home: const SplashScreen(),
        );
      },
    );
  }
}
