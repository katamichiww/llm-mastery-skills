# eav-extractor

**Stage:** 3 Trusted  
**Distilled from:** Robert Niechciał (talk and workshop) (LLM Mastery 4.0, Chiang Mai, Nov 2026)  
**Skill file:** [`skills/eav-extractor/SKILL.md`](../../skills/eav-extractor/SKILL.md)

## What it does

Lists every fact on a page as entity / attribute / value with the source sentence, compares with other pages and tags facts CONFIRMED, ALONE or CONFLICT.

## When to use it

- Finding which of your facts AI cannot verify
- Building a PR or outreach list
- Spotting conflicting facts across the web

## Try it

```
/eav-extractor [your page] then [competitor page 1] [competitor page 2]. Which facts appear in at least two sources?
```

## What you get back

One fact per row with tags and quotes, totals, and an outreach list of your most specific unconfirmed facts.

## Works well with

- [`independent-confirmation-plan`](independent-confirmation-plan.md)
- [`citation-source-map`](citation-source-map.md)
