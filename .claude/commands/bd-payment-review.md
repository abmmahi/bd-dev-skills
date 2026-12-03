---
description: Review payment integration code (bKash, Nagad, SSLCOMMERZ) for security mistakes
---
Review the payment code in this project using the `bkash-integration`, `nagad-integration`, `sslcommerz-integration`, and `bd-app-security` skills.

Check: secrets location, server-side verification, amount/currency/order matching, idempotent fulfillment, callback trust, error and timeout handling, logging of sensitive data.

Output a table: Issue | Severity | File:line | Fix. Do not change code unless asked. $ARGUMENTS
