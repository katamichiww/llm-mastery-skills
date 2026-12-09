---
name: lexical-expander
description: Map the words around one keyword by how they relate (synonyms, narrower types, parts, opposites, boundary terms) and give each group a job on the page. Use when someone asks which words a page must use, wants keyword or entity coverage for AI search, or needs to know whether a term is a synonym or a different thing.
---

# Lexical expander

A page can only be retrieved for words it uses. Buyers use many names for the same thing, compare types, ask about parts and weigh alternatives. This skill groups the vocabulary by relationship, so each group has a clear place on the page.

## Inputs

- One head term (for example "swimming pool", "AI training", "load balancer").
- Context: market, language, use case ("garden, UK", "corporate, Malaysia").
- Optional: competitor pages or search data to pull real terms from.

## Method

1. **Synonyms.** Other names for the same thing that buyers actually use. Include regional spellings and local-language terms if relevant.
2. **Category (broader).** What larger category the thing sits in. This is how AI files the brand.
3. **Types (narrower).** The kinds people compare.
4. **Parts.** Components, accessories, add-ons, specs.
5. **Opposites and alternatives.** What people choose instead.
6. **Boundary terms.** Words that look related but mean a different thing. Flag them so they are never used as synonyms.
7. Give each group its job on the page.

## Jobs for each group

| Group | Job on the page |
|-------|-----------------|
| Synonyms | Title, H1, first paragraph, alt text. Use the 2 to 3 most common naturally. |
| Category | The one-line positioning sentence: "[Brand] is a [category] for [segment] that [attribute]." |
| Types | H2 or H3 headings, one per type, and a comparison table. |
| Parts | Spec tables, FAQ entries, "what's included" sections. |
| Opposites | Comparison sections: "X vs Y". |
| Boundary | Either a short clarifying sentence or keep off the page. |

## Output format

```
Head term: <term>   Context: <market, use>

Synonyms (n): ...
Category: ...
Types (n): ...
Parts (n): ...
Opposites (n): ...
Boundary (not synonyms): <term> because <reason>

Page plan:
- Headings from types: ...
- Comparisons from opposites: ...
- Category sentence draft: ...
```

## Rules

- Fewer words with clear jobs beat a list of 100 keywords.
- Prefer words real buyers use over industry jargon. If unsure, say so.
- The word map describes the thing, not the buyer. It misses questions like "am I allowed to build one?". Run `frame-semantics` for those.

Source: method shown by Robert Niechciał (SensAI) at LLM Mastery 4.0, Chiang Mai, Nov 2026. Entity and topic extraction idea also used by Yash Singh for local pages.
