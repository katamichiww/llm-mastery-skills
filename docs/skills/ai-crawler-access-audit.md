# ai-crawler-access-audit

**Stage:** 0 Crawl  
**Distilled from:** Stephen Burns; Rahul Sengupta; Marc Moeller; Jeremy Burgos (LLM Mastery 4.0, Chiang Mai, Nov 2026)  
**Skill file:** [`skills/ai-crawler-access-audit/SKILL.md`](../../skills/ai-crawler-access-audit/SKILL.md)

## What it does

Tests whether AI crawlers can actually reach and read a site through three gates (robots.txt, the edge firewall, rendering), checks Common Crawl presence and verifies bots are real.

## When to use it

- A strong brand is missing from AI answers
- The site sits behind Cloudflare or another CDN
- Before any content work

## Try it

```
Audit AI crawler access for example.com. Test the home, pricing and top service pages as GPTBot, ClaudeBot, CCBot, OAI-SearchBot and ChatGPT-User.
```

## What you get back

Per-gate verdicts, a status table per page and bot, Common Crawl capture history and an ordered fix list.

## Works well with

- [`entity-and-schema-audit`](entity-and-schema-audit.md)
- [`agent-readiness-check`](agent-readiness-check.md)
