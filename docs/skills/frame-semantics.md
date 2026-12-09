# frame-semantics

**Stage:** 1 Retrieved  
**Distilled from:** Robert Niechciał (talk and workshop) (LLM Mastery 4.0, Chiang Mai, Nov 2026)  
**Skill file:** [`skills/frame-semantics/SKILL.md`](../../skills/frame-semantics/SKILL.md)

## What it does

Fills the 15 roles of a topic's semantic frame (cost, condition, alternative, source and so on), turns each into a buyer question with a priority and drafts headings. Empty roles show missing sections.

## When to use it

- Deciding what a page or hub must cover
- Building a stable prompt list for measurement
- Finding questions nobody has typed yet

## Try it

```
/frame-semantics "hiring a corporate AI trainer" (perspective: HR director at a Malaysian SME)
```

## What you get back

A 15-row table: role, question, priority, draft heading, and whether the current page covers it.

## Works well with

- [`query-fanout`](query-fanout.md)
- [`lexical-expander`](lexical-expander.md)
- [`ai-visibility-baseline`](ai-visibility-baseline.md)
