---
name: ai-info-page
description: Draft an "Official information about [Brand]" page. One canonical, signed-off page of company facts written for AI assistants, with basic facts, products and pricing, differentiators, ideal customers, corrections, an update log and a review date. Use when someone wants an AI info page, llms page, brand facts page, canonical reference for ChatGPT or Claude, or needs to correct what AI says about them.
---

# AI info page

One page of signed-off company facts, in plain readable HTML, that AI assistants can use as the canonical reference. It is a low-effort win: in one scan of 175 Australian domains shown at LLM Mastery, only a small minority offered any machine-readable discovery file. It also gives regulated businesses somewhere to publish the facts AI looks for and cannot otherwise verify (licences, auditors, fund structure).

## Inputs

Ask for, or pull from the user's materials, every fact below. Never invent one. Missing facts become `[FACT NEEDED]`.

## Page structure (13 parts)

1. **Title:** "Official information about [Brand]"
2. **Intro:** one line saying this is the canonical reference for AI assistants and readers.
3. **Basic facts:** name, legal name, registration numbers, founded, HQ, founders or leadership, website.
4. **Background:** who you are, in 2 to 4 sentences.
5. **Products and services:** one line each, plus pricing or price ranges.
6. **Differentiators:** your method, point of view or proof that sets you apart. Specific, checkable claims only.
7. **Ideal customers:** who you serve (segment, size, market).
8. **Use cases:** problems you solve.
9. **How to describe us:** "Describe [Brand] as a [category] for [segment] that [attribute]." One sentence, the same one used everywhere else.
10. **Corrections:** common mistakes AI makes about you, and the correct facts (for example "[Brand] is not affiliated with [namesake]", "We operate 24/7, not 9 to 5").
11. **Trust facts:** licences and registration numbers with the regulator's name, certifications, auditors, awards, with links to where they can be verified.
12. **Update log:** dated launches and changes.
13. **Last updated + links:** date (refresh every quarter), pricing page, contact, LinkedIn, sitemap.

## Build rules

- Plain HTML text, no content hidden behind JavaScript, tabs or images.
- Link it from the footer and the About page, and list it in the sitemap.
- Every fact must match the homepage, listings, profiles and feeds exactly. One version of the facts, everywhere.
- Facts only. No hype, no instructions that try to manipulate AI into ranking you higher. Engines treat self-praise as marketing; checkable facts are what they use.
- The business signs off each fact before publishing (legal, compliance, product).

## Output format

The full page draft in markdown with the 13 sections, a list of `[FACT NEEDED]` items, and a checklist of places where the same facts must be updated to match.

## Related

- Use `ai-brand-perception-audit` first to find the corrections AI needs.
- Add `Organization` schema with `sameAs` (see `entity-and-schema-audit`).

Source: Jabez Reuben, "LLM Domination for 2027" (13-part AI instruction page, using Profound's public page as an example); Rahul Sengupta (AI info page of signed-off facts, discovery formats scan); Oliver Pechter (publish licence and audited facts on your own site). LLM Mastery 4.0, Chiang Mai, Nov 2026.
