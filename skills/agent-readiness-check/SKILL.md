---
name: agent-readiness-check
description: Check whether AI agents (shopping agents, browsing agents, booking agents) can find, read and complete actions on a site. Consistent product data across site, feed and Merchant Center, prices in the HTML, machine-readable discovery files, and forms an agent can fill. Use when someone asks if their store or site is ready for AI agents, agentic commerce, or why agents can't buy or book from them.
---

# Agent readiness check

Agent traffic is rising fast and shopping agents shortlist only a few stores, preferring well-known ones with clean data. If an agent cannot read your price or finish your form, it moves on to a store it can.

## Checks

**1. Can the agent find and read the page?**
Run `ai-crawler-access-audit` first. Then confirm the price, stock, product name and key specs are in the raw HTML of product templates.

**2. Is product data identical everywhere?**
Price, stock and product facts must match across site, product feed, Google Merchant Center and marketplaces. Mismatches lose the shortlist.

**3. Discovery files.**
- An AI info page of signed-off company facts (`ai-info-page`).
- An agent sitemap listing machine-readable pages, and markdown versions where the CDN supports it.
- For e-commerce, a Universal Commerce Protocol (UCP) style manifest telling shopping agents what the store supports. Many hosted platforms ship one by default; custom builds rarely do. Treat platform files as the floor and spend effort on product data.

**4. Can an agent finish the form?**

| Test | How | Effort |
|------|-----|--------|
| Tap targets 24x24 px or more | Lighthouse tap-target audit | Varies |
| A label on every field | Lighthouse accessibility audit | 15 to 30 min per form |
| Real buttons, not clickable divs | Walk the accessibility tree | 30 to 60 min |
| No invisible overlays | Inspect empty high z-index layers | 30 min |

Run an AI agent through the top three forms (quote, booking, checkout) before every release.

**5. Information agents need.** Numbers, stats, pricing, ICP, policies (shipping, returns, warranty), hours and service areas, stated plainly.

## Output format

```
Site / templates tested / date
| Check | Status | Evidence | Fix | Effort |
Agent walk-through results for top 3 forms
Priority fixes (data consistency and prices in HTML first)
```

## Rules

- Accessibility work and agent readiness overlap almost entirely. Sell and ship them together.
- Re-test every release. Rebuilds and migrations are where agent readiness quietly breaks.

Source: Rahul Sengupta (Convert stage: agent-ready forms, UCP, feed consistency; citing Profound and Suganthan Mohanadasan's AI Agent Ready Checklist); Jabez Reuben (on-page essentials for agents). LLM Mastery 4.0, Chiang Mai, Nov 2026.
