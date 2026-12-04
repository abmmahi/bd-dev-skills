# bd-dev-skills 🇧🇩

**A Claude Code skill pack for Bangladeshi developers** - Bangla localization, bKash / Nagad / SSLCOMMERZ payment guides, phone and NID handling, Flutter starter, Play Store release checklist, and defensive security review.

**12 skills · 6 slash commands · MIT license · Bangla + English**

[বাংলা পড়ুন](#বাংলা)

---

## Why?
Generic AI coding tools do not know local needs: Bangla digits and fonts, `01XXXXXXXXX` phone numbers, local payment gateways, taka formatting, low-end devices. This pack teaches Claude Code those things so you get better results, faster.

## Install

**Global (all projects):**
```bash
git clone https://github.com/abmmahi/bd-dev-skills.git
cd bd-dev-skills
./install.sh
```

**Only the current project:**
```bash
/path/to/bd-dev-skills/install.sh --project
```

Restart Claude Code after installing.

## Skills

| Skill | What it helps with |
|---|---|
| bangla-localization | bn locale, digits, dates, taka, fonts (Flutter/web) |
| bangla-text-handling | Unicode, grapheme clusters, Bijoy legacy text, search, sorting |
| bd-phone-validation | +880 / 01XXXXXXXXX validation, OTP rules |
| bd-nid-validation | NID format check + privacy rules |
| bkash-integration | bKash tokenized checkout flow + security |
| nagad-integration | Nagad flow, keys, verification |
| sslcommerz-integration | SSLCOMMERZ session, IPN, validation |
| bd-address-data | Division/district/upazila data model + UX |
| flutter-bd-app-starter | Structure and checklist for Flutter apps |
| bd-app-security | Defensive security checklist |
| play-store-release-bd | Google Play release checklist |
| bangla-docs-writer | Bangla and bilingual documentation |

## Slash commands

| Command | What it does |
|---|---|
| /bn-localize | Add Bangla localization to your project |
| /bd-payment-review | Security review of payment code |
| /bd-validate-inputs | Add phone/NID/Bangla-digit validation |
| /bn-readme | Generate a bilingual README |
| /bd-release-check | Pre-release checklist for Android/Flutter |
| /bn-explain | Explain code or errors in simple Bangla |

## Important notes
- Payment gateway APIs change. These skills describe the general flow and security rules; always confirm details in the official documentation.
- NID validation here is **format only**, not identity verification.
- Security content is **defensive** and for your own applications.

## Contributing
See [CONTRIBUTING.md](CONTRIBUTING.md). New skills, fixes, and Bangla translations are welcome.

## License
MIT

---

## বাংলা

**bd-dev-skills** হলো বাংলাদেশি ডেভেলপারদের জন্য একটি Claude Code skill pack। এতে আছে 12 টি skill এবং 6 টি slash command।

### কেন?
সাধারণ AI টুল বাংলা ডিজিট, বাংলা ফন্ট, `01XXXXXXXXX` ফোন নম্বর, বিকাশ/নগদ/SSLCOMMERZ পেমেন্ট, টাকার ফরম্যাট - এগুলো ঠিকভাবে বোঝে না। এই pack Claude Code কে সেগুলো শেখায়।

### ইনস্টল
```bash
git clone https://github.com/abmmahi/bd-dev-skills.git
cd bd-dev-skills
./install.sh
```
ইনস্টলের পর Claude Code রিস্টার্ট করুন।

### স্কিলসমূহ

| স্কিল | কী কাজে লাগে |
|---|---|
| bangla-localization | `bn` লোকেলের জন্য অঙ্ক, তারিখ ও টাকার বিন্যাস এবং Flutter ও ওয়েবের ফন্ট |
| bangla-text-handling | ইউনিকোড, গ্রাফিম ক্লাস্টার, বিজয়ের পুরোনো এনকোডিংয়ের লেখা, খোঁজ ও সাজানো |
| bd-phone-validation | `+880` / `01XXXXXXXXX` ফরম্যাটের ফোন নম্বর যাচাই এবং OTP ব্যবহারের নিয়ম |
| bd-nid-validation | NID নম্বরের ফরম্যাট যাচাই এবং গোপনীয়তা রক্ষার নিয়ম |
| bkash-integration | bKash-এর টোকেনভিত্তিক চেকআউটের ধাপ ও নিরাপত্তা |
| nagad-integration | Nagad পেমেন্টের ধাপ, কী ব্যবস্থাপনা ও যাচাই |
| sslcommerz-integration | SSLCOMMERZ-এর সেশন, IPN ও পেমেন্ট যাচাই |
| bd-address-data | বিভাগ, জেলা ও উপজেলার তথ্যের কাঠামো এবং ঠিকানা ফর্ম ব্যবহারের অভিজ্ঞতা |
| flutter-bd-app-starter | Flutter অ্যাপের কাঠামো ও করণীয়ের তালিকা |
| bd-app-security | অ্যাপ সুরক্ষার জন্য করণীয়ের তালিকা |
| play-store-release-bd | Google Play-তে অ্যাপ প্রকাশের করণীয় তালিকা |
| bangla-docs-writer | বাংলায় ও দুই ভাষায় ডকুমেন্টেশন লেখা |

### ব্যবহার
Claude Code এ গিয়ে লিখুন:
- `/bn-localize` - প্রজেক্টে বাংলা ভাষা যোগ করতে
- `/bd-payment-review` - পেমেন্ট কোডের নিরাপত্তা রিভিউ
- `/bd-release-check` - Play Store এ দেওয়ার আগে চেকলিস্ট
- `/bn-explain` - কোড বা এরর সহজ বাংলায় বুঝতে

### সতর্কতা
- পেমেন্ট গেটওয়ের API বদলাতে পারে, তাই অফিশিয়াল ডকুমেন্টেশন দেখে নিন।
- NID যাচাই শুধু ফরম্যাট চেক, আসল পরিচয় যাচাই নয়।
- নিরাপত্তা অংশ শুধু নিজের অ্যাপ সুরক্ষার জন্য।

### অবদান রাখুন
[CONTRIBUTING.md](CONTRIBUTING.md) দেখুন। নতুন skill, ভুল সংশোধন, বাংলা অনুবাদ - সবই স্বাগত।
