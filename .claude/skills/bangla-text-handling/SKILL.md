---
name: bangla-text-handling
description: Use when processing, storing, searching, truncating, or comparing Bangla (Bengali script) text - Unicode normalization, grapheme clusters, legacy Bijoy/SutonnyMJ text, sorting, and search.
---

# Bangla Text Handling

## Core facts
- Bangla is a complex script. One visible character can be several code points (consonant + hasanta + consonant, vowel signs, nukta).
- `string.length` counts code units or code points, NOT visible characters.

## Rules
1. **Truncate and count by grapheme cluster**, never by index. Dart: `characters` package. JavaScript: `Intl.Segmenter('bn', {granularity: 'grapheme'})`. Python: the `regex` module with `\X`.
2. **Normalize to NFC** before storing, comparing, hashing, or searching. Be aware some Bangla letters (e.g. য়) have both precomposed and decomposed forms, so normalize consistently.
3. **Use UTF-8 everywhere**: database charset `utf8mb4` for MySQL, UTF-8 for files and APIs. Declare `<meta charset="utf-8">` on web pages.
4. **Legacy encodings**: text typed with Bijoy/SutonnyMJ fonts looks like gibberish in Unicode apps. Do not build new features on it. Convert legacy data to Unicode with a vetted converter, then validate by eye.
5. **Search**: normalize both query and data (NFC, strip zero-width joiners unless meaningful, convert Bangla digits to ASCII). Consider phonetic or transliteration search (e.g. "ami" to "আমি") as an optional feature.
6. **Sorting**: use locale-aware collation (`Intl.Collator('bn')`, ICU) rather than raw code point sort.
7. **PDF and image output**: embed a Bangla font and check conjuncts render correctly. Many PDF libraries break Bangla shaping; test early.
8. **Input fields**: do not strip or reorder characters while typing; this breaks IME composition.

## Quick test strings
Use these to test an app: `বাংলাদেশ`, `ক্ষ`, `দুর্ঘটনা`, `স্বাধীনতা`, `কর্মক্ষেত্র`, `য়` vs `য + ়`.
