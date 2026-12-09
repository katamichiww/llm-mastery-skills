# chunk-optimizer

**Stage:** 2 Cited  
**Distilled from:** Robert Niechciał (workshop) (LLM Mastery 4.0, Chiang Mai, Nov 2026)  
**Skill file:** [`skills/chunk-optimizer/SKILL.md`](../../skills/chunk-optimizer/SKILL.md)

## What it does

Checks every section of an article: answer first, stands alone, one topic, facts not filler. Gives a readiness score and a prioritised fix list.

## When to use it

- Before publishing a guide
- A page ranks in Google but is never cited by AI
- Deciding which sections to rewrite first

## Try it

```
/chunk-optimizer [paste the article in markdown]
```

## What you get back

A pass/fail table for every section, a readiness score out of 10 and ordered fixes.

## Works well with

- [`bluf-generator`](bluf-generator.md)
