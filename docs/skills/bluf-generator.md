# bluf-generator

**Stage:** 2 Cited  
**Distilled from:** Robert Niechciał (talk and workshop) (LLM Mastery 4.0, Chiang Mai, Nov 2026)  
**Skill file:** [`skills/bluf-generator/SKILL.md`](../../skills/bluf-generator/SKILL.md)

## What it does

Rewrites a passage answer first (answer, proof, context) using only facts already on the page. Missing facts become [FACT NEEDED].

## When to use it

- An intro opens with scene-setting instead of the answer
- chunk-optimizer flagged weak sections
- Writing FAQ answers meant to be quoted

## Try it

```
/bluf-generator [paste the intro, plus the full page underneath]
```

## What you get back

Before and after, the facts used with where each came from, flags and what was cut.

## Works well with

- [`chunk-optimizer`](chunk-optimizer.md)
- [`eav-extractor`](eav-extractor.md)
