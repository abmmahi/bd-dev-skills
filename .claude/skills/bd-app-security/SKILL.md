---
name: bd-app-security
description: Use for a defensive security review of apps serving Bangladeshi users - secrets, OTP abuse, payment callbacks, personal data (NID, phone), and mobile app hardening. Defensive only.
---

# Defensive Security Checklist

This skill is for securing your OWN code. Do not use it to attack systems you do not own or have written permission to test.

## Secrets
- No API keys, gateway passwords, keystores, or `.env` files in git. Check history, not just the current tree.
- Mobile app binaries can be decompiled: never ship server secrets in the app.
- Rotate any secret that was ever committed.

## Authentication and OTP
- Rate limit OTP send and verify per number and per IP; expire codes; limit attempts; do not reveal whether an account exists.
- Hash passwords with a modern algorithm (argon2 or bcrypt). Never store plain text.

## Payments
- Verify every payment server-side with the gateway API; compare amount, currency, order ID.
- Idempotent fulfillment; signed or verified callbacks where the gateway supports it.

## Personal data
- Minimize collection (NID, phone, address). Encrypt sensitive fields at rest; mask in UI and logs.
- Provide a deletion/export path and a privacy policy.

## API and backend
- Validate input on the server even if the app validates it.
- Use parameterized queries; return generic error messages; add auth to every non-public endpoint and check object ownership (no user can read another user's order by changing an ID).
- Use HTTPS only; set sensible CORS rules.

## Mobile
- Use secure storage for tokens. Turn off debug logs in release. Consider obfuscation (`--obfuscate`) for Flutter release builds.

## Dependencies
- Run the ecosystem audit tool (`npm audit`, `flutter pub outdated`, `pip-audit`) regularly.
