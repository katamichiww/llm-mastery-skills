---
name: independent-confirmation-plan
description: Plan how to get independent, credible sources to state a brand's most specific facts and claims. One real milestone or proof point, published as a checkable answer page on the brand's strongest site and then repeated in many formats (press, podcast, video, guest articles, reviews, rankings). And track whether AI starts naming the brand first. Use when AI mentions a brand but doesn't recommend it first, when a rival wins on lists and rankings, or when building a digital PR plan for AI search.
---

# Independent confirmation plan

Your site gets you described. Other people's pages get you chosen. In one comparison shown at LLM Mastery, a brand and its rival were mentioned equally (71% vs 72% of answers), but the rival was recommended first twice as often, and 11 of the 14 rankings AI cited placed the rival higher. AI trusts what independent sources confirm on specifics; self-praise gets repeated but not trusted.

## Inputs

- The brand's facts (ideally an `eav-extractor` run with the ALONE list) and its claim to fame.
- The cited sources for its category (`citation-source-map`).
- What the brand can genuinely offer: data, expertise, case studies, tools, access.

## Method

1. **Pick the claim.** One real, specific, checkable milestone or proof point. Not "we are the best". Something like "processed 1M transactions", "SOC 2 certified", "won X award", "our study of 5,000 brands found Y".
2. **Publish the answer page on your strongest site.** One page that answers the question directly, with the evidence and sources. Keep it live permanently; a page that later redirects loses its value.
3. **Make it checkable.** Publish dated data, methods and sources so anyone can verify. Original research with open data gets mentioned widely.
4. **Repeat the same claim in many formats.** Press release, podcast interviews, a video that teaches the answer (`video-for-ai-overviews`), guest articles, LinkedIn posts, conference talks. Same claim, same wording of the facts, many voices.
5. **Earn placement on the lists AI cites.** List the rankings and "best of" pages AI cites for your category, especially those ranking a rival above you. Brief their editors, supply test data and evidence, ask for corrections where facts are wrong. On third-party lists, the #1 slot is worth fighting for.
6. **Confirm your three most specific ALONE facts.** For each, find one independent source (editor, review site, partner, industry body, customer case study on their site) who can state it in their own words.
7. **Track.** Re-run the same prompts (`ai-visibility-baseline`). Watch first-pick rate, not just mentions.

## What does not work, or is not worth the risk

- **Your own "Top 10" list on your own site** mostly helps rivals: in one test, a brand's own list got it recommended 10 to 13% of the time, while outside lists raised that to 39%, and when AI cited the brand's list the rivals on it were named more than the brand. (If you do publish lists, see `ai-listicle-writer`.)
- **Self-awarded titles, paid press releases alone, and your own LinkedIn** get repeated but nobody else confirms them.
- **Copies of the same text on many sites** do not count as independent confirmation.
- **Manufactured consensus** (private blog networks, fake reviews, sock-puppet accounts, fake personas, paid placements disguised as independent opinion) breaks search engine and platform rules, and models increasingly flag templated listicles as marketing. This plan only uses sources that would stand up if a journalist checked them.

## Output format

```
Claim: <one specific, checkable claim>   Evidence: <links>
Answer page: <URL or brief>
Formats plan: | Format | Outlet / channel | Owner | Date | Status |
List and ranking targets: | List | Cited by | Brand position | Rival position | Action |
Facts to confirm: | Fact | Target source | Ask | Status |
Tracking: prompts, engines, first-pick baseline
```

Source: Robert Niechciał (get others to confirm you; Google Research paper on multi-source trust); Marc Moeller (King of AEO contest: what worked across 8 SEOs, own lists help rivals, keep the case page live); Margarita Loktionova (reinforce everywhere); Rahul Sengupta (earned mentions travel across engines). LLM Mastery 4.0, Chiang Mai, Nov 2026.
