# Contributing

Thanks for helping Bangladeshi developers! Contributions are welcome in English or Bangla.

## Add a skill
1. Create `.claude/skills/<skill-name>/SKILL.md`.
2. Start with this frontmatter:
```
---
name: skill-name
description: Use when ... (one clear sentence on WHEN to use it)
---
```
3. Keep it practical: steps, rules, short code examples.
4. Never invent API endpoints or facts. If unsure, say "check the official docs".
5. No real personal data, keys, or NID numbers anywhere.

## Add a command
Create `.claude/commands/<name>.md` with a `description:` in frontmatter. Use `$ARGUMENTS` for user input.

## Pull requests
- One skill or fix per PR.
- Explain what real problem it solves.
- Defensive security content only.

## Good first issues
Look for the `good first issue` label: new payment gateways, address datasets, Bangla translations of skills, typo fixes.
