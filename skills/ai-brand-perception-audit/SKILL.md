---
name: ai-brand-perception-audit
description: Find out what AI engines believe about a brand and where it is wrong. Build a signed-off truth notebook, interrogate every engine like a buyer, list the truth gaps, diagnose which break in the recommendation chain is costing recommendations (unclear claim, unproven, distorted perception, unqualified fit), and plan fixes from owned pages outward. Use when AI describes a brand wrongly, negatively or vaguely, recommends a competitor instead, or before repositioning a brand for AI search.
---

# AI brand perception audit

AI has no opinion about your brand. It summarises what it found. It rarely trashes a brand (negative descriptions were under 1% of over a million brand ratings in one dataset shown at LLM Mastery); it quietly recommends someone else. And it picks up news fast: one cosmetics brand went from "legit and well regarded" to "gone bust" in AI answers within days of a news story.

## Inputs

- Brand, website, category, main competitors, markets.
- The people who can sign off facts (founder, product, legal, compliance).

## Step 1: Truth notebook

List the facts the business stands behind: what you do, who for, where, prices, hours, licences, founding facts, proof points, differentiators. The business signs off each one. This is the reference for every check below and for `ai-info-page`.

## Step 2: Positioning homework

Write one sentence: **"[Brand] is a [category] for [segment] that [attribute]."** Then check three things across engines: does AI know it, does AI say it consistently, does AI say it favourably? Buyers now give AI their full situation (budget, constraints, use case), so AI recommends the brand that clearly fits that context. Depth in one niche beats thin coverage of twenty.

## Step 3: Interrogate every engine

Ask like a buyer would, on each engine you track:
- "What is [Brand]?" / "Is [Brand] legit / safe / a good company?"
- "[Brand] vs [Competitor]" / "What are the risks of [Brand product]?"
- Category prompts where you should appear: "Best [category] for [segment] in [market]".

Record what AI praises, what it criticises, what it gets wrong, and which sources it cites for each.

## Step 4: Find the truth gaps and the break in the chain

Compare answers with the truth notebook. Then diagnose which break applies:

| Break | Symptom | Typical fix |
|-------|---------|-------------|
| Claim: unclear | AI can't say who you're for or what you're best at; describes you as one of dozens. | Sharpen positioning; lead homepage and product pages with who it's for and why you. |
| Proof: unproven | Positioning is clear but too few sources back it; broader rivals win. | Earn independent mentions (`independent-confirmation-plan`); original research; reviews that mention the strength. |
| Perception: distorted | AI's picture is wrong, outdated or tilted negative ("too pricey", "9 to 5"). | Correct the facts on your own pages first; answer the threads and reviews repeating the old story with dated facts. |
| Fit: unqualified | Trusted in general but missing for a specific context (enterprise security, a degree type, a state). | Publish the proof for that context (certifications, trust center, case studies) and get listed where that context is ranked. |

Also check for **answer patterns** in high-stakes categories (finance, health, legal): if AI cannot verify a licence or key fact, it lists risks and the buyer walks away. Publishing the licence and the facts AI looks for (auditor, structure, regulator register link) on your own site changes the pattern.

## Step 5: Fix the source

Own pages first (homepage, product, pricing, help centre, about, AI info page), then profiles you control, then third parties. Keep one version of the facts everywhere.

## Step 6: Monitor and re-ask

Re-ask the same prompts on a schedule, not once. Watch for news events: track mentions of the brand in news and re-check AI answers quickly after any story.

## Output format

```
Truth notebook (signed-off facts)
Positioning sentence + does AI know it / say it consistently / say it favourably
| Prompt | Engine | What AI said | Correct? | Sources cited | Gap |
Break in the chain: Claim / Proof / Perception / Fit, with evidence
Fix plan: own pages -> owned profiles -> third parties, with owners and dates
Re-ask schedule
```

## Rules

- Correct with facts, never with spin or fake reviews.
- Respond to negative threads as the brand, openly, with dated facts.
- If something negative is true, fix the thing, then publish that it was fixed.

Source: Margarita Loktionova (Recommendation Chain, positioning homework, WorkLounge and Relay examples); Rahul Sengupta (citing S. Toth's Trust Alignment Framework; Adorn and Optus examples); Oliver Pechter (answer patterns, publish licences); Robert Niechciał (sentiment data). LLM Mastery 4.0, Chiang Mai, Nov 2026.
