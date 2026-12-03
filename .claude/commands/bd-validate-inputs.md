---
description: Add Bangladesh-specific input validation (phone, NID format, Bangla digits)
---
Use `bd-phone-validation`, `bd-nid-validation`, and `bangla-text-handling`. Find all forms and API handlers that accept phone numbers, NID, or names. Add normalization (Bangla digits to ASCII) and format validation in one shared util, apply it everywhere, and add tests. Remind me of privacy rules for NID. $ARGUMENTS
