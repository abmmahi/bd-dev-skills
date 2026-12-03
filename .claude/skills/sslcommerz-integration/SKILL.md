---
name: sslcommerz-integration
description: Use when integrating the SSLCOMMERZ payment gateway (cards, mobile banking, net banking in Bangladesh) - session init, success/fail/cancel/IPN handling, and server-side validation.
---

# SSLCOMMERZ Integration Guide

Check the official SSLCOMMERZ developer docs for current URLs and parameters. Use the sandbox first.

## Flow
1. **Create a session** from your server with store ID, store password, total amount, currency (`BDT`), your unique `tran_id`, success/fail/cancel URLs, an IPN URL, and customer and product info.
2. The response contains a gateway page URL. Redirect the customer there.
3. Customer pays; the gateway redirects to your success, fail, or cancel URL (usually via POST) and also calls your **IPN** endpoint.
4. **Validate** the payment on the server with the validation API using `val_id`. Check status, `tran_id`, amount, and currency match your order.
5. Mark the order paid only after validation succeeds.

## Rules
- Store ID and password are server-side secrets in environment variables.
- Never mark an order paid because the browser landed on the success URL.
- IPN and success redirect can both arrive; make processing idempotent.
- Keep a payments table with `tran_id`, `val_id`, amount, status, raw validated response.
- Handle refunds and failed/cancelled orders explicitly.
