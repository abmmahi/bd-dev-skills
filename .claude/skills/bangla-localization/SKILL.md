---
name: bangla-localization
description: Use when adding Bangla (bn) language support to a Flutter, web, or backend app - locale setup, Bangla digits, date/number formatting, fonts, and translation file structure.
---

# Bangla Localization

## When to use
The user wants an app to support Bangla (bn_BD), switch between Bangla and English, or show Bangla digits, dates, and currency.

## Flutter checklist
1. Add dependencies: `flutter_localizations` (sdk: flutter), `intl`.
2. Enable `generate: true` in `pubspec.yaml` and create `l10n.yaml`.
3. Create `lib/l10n/app_en.arb` and `lib/l10n/app_bn.arb`. Keys must be identical in both files.
4. Set `supportedLocales: [Locale('en'), Locale('bn')]` and the three localization delegates in `MaterialApp`.
5. Store the chosen locale (e.g. shared_preferences) and rebuild `MaterialApp` when it changes.
6. Use a Bangla-capable font (Noto Sans Bengali, Hind Siliguri, or Tiro Bangla). Test every screen with long Bangla text, since conjunct letters are taller than Latin text and get clipped by fixed heights.

## Digits, dates, currency
- Bangla digits are U+09E6 to U+09EF (০১২৩৪৫৬৭৮৯).
- Prefer `intl` (`NumberFormat`, `DateFormat`) with the `bn` locale. Verify the output on a real device, because digit behavior can differ by platform and package version.
- If you need a manual converter, map each ASCII digit to its Bangla digit and keep it in one util file.
- Currency: use the taka sign `৳`. Format as `৳ ১,২৫০` or `৳ 1,250` depending on locale. Lakh/crore grouping (12,34,567) is the local convention; use `NumberFormat.decimalPattern('bn_BD')` or `NumberFormat.currency(locale: 'bn_BD', symbol: '৳')` and check the grouping.
- Bangla months and weekdays come from `DateFormat` with `bn` locale after `initializeDateFormatting('bn')`.

## Rules
- Never hardcode user-facing strings. Always go through the localization class.
- Never store Bangla digits in the database or send them to APIs. Store ASCII/numeric types, convert only for display.
- Accept Bangla digits in user input fields and normalize to ASCII before validation.
- Do not translate word-for-word. Use natural Bangla for UI (e.g. "সংরক্ষণ করুন" for Save), and keep brand names and technical terms like OTP, PDF in English if that is what users expect.
