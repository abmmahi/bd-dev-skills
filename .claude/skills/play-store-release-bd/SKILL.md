---
name: play-store-release-bd
description: Use when preparing a Flutter or Android app for Google Play release - signing, app bundle, versioning, store listing, privacy policy, and data safety form.
---

# Google Play Release Checklist (Flutter)

Check the current Google Play requirements (target API level, policy changes) before each release; they change yearly.

## Build
1. Update `version: x.y.z+build` in `pubspec.yaml`; increase the build number each upload.
2. Create an upload keystore once with `keytool`. Back it up safely. Losing it makes updates painful. Never commit it.
3. Create `android/key.properties` (gitignored) and wire signing in `android/app/build.gradle`.
4. Build: `flutter build appbundle --release` (add `--obfuscate --split-debug-info=build/symbols` if wanted).
5. Test the release build on a real device, not only debug.

## App config
- Unique `applicationId`, correct app name and launcher icon, adaptive icon.
- Remove unused permissions; confirm internet permission exists in the release manifest.
- Make sure the target SDK meets the current Play requirement.

## Store listing
- Short and full description, screenshots (phone), feature graphic, icon.
- Add Bangla and English listings if your users are bilingual.
- Privacy policy URL is required if you handle personal data.
- Complete the Data safety form honestly and the content rating questionnaire.

## After upload
- Use internal testing, then closed testing, then production rollout (staged).
- Watch crash reports and reviews, and reply to users.
