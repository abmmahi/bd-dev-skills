---
name: nextjs-bangla-localization
description: Use when adding Bangla translations, Bangla web fonts, or locale-aware number, date, and currency formatting to a Next.js or React application.
---

# Next.js and React Bangla Localization

## When to use

Use this skill for a Next.js App Router, Pages Router, or existing React app that needs English/Bangla UI, Bangla-capable fonts, or Bangladeshi number and date formatting. For Flutter, use `bangla-localization` instead.

## Choose the translation setup

- For a new Next.js App Router project with locale-prefixed routes, use `next-intl` and follow its current App Router guide: <https://next-intl.dev/docs/getting-started/app-router/with-i18n-routing>.
- For an existing React application, or a project already using `react-i18next`, use `react-i18next` and its official guide: <https://react.i18next.com/>.
- Do not copy configuration from an older Next.js version without checking the installed version. Middleware, request configuration, and server/client provider APIs change between releases.

Keep `en` and `bn-BD` messages in separate JSON files with identical keys. For example:

```text
messages/
  en.json
  bn-BD.json
```

```json
{
  "checkout": {
    "title": "Checkout",
    "submit": "Place order"
  }
}
```

The Bangla file must preserve the same nesting and placeholders:

```json
{
  "checkout": {
    "title": "চেকআউট",
    "submit": "অর্ডার করুন"
  }
}
```

With `next-intl`, use the server APIs in Server Components and `useTranslations` in Client Components according to the installed version's documentation. Use its locale-aware navigation helpers when routes are localized. With `react-i18next`, keep the i18n instance initialized on the client and follow the library's SSR guidance rather than sharing mutable request state between users.

## Load a Bangla font with next/font

Use a font that includes Bengali glyphs, such as Noto Sans Bengali or Hind Siliguri. Confirm the available subsets and weights for the chosen font in the Next.js font documentation: <https://nextjs.org/docs/app/api-reference/components/font>.

```tsx
import { Noto_Sans_Bengali } from 'next/font/google';

const bangla = Noto_Sans_Bengali({
  subsets: ['bengali'],
  display: 'swap',
  variable: '--font-bangla',
});

// Add bangla.variable to the <html> or <body> class in the root layout.
// In CSS, keep a Latin/system fallback after the variable:
// body { font-family: var(--font-bangla), system-ui, sans-serif; }
```

Next.js downloads and self-hosts the font at build time. Check the production build if the selected font requires a weight or subset not shown in this example. Test conjunct letters and long Bangla labels at mobile widths; fixed-height buttons and navigation can clip text even when the font loads correctly.

## Format numbers, dates, and currency for display

Use the browser or Node ICU APIs instead of manually converting every digit:

```ts
const numberFormat = new Intl.NumberFormat('bn-BD');
const currencyFormat = new Intl.NumberFormat('bn-BD', {
  style: 'currency',
  currency: 'BDT',
  currencyDisplay: 'narrowSymbol',
});
const dateFormat = new Intl.DateTimeFormat('bn-BD', { dateStyle: 'long' });

numberFormat.format(1250);       // ১,২৫০ in a current ICU runtime
currencyFormat.format(1250);     // Bangla digits and the taka symbol
dateFormat.format(new Date());   // Bangla month and digits when ICU data is available
```

Verify the exact currency placement and date output in the target browsers and Node version. Store prices as numeric values, dates as ISO strings or timestamps, and API payloads with ASCII digits. Formatting is for display only.

When Bangla digits are accepted in a form, normalize them before validation or submission:

```ts
export function banglaToAsciiDigits(value: string): string {
  return value.replace(/[০১২৩৪৫৬৭৮৯]/g, (digit) =>
    String(digit.charCodeAt(0) - '০'.charCodeAt(0)),
  );
}
```

## Verification checklist

1. Compare English and Bangla message keys recursively and fail on missing or extra keys.
2. Check every page in both locales, including validation errors, empty states, and long button labels.
3. Reload deep links and confirm the locale and `<html lang>` remain correct.
4. Test number, currency, and date output in the browsers and Node version used by the project.
5. Submit Bangla digits in phone and amount fields and confirm the API receives ASCII digits.
6. Run the project's lint, type-check, tests, and production build.
