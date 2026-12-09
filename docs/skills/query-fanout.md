# query-fanout

**Stage:** 1 Retrieved  
**Distilled from:** Robert Niechciał (workshop) (LLM Mastery 4.0, Chiang Mai, Nov 2026)  
**Skill file:** [`skills/query-fanout/SKILL.md`](../../skills/query-fanout/SKILL.md)

## What it does

Predicts the 8 to 15 hidden searches an AI engine runs for one question, checks them against real search data and tags each CONFIRMED, PREDICTED or SERP-ONLY.

## When to use it

- Planning a page around one buyer question
- You have People Also Ask or fan-out logs and want to make sense of them
- Building a prompt portfolio

## Try it

```
/query-fanout "who runs the best corporate AI training in Singapore?" Then paste the People Also Ask and related searches from Google.
```

## What you get back

A tagged table of sub-queries, with what the page needs to win each, and a count of confirmed vs predicted.

## Works well with

- [`frame-semantics`](frame-semantics.md)
- [`ai-visibility-baseline`](ai-visibility-baseline.md)
