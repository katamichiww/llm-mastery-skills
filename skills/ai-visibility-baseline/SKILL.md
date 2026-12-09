---
name: ai-visibility-baseline
description: Design and run an AI visibility measurement that survives randomness. A frozen portfolio of 25 to 150 unbranded buyer prompts, asked repeatedly across several AI engines, countries and languages, scored on presence, first pick, citation, share of voice and sentiment, with a change log. Use when someone asks how visible a brand is in ChatGPT, Gemini, AI Overviews or Perplexity, wants to track AI visibility, or reads too much into one chat screenshot.
---

# AI visibility baseline

One chat, one platform, one run tells you almost nothing. In repeated-run studies shown at LLM Mastery, a brand ranked #1 was still #1 only about half the time when the same question was asked again 20 minutes later, and roughly a quarter of the time it was gone entirely. One question can swing 25 points in a month while the average of all questions moves 3. Measure a portfolio, not a prompt.

## Inputs

- Brand, website, category, 3 to 5 named competitors.
- Markets (countries) and languages the brand sells in.
- Any prompt tracker the user has (Peec, Profound, Ahrefs Brand Radar, Semrush AI Toolkit, an in-house script) or none.

## Step 1: Build the prompt portfolio

- 25 prompts to start (readable by a human), 30 to 150 when automated.
- **Unbranded only** for discovery. Branded prompts ("is X legit?") go in a separate set for perception (`ai-brand-perception-audit`).
- Cover every decision stage: exploring, comparing, choosing, checking, buying. Use `frame-semantics` roles so the set is complete.
- Write prompts the way buyers ask AI: full situation, constraints, budget, location. Not keyword fragments.
- For each market, write prompts in the buyer's language as well as English.
- **Freeze the list.** Add new prompts as a separate cohort later. Never blend new prompts into old numbers.

## Step 2: Pick engines per market

Track separately, never blended: ChatGPT, Google AI Overviews, Google AI Mode, Gemini, Perplexity, Copilot (important for business buyers), plus local engines where they matter (for example Doubao, Qwen, DeepSeek in China). Ask from each country you sell in: results from inside a market differ sharply from results asked from abroad.

## Step 3: Run it repeatedly

- At least 3 runs per prompt per engine per cycle (5 is better), on a fixed schedule, ideally weekly.
- Record the engine, model version, mode (instant, search, reasoning), account type and location for every run.
- Wait four weeks of runs before any verdict.

## Step 4: Score

| Metric | Definition |
|--------|-----------|
| Presence (mention rate) | Share of answers that name the brand |
| First pick | Share of answers where the brand is recommended first |
| Citation rate | Share of answers that link to one of the brand's pages |
| Share of voice | Brand mentions out of all brand mentions in the answers |
| Sentiment / rating | How the answer describes the brand, for example -5 to +5 |
| Accuracy | Are the facts about the brand right? |

Also keep the list of every competitor named and every cited domain (feeds `citation-source-map`).

Split "we don't show up" into two problems before funding a fix: low mention rate (AI doesn't think of you: earn mentions where AI reads) versus low citation when named (AI knows you but won't use your pages: crawl and comprehension work).

## Step 5: Keep two change logs

- **Your changes:** pages rewritten, robots or firewall rules changed, listings corrected, PR placed. Date each.
- **Platform changes:** model releases, analytics channel changes, referral tagging changes.

With only one log you will explain a drop you didn't cause. If every page moved at once, the platform moved.

## Output format

```
Brand / category / markets / engines
Prompt portfolio: N prompts (cohort date), by stage and language
Run plan: runs per prompt, schedule, tool

Baseline (after 4 weeks), per engine, never blended:
| Engine | Market | Presence | First pick | Citation | SoV | Sentiment |

Top competitors named / top cited domains
Diagnosis: mention problem or citation problem
Change log template
```

## Rules

- Report each engine as its own number.
- Never compare a new prompt set against an old one. Same prompts, before and after.
- Being liked is not being recommended. A brand can be rated positively and still appear in a small share of answers.
- Traffic is a lagging and undercounted signal. AI referrals are often untagged and land in Direct. Tell the client first.

Source: Robert Niechciał (portfolio, three numbers, frozen questions, Budmat case), Jeremy Burgos (25 unbranded prompts, four numbers, two logs), Rahul Sengupta (four-week baseline, mention vs citation split, per-market engines), Mark McDowell (per engine, per country, per language), Oliver Pechter (answer patterns at scale). LLM Mastery 4.0, Chiang Mai, Nov 2026.
