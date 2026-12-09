---
name: chunk-optimizer
description: Check an article section by section for AI retrieval (answer first, stands alone, one topic, key terms spread, facts not filler), score readiness out of 10 and list fixes in priority order. Use when someone pastes an article or URL content and asks if it is ready for AI search, why it is not being cited, or which sections to rewrite.
---

# Chunk optimizer

Retrieval cuts a page into passages, and each passage is judged alone. A section that opens with "As we explained above..." makes no sense out of context and will not be quoted. This skill checks every section, one by one, and says where to start.

## Inputs

- The full article, ideally in markdown with headings intact.
- Optional: the target question set (from `query-fanout` or `frame-semantics`).

## Method

For every section (every H2, and H3 if long), answer:

1. **Answer first?** Is the answer in the first sentence or two? Yes / Partial / No.
2. **Stands alone?** If AI took only this section, would it make sense? Watch for "it", "this", "as mentioned", "above", "below", unnamed products. Yes / Partly / No.
3. **One topic?** Does it cover one question, or several mixed together?
4. **Facts or filler?** Count concrete facts (numbers, specs, names, rules). Flag sentences with none.
5. **Terms present?** Does the section name the entity and use the key terms, or rely on the heading?

Then across the page:

6. Are key terms spread across sections, or only in the intro?
7. Do any elements break sections apart (product cards, ads, broken tables)?

## Scoring

Readiness out of 10 is a judgement, not a measurement. Two runs on the same page can differ by a point. Use it to prioritise, not to report as a KPI.

## Output format

```
Page: <title>   Sections checked: N

| Section | Answer first? | Stands alone? | One topic? | Facts | Fix |
|---------|---------------|---------------|------------|-------|-----|

Summary: X answer first, Y partial, Z no. Readiness: n/10.

Fixes, most important first:
1. <section>: <fix>. Send to bluf-generator.
2. ...
Page-level issues: <broken table, product cards splitting sections, etc.>
```

## Rules

- Every section gets a row. No skipping.
- Stay on structure. Mention other issues (alt text, factual doubts) once at the end, briefly.
- Weak sections go back through `bluf-generator`.
- Do not rewrite here. Diagnose and route.

Source: method shown by Robert Niechciał (SensAI) at LLM Mastery 4.0, Chiang Mai, Nov 2026.
