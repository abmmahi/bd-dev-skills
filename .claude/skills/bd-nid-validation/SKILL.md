---
name: bd-nid-validation
description: Use when a Bangladeshi app needs to validate the FORMAT of a National ID (NID) number or handle NID data safely. Format check only, not identity verification.
---

# Bangladesh NID Handling

## What you can do
- Check the **format** only. NID numbers are 10 digits (smart card), 13 digits (older), or 17 digits (older, with a 4-digit birth year prefix).
- Digits only; convert Bangla digits to ASCII first.

```js
const isNidFormat = n => /^(\d{10}|\d{13}|\d{17})$/.test(n);
```

## What you must not claim
- A valid format does NOT mean the NID is real or belongs to the person. Real verification must go through an authorized government or licensed e-KYC channel. Do not scrape or use unofficial APIs.

## Privacy rules (important)
1. Collect NID only if there is a real legal or business need. Prefer not to collect it.
2. Never store NID in plain text. Encrypt at rest; limit access.
3. Never put NID in URLs, analytics, crash reports, or logs. Mask when displaying (`******1234`).
4. Never commit real NID numbers or test data derived from real people to a repository.
5. Add a clear privacy notice and a deletion path.
6. For test data, use obviously fake numbers (e.g. `1234567890`).
