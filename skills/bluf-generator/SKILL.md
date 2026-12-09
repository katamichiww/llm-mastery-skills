---
name: bluf-generator
description: Rewrite a passage Bottom Line Up Front (answer, proof, context) so AI search can lift and quote it, using only facts already in the source and flagging any missing fact as [FACT NEEDED]. Use when someone wants an intro, section or FAQ answer made quotable for ChatGPT, AI Overviews or Perplexity, or asks to put the answer first.
---

# BLUF generator

AI quotes passages, not pages. A passage that opens with the answer is easier to retrieve and to quote. Most published intros open with scene-setting and bury the answer lower down. This skill moves the answer to sentence one without inventing anything.

## Inputs

- The passage to rewrite (an intro, a section, an FAQ answer).
- Ideally the whole page, so facts from further down can be used.
- The question the passage should answer. If not given, infer it and state it.

## Method

1. **Find the question** the passage answers. Write it down.
2. **Find the answer.** Search the whole page. It is usually lower down.
3. **Write three sentences:**
   1. Answer: the direct answer, in sentence one, naming the subject (no "it", no "this").
   2. Proof: the key fact, number or spec behind it.
   3. Context: for whom, when, the limits.
4. **Cut** intros, announcements ("this guide will..."), empty adjectives ("fantastic", "perfect") and any sentence with no fact.
5. **Check every claim** against the source. If a claim is not on the page, remove it. If the answer needs a fact the page lacks (a price, a size, a date), write `[FACT NEEDED: what]` for a person to fill in.

## Output format

```
Question answered: <question>

Before (as published):
<original>
Facts in original: <count>

After (BLUF):
<rewrite>

Facts used, with where each came from on the page:
- <fact> : <section or quote>
Flags: [FACT NEEDED: ...]
Removed: <phrases cut and why>
```

## Rules

- Nothing invented. No verdicts the page does not state ("best for most households" is a verdict).
- A sentence without a fact gets deleted.
- Keep it short. Three sentences for an intro, one to three for a section opening.
- The heading should ask the question; sentence one answers it by name.

## Evidence

In one page-level study shown at the conference, pages whose first paragraph answered the question had a much larger share of their text used in AI answers (about 18% versus 5%). Schema, meta descriptions, question headings and author boxes showed no detectable effect in the same study.

Source: method shown by Robert Niechciał (SensAI) at LLM Mastery 4.0, Chiang Mai, Nov 2026, citing a Senuto page-level citation study. Same principle in Stewart Vickers' video scripts and Michal Suski's list research.
