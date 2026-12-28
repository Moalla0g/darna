# Changelog

All notable changes to **Darna** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-12-28

### Added
- **ESP32 Door Controller (`backend/`):** Arduino/PlatformIO firmware with HTTP API (`/api/v1/door/open`, `/api/v1/setup/register`, `/api/v1/auth/verify`, `/api/v1/devices`, `/api/v1/devices/register`, `/api/v1/devices/revoke`), NVS-backed SHA-256 device token storage, one-time serial bootstrap token, and servo sweep (`GPIO 13`) with 5-second cooldown.
- **Flutter Android App (`frontend/`):** Initial setup flow, one-tap **Open Door** action with live status chip, and haptic feedback on door actions.
- **Session-Based PIN Authentication:** Local 4-digit PIN gate (`DOOR_PIN` via `.env`) stored in runtime memory only, with a 5-attempt / 30-second lockout cooldown and manual **Lock Session** control in Settings.
- **Authorized Devices Management:** Register new phones, display/copy/share full 64-character pairing tokens, and revoke device access end-to-end on the ESP32.
- **Multi-Language Support:** English, French, and Arabic localization using `flutter_localizations` and `.arb` files (`flutter gen-l10n`), including automatic Arabic RTL layout.
- **Theming & UI:** Material 3 light and dark themes, custom app launcher icon, dynamic version display, and Settings footer with external GitHub link (`url_launcher`).
- **CI:** GitHub Actions workflow (`flutter-ci.yml`) running `flutter analyze`, `flutter test`, and split-ABI release APK builds.

### Security
- Scoped Android cleartext HTTP traffic exclusively to the ESP32 static IP (`192.168.1.200`) via `network_security_config.xml` with global cleartext disabled.
- Encrypted on-device storage for the phone's bearer token via `flutter_secure_storage`.

[Unreleased]: https://github.com/Moalla0g/darna/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/Moalla0g/darna/releases/tag/v1.0.0
