---
name: flutter-bd-app-starter
description: Use when starting or structuring a Flutter app for Bangladeshi users - project structure, Bangla + English setup, offline-friendly design, low-end device performance, and common local integrations.
---

# Flutter App Starter for Bangladesh

## Design for the real audience
- Many users have low-end Android phones, limited storage, and unstable or expensive mobile data. Keep APK/AAB size small, compress images, lazy load, cache data, and degrade gracefully offline.
- Show clear loading and error states with retry buttons. Avoid huge first-load downloads.
- Support Bangla and English from day one (see bangla-localization).

## Suggested structure
```
lib/
  main.dart
  app/            (app widget, routes, theme)
  core/           (constants, utils, validators, network)
  features/<name>/ (data, domain, presentation)
  l10n/           (app_en.arb, app_bn.arb)
```

## Checklist for a new app
1. Pick one state management approach (Riverpod, Bloc, or Provider) and use it consistently.
2. Set up localization (en, bn) and a Bangla-capable font.
3. Add input validators for phone (bd-phone-validation) and other local formats.
4. Put API base URL and flags in config, not scattered in code.
5. Handle connectivity changes and timeouts in one network layer.
6. Request only the permissions you need, with a clear reason.
7. Test on a low-end device or emulator with a slow network profile.
8. Before release, run the `/bd-release-check` command.

## Payments
Never put gateway secrets in the app. Use a backend (see bkash-integration, nagad-integration, sslcommerz-integration).
