---
name: bkash-integration
description: Use when integrating bKash payments (tokenized checkout) into a web or mobile app - payment flow, server-side security, callback handling, and testing in sandbox.
---

# bKash Integration Guide

IMPORTANT: Endpoints, field names, and versions change. Always check the official bKash developer documentation for the current API before writing code, and never invent endpoints.

## General flow (tokenized checkout)
1. **Grant token**: server calls bKash with app key/secret and merchant username/password and receives an `id_token` (and refresh token). Cache it until expiry.
2. **Create payment**: server sends amount, currency `BDT`, intent (`sale`), `merchantInvoiceNumber`, and `callbackURL`. bKash returns a `paymentID` and a `bkashURL`.
3. **Redirect** the customer to `bkashURL`.
4. Customer pays. bKash redirects back to your `callbackURL` with status and `paymentID`.
5. **Execute payment** from the server using `paymentID`.
6. **Query payment** from the server to confirm the final status before delivering goods.

## Security rules
- App key, secret, username, password MUST live only on the server in environment variables. Never in Flutter/JS client code, never in git.
- Never trust the callback query parameters alone. Always confirm with execute/query from your server.
- Generate your own unique `merchantInvoiceNumber` per order; store `paymentID`, `trxID`, amount, status.
- Compare the paid amount with your order amount on the server.
- Make order fulfillment idempotent so a repeated callback does not deliver twice.
- Handle timeouts: if execute fails, query the payment before retrying.

## Architecture for Flutter apps
Flutter app -> your backend -> bKash. The app only opens the `bkashURL` in a webview or browser and listens for your own backend result.

## Testing
- Use the sandbox credentials and test wallets provided by bKash. Test success, cancel, failure, and timeout paths.
- Go live only after your merchant account is approved for production.
