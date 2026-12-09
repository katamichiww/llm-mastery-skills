---
name: ai-search-playbook
description: Entry point for AI search visibility (GEO, AEO, LLM SEO) work. Diagnoses where a brand or page is failing (Retrieved, Cited or Trusted) and routes to the right skill in this pack in the right order, from crawler access and measurement through page rewrites to third-party confirmation. Use when someone asks generally how to show up in ChatGPT, Gemini, Perplexity or Google AI Overviews, wants an AI visibility audit or plan, or isn't sure where to start.
---

# AI search playbook

Three things must happen before AI recommends a brand:

1. **Retrieved:** AI can reach the site and finds a passage for the question it actually searches.
2. **Cited:** the passage is easy to lift out and quote.
3. **Trusted:** other independent sources state the same facts.

Underneath all three: if the site is not in the crawl, it is not in the model.

## Ask first (one question)

What does the user want: a full audit for a brand, help with one page, a measurement setup, or a client service? Then route.

## Routes

**Full brand audit, in this order**
1. `ai-crawler-access-audit`: can bots reach and read the site? Fix this first; every later step inherits its failure.
2. `ai-visibility-baseline`: frozen prompt portfolio, per engine, per market. Split mention problems from citation problems.
3. `ai-brand-perception-audit`: what AI believes, where it is wrong, which break in the chain.
4. `citation-source-map`: where AI reads about the category.
5. `entity-and-schema-audit` and `ai-info-page`: make identity and facts unambiguous.
6. Page work (below) for the pages that should win the top prompts.
7. `independent-confirmation-plan`: get others to confirm the specifics.
8. Re-measure the same prompts after four weeks.

**One page**
1. `query-fanout` on the question the page should win.
2. `frame-semantics` on the topic; add what the fan-out missed.
3. `lexical-expander` on the head term.
4. `chunk-optimizer` on the page.
5. `bluf-generator` on every weak section.
6. `eav-extractor` against the pages AI cites; the ALONE list goes to outreach.

**Special cases**
- Local business: `local-ai-visibility`.
- More than one country or a non-English market: `market-language-check`.
- Best-of, comparison or alternatives pages: `ai-listicle-writer`.
- Topics where AI Overviews cite video: `video-for-ai-overviews`.
- E-commerce or bookings with AI agents: `agent-readiness-check`.
- Agency or consultant service: `ai-visibility-client-cycle`.

## Principles that hold across the pack

- Measure a portfolio, not a prompt. Freeze the questions, change one thing, measure the same questions again.
- You compete with passages, not pages. Answer first.
- AI summarises what it finds. Change what credible sources say, honestly, and the answer changes.
- Report each engine and each market as its own number.
- The fundamentals still do the work: crawlable, indexable, content in HTML, answers what people ask, consistent listings, real trust signals.
- No manipulation: no cloaking, hidden instructions to AI, fake reviews, fake personas, private blog networks or other manufactured consensus. These breach search engine and platform rules and erode the trust the work depends on. See `docs/excluded-tactics.md` in the repo.

## Limits

These skills read pages and plan work. They do not see live AI answers unless the user supplies them or a tracker is connected. Generated questions are candidates, not proof of demand. Scores are judgements. A person checks every fact before it ships.

Source: framework (Retrieved, Cited, Trusted) from Robert Niechciał (SensAI); crawl layer from Stephen Burns (Common Crawl); Crawl, Comprehend, Convince, Convert from Rahul Sengupta (Prosperity Media). LLM Mastery 4.0, Chiang Mai, Nov 2026.
