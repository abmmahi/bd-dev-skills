---
name: nagad-integration
description: Use when integrating Nagad merchant payments into an app - general flow, key handling, signature and encryption considerations, and callback verification.
---

# Nagad Integration Guide

IMPORTANT: Follow the official Nagad merchant API documentation and the SDK/sample provided with your merchant onboarding. Do not guess endpoints or payload formats.

## General flow
1. **Initialize**: server sends merchant ID, order ID, and datetime, with sensitive data encrypted using Nagad's public key and a signature created with your merchant private key.
2. **Complete / checkout**: server sends the order amount, challenge, and merchant callback URL, receives a redirect URL for the customer.
3. Customer pays on Nagad. Nagad redirects to your callback URL.
4. **Verify**: server calls the verify/status API with the payment reference and confirms status and amount before fulfilling the order.

## Security rules
- Merchant private key and Nagad public key are kept on the server, loaded from secure storage or environment, never committed.
- Do all RSA encryption/signing on the server using a well-known crypto library; do not implement crypto yourself.
- Never trust the callback parameters alone; verify via API.
- Store order ID, payment reference, amount, status. Use idempotent fulfillment.
- Log request IDs, not keys or sensitive payloads.

## Testing
Use the sandbox environment and test accounts given by Nagad. Test success, cancel, failed, and timeout.
