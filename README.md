# LLM Mastery Skills

Claude skills for AI search visibility (GEO, AEO, LLM SEO), distilled from the 21 talks and workshop at **LLM Mastery 4.0, Chiang Mai, 14 to 15 November 2026**.

Each skill is one folder with one `SKILL.md`: what to look at, in what order, and what the output must contain. They work in Claude (as uploaded skills), Claude Code and other agents that read `SKILL.md` files.

Curated by [ANCHR AI Labs](https://github.com/katamichiww).

## The framework

Three things must happen before AI recommends a brand, and one thing must happen before any of them:

| Stage | Question | Skills |
|-------|----------|--------|
| **0. Crawled** | Can AI bots reach and read the site at all? | `ai-crawler-access-audit`, `agent-readiness-check` |
| **1. Retrieved** | Is there a passage for the question AI actually searches? | `query-fanout`, `frame-semantics`, `lexical-expander`, `entity-and-schema-audit` |
| **2. Cited** | Is the passage easy to lift out and quote? | `bluf-generator`, `chunk-optimizer`, `ai-listicle-writer`, `video-for-ai-overviews` |
| **3. Trusted** | Do independent sources say the same thing? | `eav-extractor`, `citation-source-map`, `ai-brand-perception-audit`, `ai-info-page`, `independent-confirmation-plan` |
| **Measure** | Did anything change, on the same prompts? | `ai-visibility-baseline`, `ai-visibility-client-cycle` |
| **Context** | Local business or several markets? | `local-ai-visibility`, `market-language-check` |

Not sure where to start? Use **`ai-search-playbook`**. It diagnoses the stage and routes you.

## All 20 skills

| Skill | One line | Docs |
|-------|----------|------|
| `ai-search-playbook` | Start here. Diagnoses Retrieved / Cited / Trusted and routes to the right skills in order. | [docs](docs/skills/ai-search-playbook.md) |
| `ai-crawler-access-audit` | Three gates (robots.txt, firewall, rendering), Common Crawl presence, real vs fake bots. | [docs](docs/skills/ai-crawler-access-audit.md) |
| `ai-visibility-baseline` | Frozen prompt portfolio, repeated runs, per engine and market, six metrics, two change logs. | [docs](docs/skills/ai-visibility-baseline.md) |
| `ai-visibility-client-cycle` | 28-day Track, Fix, Report loop for client work. | [docs](docs/skills/ai-visibility-client-cycle.md) |
| `query-fanout` | The hidden searches AI runs for one question, tagged against real data. | [docs](docs/skills/query-fanout.md) |
| `frame-semantics` | 15 roles of a topic; every role a question; empty role = missing section. | [docs](docs/skills/frame-semantics.md) |
| `lexical-expander` | The words around a keyword, grouped by relationship, each with a job. | [docs](docs/skills/lexical-expander.md) |
| `bluf-generator` | Answer-first rewrites using only facts on the page. | [docs](docs/skills/bluf-generator.md) |
| `chunk-optimizer` | Section-by-section check: does each section stand alone and answer first? | [docs](docs/skills/chunk-optimizer.md) |
| `eav-extractor` | Every fact as a triple, checked against other sources: confirmed, alone, conflict. | [docs](docs/skills/eav-extractor.md) |
| `citation-source-map` | Which third-party sites AI cites, by type, and what to do on each. | [docs](docs/skills/citation-source-map.md) |
| `ai-brand-perception-audit` | What AI believes vs the truth; claim, proof, perception or fit break. | [docs](docs/skills/ai-brand-perception-audit.md) |
| `entity-and-schema-audit` | One entity, no namesake confusion, right markets: Organization, sameAs, areaServed. | [docs](docs/skills/entity-and-schema-audit.md) |
| `ai-info-page` | "Official information about [Brand]": 13 sections of signed-off facts. | [docs](docs/skills/ai-info-page.md) |
| `independent-confirmation-plan` | One checkable claim, many formats, the lists AI cites, real third-party confirmation. | [docs](docs/skills/independent-confirmation-plan.md) |
| `ai-listicle-writer` | Two playbooks: get the page cited, or get the brand named. | [docs](docs/skills/ai-listicle-writer.md) |
| `video-for-ai-overviews` | Check if AI answers cite video, then script and package a video to be cited. | [docs](docs/skills/video-for-ai-overviews.md) |
| `local-ai-visibility` | Profile, reviews and recency, service pages with prices, citations, gainer analysis. | [docs](docs/skills/local-ai-visibility.md) |
| `market-language-check` | Engines per market, prompts from inside each country, English gateway, local sources. | [docs](docs/skills/market-language-check.md) |
| `agent-readiness-check` | Can shopping and booking agents read your data and finish your forms? | [docs](docs/skills/agent-readiness-check.md) |

## Install

**Claude Code:** clone the repo and work inside it. The skills are linked at `.claude/skills`, so Claude Code finds them automatically. To use them in every project, copy the folders into `~/.claude/skills/`.

```bash
git clone https://github.com/katamichiww/llm-mastery-skills.git
cp -r llm-mastery-skills/skills/* ~/.claude/skills/
```

**Claude (web, desktop, mobile):** build one zip per skill and upload it to Claude as a skill (where your plan allows).

```bash
./scripts/package.sh      # writes dist/<skill-name>.zip
```

**Other agents (Codex, Cursor, Gemini CLI):** point them at the `skills/` folder; each `SKILL.md` is plain markdown with name and description frontmatter.

## A first pass on one page

1. Fan out the question the page should win (`query-fanout`).
2. Build the frame; add what the fan-out missed (`frame-semantics`).
3. Map the words (`lexical-expander`).
4. Check the sections (`chunk-optimizer`).
5. Rewrite the weak ones answer first (`bluf-generator`).
6. List the facts and mark the ones nobody else confirms (`eav-extractor`). That list is your outreach list.

## Principles

- **Measure a portfolio, not a prompt.** Freeze the questions, change one thing, measure the same questions again.
- **You compete with passages, not pages.** Answer first, in sentence one, by name.
- **Your site gets you described. Other people's pages get you chosen.**
- **Report each engine and each market as its own number.**
- **If you're not in the crawl, you're not in the model.**
- **No manipulation.** See [what we left out and why](docs/excluded-tactics.md).

## Limits

The skills read pages and plan work. They don't see live AI answers unless you paste them or connect a tracker. Generated questions are candidates, not proof of demand. Scores are judgements. A person checks every fact before it ships. Figures quoted inside skills come from the conference talks and the studies they cited; verify before quoting them to a client.

## Credits

Methods and data come from the speakers listed in the [talk index](docs/talks.md). The six page-level skills follow the method Robert Niechciał (SensAI) taught in his workshop; his own versions live in SensAI's Semantic-OS repository (sensai.io). This repo contains independent write-ups, not copies of anyone's slides or files.
