---
name: entity-and-schema-audit
description: Check that AI can tell exactly who a brand is. One entity across its sites, socials, registries, Wikidata and Knowledge Panel, separated from namesakes, sister companies and other markets, using Organization schema (legalName, sameAs, areaServed, parentOrganization), freshness signals and a plain FAQ that says who you are not. Use when AI confuses a brand with another company, recommends it in the wrong market or state, blends sub-brands, or when setting up schema for AI search.
---

# Entity and schema audit

AI ranks a brand as one entity spread across many sites. When the signals are weak, it blends namesakes, credits the wrong sister company or guesses where you operate. In one audit shown at LLM Mastery, an insurer ranked #1 on Google in every state but AI recommended it mostly in its home state: the site had no areaServed, product pages carried no Organization markup, and a same-name sister organisation declared a home-state service area.

Schema does not appear to raise citation rates on its own. Its job here is identity: telling AI who you are and what is yours.

## Inputs

- Brand name, legal name, registration number (for example ABN, UEN, SSM), HQ address.
- All official sites, sub-brands, parent company, markets served.
- Official social profiles and registry entries.

## Method

1. **Ask the engines who you are.** "Is <brand> legit in <market>?", "What does <brand> do?", "Who owns <brand>?". Note any namesake confusion or wrong market.
2. **Check the knowledge layer:** Google Knowledge Panel, Wikidata entry, Wikipedia (if any). Do they exist, and do they point to the right sites?
3. **Check Organization schema** on the homepage and on key product and service pages:
   - `name`, `legalName`, `logo`, `url`
   - `sameAs`: every official site, social profile, registry entry and the Wikidata item. These tie the scattered pages into one entity.
   - `areaServed`: every market you operate in.
   - `parentOrganization` / `subOrganization`: how brands relate. Without it, AI blends them or credits the wrong one.
   - `address`, identifiers (registration numbers).
4. **Separate markets:** hreflang, local pages and one profile per real location.
5. **Freshness:** `dateModified` in schema and a visible "Updated" date on key pages.
6. **Say who you are not:** an FAQ entry that answers the confusing question outright ("Is <brand> the same as <namesake>?").
7. **Language:** if the brand publishes only in a non-English language, add an English version of the core pages. AI engines fan out to English sub-searches often and English is the largest share of training data. Keep it current: a stale English page becomes the source of truth.

## Output format

```
Entity: <brand> (<legal name>, <registration>)

Engine answers: | Prompt | Engine | Correct? | Confusion with |
Knowledge layer: Knowledge Panel / Wikidata / Wikipedia status
Schema check: | Page | Organization | legalName | sameAs | areaServed | parentOrg | dateModified |
Namesakes and sister entities found
Fixes in priority order
Re-test plan: the same prompts, per market, after fixes
```

## Rules

- Mark up facts that are true and visible on the page. Schema that claims things the page does not show is spam.
- Re-run the same market prompts after the fix to test it.

Source: Rahul Sengupta (Prosperity Media), entity, schema and local signals; Stephen Burns (Common Crawl) and Pieter Serraris via Burns on English versions; Senuto data via Robert Niechciał on schema and citations. LLM Mastery 4.0, Chiang Mai, Nov 2026.
