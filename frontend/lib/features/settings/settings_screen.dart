import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:darna/core/l10n.dart';
import 'package:darna/main.dart';
import 'package:darna/features/devices/device_screen.dart';
import 'package:darna/services/app_info_service.dart';
import 'package:darna/services/session_auth_service.dart';

class SettingsScreen extends StatefulWidget {
  final Future<SharedPreferences>? prefsFuture;
  final Future<String?>? versionFuture;

  const SettingsScreen({super.key, this.prefsFuture, this.versionFuture});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isDarkMode = false;
  AppLocale _selectedLocale = localeNotifier.value;
  String? _appVersion;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await (widget.prefsFuture ?? sharedPrefs);
    final version = await (widget.versionFuture ?? AppInfoService.getVersion());
    if (!mounted) return;
    final storedLocale = prefs.getString('appLocale');
    setState(() {
      _isDarkMode = prefs.getBool('isDarkMode') ?? false;
      _selectedLocale = storedLocale != null
          ? AppLocale.fromCode(storedLocale)
          : localeNotifier.value;
      _appVersion = version;
      _isLoading = false;
    });
  }

  Future<void> _toggleDarkMode(bool value) async {
    final prefs = await (widget.prefsFuture ?? sharedPrefs);
    await prefs.setBool('isDarkMode', value);
    if (!mounted) return;
    setState(() => _isDarkMode = value);
    themeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> _changeLanguage(AppLocale? locale) async {
    if (locale == null || locale == _selectedLocale) return;
    final prefs = await (widget.prefsFuture ?? sharedPrefs);
    await prefs.setString('appLocale', locale.code);
    if (!mounted) return;
    setState(() => _selectedLocale = locale);
    localeNotifier.value = locale;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final l10n = L10n.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Text(
                  l10n.general,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: colorScheme.primary.withValues(alpha: 0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        _isDarkMode
                            ? Icons.dark_mode_rounded
                            : Icons.light_mode_rounded,
                        color: colorScheme.primary,
                      ),
                      title: Text(
                        l10n.darkMode,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Text(l10n.darkModeSubtitle),
                      trailing: Switch(
                        value: _isDarkMode,
                        onChanged: _toggleDarkMode,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: colorScheme.primary.withValues(alpha: 0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.language_rounded,
                        color: colorScheme.primary,
                      ),
                      title: Text(
                        l10n.language,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Text(l10n.languageSubtitle),
                      trailing: DropdownButtonHideUnderline(
                        child: DropdownButton<AppLocale>(
                          value: _selectedLocale,
                          borderRadius: BorderRadius.circular(16),
                          items: AppLocale.values
                              .map(
                                (locale) => DropdownMenuItem<AppLocale>(
                                  value: locale,
                                  child: Text(
                                    locale.nativeName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: _changeLanguage,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  l10n.security,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Builder(
                  builder: (context) {
                    final sessionAuth = SessionAuthService();
                    final isUnlocked = sessionAuth.isAuthenticated;

                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: colorScheme.primary.withValues(alpha: 0.05),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            isUnlocked
                                ? Icons.lock_open_rounded
                                : Icons.lock_rounded,
                            color: isUnlocked
                                ? colorScheme.primary
                                : colorScheme.onSurfaceVariant,
                          ),
                          title: Text(
                            isUnlocked
                                ? l10n.lockSession
                                : l10n.sessionLocked,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Text(
                            isUnlocked
                                ? l10n.lockSessionSubtitle
                                : l10n.sessionLockedSubtitle,
                          ),
                          trailing: isUnlocked
                              ? const Icon(Icons.chevron_right)
                              : null,
                          onTap: isUnlocked
                              ? () {
                                  sessionAuth.resetSession();
                                  setState(() {});
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        l10n.sessionLockedSnack,
                                      ),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                }
                              : null,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 32),
                Text(
                  l10n.deviceManagement,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: colorScheme.primary.withValues(alpha: 0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.device_hub, color: colorScheme.primary),
                      title: Text(
                        l10n.authorizedDevices,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Text(l10n.authorizedDevicesSubtitle),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const DeviceScreen()),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 48),
                Container(
                  padding: const EdgeInsets.only(top: 24, bottom: 8),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: colorScheme.outlineVariant.withValues(alpha: 0.45),
                      ),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 10,
                        runSpacing: 8,
                        children: [
                          Text(
                            l10n.footerCredit,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          Material(
                            color: colorScheme.surface,
                            shape: StadiumBorder(
                              side: BorderSide(
                                color: colorScheme.outlineVariant,
                              ),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              onTap: () async {
                                const repoUrl =
                                    'https://github.com/Moalla0g/darna';
                                final uri = Uri.parse(repoUrl);
                                var launched = false;
                                try {
                                  launched = await launchUrl(
                                    uri,
                                    mode: LaunchMode.externalApplication,
                                  );
                                } catch (_) {
                                  launched = false;
                                }
                                if (!launched) {
                                  await Clipboard.setData(
                                    const ClipboardData(text: repoUrl),
                                  );
                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        l10n.githubLinkCopied(repoUrl),
                                      ),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                }
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      l10n.github,
                                      style: theme.textTheme.labelSmall?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: colorScheme.onSurface,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Icon(
                                      Icons.north_east_rounded,
                                      size: 14,
                                      color: colorScheme.primary,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (_appVersion != null && _appVersion!.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(
                          'v$_appVersion',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurface.withValues(alpha: 0.45),
                            fontSize: 11,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
