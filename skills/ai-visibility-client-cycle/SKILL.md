---
name: ai-visibility-client-cycle
description: Run a 28-day Track, Fix, Report cycle for an AI search client. Baseline unbranded prompts in week 1, close gaps against the businesses AI recommends in weeks 2 and 3, and report in the owner's words in week 4. Then repeat. Use when an agency or consultant needs a repeatable AI visibility service, a client report, or a competitor gap analysis for AI answers.
---

# AI visibility client cycle (28 days)

A method you can promise a client: record what the assistants say today, log every change, measure the same prompts again, and show what changed in words the owner understands.

## Week 1: Track

1. Build or reuse the prompt set from `ai-visibility-baseline` (25 unbranded prompts minimum, 3 runs each, across ChatGPT, Google AI Mode, AI Overviews, Gemini, Perplexity, Copilot, Claude).
2. Record four numbers: mention rate, citation rate, share of voice, conversions (calls, forms, chats, bookings, purchases from analytics).
3. Note what each data source cannot show:
   - Search Console: impressions in Google AI features, not clicks from them.
   - Bing Webmaster Tools: Copilot citations, not clicks.
   - Analytics: AI referrer visits, but untagged visits land in Direct. Treat Direct as a possible undercount.
4. Start both change logs (yours and the platforms').

## Weeks 2 and 3: Fix

**A. Can AI bots reach the page?** Run `ai-crawler-access-audit`. Allowed in robots.txt is not the same as reachable. The fix is often a firewall rule.

**B. Competitor gap analysis.** List every business the answers recommended. Count how often each appeared per engine. Check the top ones against the client on:

| Check | Client | Competitor A | Competitor B |
|-------|--------|--------------|--------------|
| Crawlable by AI bots | | | |
| Direct answer up top | | | |
| Answers the prompt's specifics (service, location, urgency, price) | | | |
| Trust signals (reviews, licences, credentials) | | | |
| Consistent listings (name, address, phone, hours) | | | |
| Visible updated date | | | |

**C. What did the answer use?** For each prompt, map what the user asked to what the answer used. Example: "water heater" matched the business's stated specialty; "today" matched listed hours and reviews mentioning same-day work; "what should it cost" came from a directory because no business published a price. Each gap is a fix: say what you do, keep hours right, publish prices or ranges, earn reviews that mention the job.

**D. The sites AI cites.** Run `citation-source-map` on the prompt log. Directories, review platforms, video, community threads and comparison pages are where to earn a place.

## Week 4: Report

Answer three owner questions, each with before, after and change:

1. **Do we show up when someone asks?** Mention rate, citation rate, share of voice.
2. **Did it send anyone to us?** Sessions from AI assistants (with the Direct caveat).
3. **Did they call, chat, book or buy?** Conversions, and where they came from.

Keep the original prompts so before and after compare. Add new prompts alongside, never instead. Then the next 28 days start.

## Turning it into a service

- **Prospect:** a free snapshot of where a local business stands, what blocks AI bots, who gets recommended over them. Let them see the value before the price.
- **Baseline:** the first paid piece.
- **Ongoing:** new fixes every cycle, more prompts as the business grows, a report or live dashboard.

## Output format

A one-page report per cycle: the three questions with numbers, the fixes shipped (from your change log), platform changes that may explain movement, and the plan for the next 28 days.

Source: Jeremy Burgos (HighLevel), "How to track, fix and report AI visibility for a client", LLM Mastery 4.0, Chiang Mai, Nov 2026.
