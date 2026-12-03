---
name: bd-address-data
description: Use when building address forms or data models for Bangladesh - division, district, upazila/thana, union, post code, and Bangla/English names.
---

# Bangladesh Address Handling

## Hierarchy
Division > District > Upazila (or Thana in metro areas) > Union / Ward > Village / Road / House.

## Data model advice
- Store each level as its own table or a tree with `id`, `parent_id`, `name_en`, `name_bn`.
- Do not store the whole address as one free-text string only. Keep structured fields plus an optional "address line".
- Include `post_code` as a string (leading zeros and format vary), not an integer.
- Keep both English and Bangla names; show based on the app locale.
- Administrative units change over time. Use a maintained open dataset, pin its version, and tell users how to update it. Do not type the list from memory.

## UX rules
- Cascading dropdowns: pick division, then district, then upazila. Allow search inside dropdowns.
- Provide a "not listed" fallback to type manually.
- Accept Bangla or English input and normalize for search.
- For delivery apps, also ask for a landmark and phone number (see the bd-phone-validation skill).
