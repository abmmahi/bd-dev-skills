---
name: bd-phone-validation
description: Use when validating, formatting, or normalizing Bangladeshi mobile phone numbers (+880, 01XXXXXXXXX) in forms, APIs, OTP flows, or databases.
---

# Bangladesh Phone Number Validation

## Format
- Local mobile format: `01XXXXXXXXX` (11 digits). The third digit is 3 to 9 for mobile operators.
- International: `+8801XXXXXXXXX` (also written 8801XXXXXXXXX).
- Operator prefixes change over time (013 to 019 are used for mobile). Do not hardcode operator names from prefixes unless the user asks; it is not reliable because of number portability.

## Regex
```
^(?:\+?88)?01[3-9]\d{8}$
```

## Normalize to one canonical form
1. Convert Bangla digits to ASCII first.
2. Remove spaces, dashes, parentheses.
3. Strip leading `+88` or `88` so you get `01XXXXXXXXX`, or store as `+8801XXXXXXXXX`. Pick ONE canonical form and use it in the database.
4. Validate with the regex.

## Example (JavaScript)
```js
function normalizeBdPhone(input) {
  const bn = '০১২৩৪৫৬৭৮৯';
  let s = String(input).replace(/[০-৯]/g, d => bn.indexOf(d)).replace(/[\s\-()]/g, '');
  s = s.replace(/^(\+?88)/, '');
  return /^01[3-9]\d{8}$/.test(s) ? s : null;
}
```

## Rules
- Format validation does not prove the number exists. For ownership, use an OTP.
- OTP flows must have: expiry (e.g. 5 minutes), max attempts, resend cooldown, and per-number and per-IP rate limits.
- Never log full phone numbers in production logs; mask as `017****1234`.
- Do not send SMS to unverified numbers in bulk. Check local SMS gateway rules and user consent.
