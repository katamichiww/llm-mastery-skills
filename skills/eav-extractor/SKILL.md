---
name: eav-extractor
description: List every fact a page states as an entity / attribute / value triple with the source sentence, then compare against other pages on the same topic and tag each fact CONFIRMED, ALONE or CONFLICT. The ALONE list becomes the outreach list. Use when someone asks what a page actually claims, which of their facts AI can verify, or where to get independent confirmation.
---

# EAV extractor

AI tends to trust facts that several independent sources state in detail. A fact only you state is a fact AI cannot verify. This skill lists what a page claims, one fact per row, and checks which ones other sources back up.

## Inputs

- Your page (text or markdown).
- Two or more other pages on the same topic: competitors, reviews, editorial pages, ideally the pages AI already cites for the question.

If only your page is given, extract the facts and stop before tagging. Ask for comparison pages.

## Method

1. **Extract** every factual claim on your page as a triple: Entity / Attribute / Value. Keep the exact sentence it came from. One fact per row. Skip opinions and marketing adjectives unless they are framed as fact.
2. **Extract** the same way from each comparison page.
3. **Match** facts across pages on entity and attribute. Values that agree in substance count as a match.
4. **Tag** each of your facts:
   - `CONFIRMED`: at least one independent source states the same thing.
   - `ALONE`: no other source states it.
   - `CONFLICT`: another source states a different value.
5. Count how many of the comparison pages state each fact.

## Output format

```
Your page: <title>   Compared with: <n pages, listed>

| # | Entity | Attribute | Value | Tag | Sources agreeing | Quote from your page |
|---|--------|-----------|-------|-----|------------------|----------------------|

Totals: N facts. X confirmed, Y alone, Z conflict.

Conflicts to resolve first: ...
Outreach list (your most specific ALONE facts): top 3 to 5, with the kind of source that could confirm each.
```

## What to do with the result

- **Conflicts:** check which value is true. Fix your page or ask the other source to correct theirs.
- **Alone, specific facts:** these are the outreach list. Pick your three most specific facts and get one independent source (editor, review site, partner, industry body) to state each, in their own words. See `independent-confirmation-plan`.
- Copies of the same text on many sites do not count as confirmation. Independent sources agreeing on specifics do.

## Rules

- Prevalence is not truth. A fact stated by 5 of 7 pages can still be wrong. Flag anything that looks doubtful.
- Quote the source sentence for every fact so a person can check it.
- A person checks every fact before anything ships.

Source: method shown by Robert Niechciał (SensAI) at LLM Mastery 4.0, Chiang Mai, Nov 2026, citing Jiang, Feng and Mehta, "Incentive-Aligned Multi-Source LLM Summaries" (arXiv 2509.25184), where sources that confirm each other on specifics produced far more correct answers than majority vote.
