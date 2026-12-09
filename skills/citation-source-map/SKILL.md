---
name: citation-source-map
description: Map the third-party sites AI engines actually cite for a category and market, group them by type (review sites, editors and rankings, forums and Reddit, marketplaces, video, directories, employer reviews, government and encyclopaedic), find the pages with outsized influence, and give the right action for each type. Use when someone asks where AI gets its information about their brand or category, which sites to pitch or list on, or why a competitor gets recommended.
---

# Citation source map

Most of what AI says about a brand is not written on the brand's site. In one study shown at LLM Mastery, answers about a brand cited the company website 51 to 73% of the time but relied on it alone only 4 to 11% of the time. A small set of sites carries most of the weight (35 sites gave 42% of all citations across 10,000+ cited domains), and the set changes by market, engine and category. There is no universal list.

## Inputs

- The answers and citations from a prompt run (`ai-visibility-baseline` output, a tracker export, or pasted answers with source links).
- Market(s), language(s) and engines.
- If no data exists yet: the category and market, and the user runs 10 to 25 buyer prompts first. Do not guess the list from memory.

## Method

1. **Collect** every cited URL and every brand named, per engine and per market.
2. **Count** citations per domain and per page. Note which pages appear across many prompts. One article or one small creator can influence a large share of prompts.
3. **Group by type** and note engine lean. Engines differ: in examples shown, Google AI Overviews linked to Facebook for every brand tracked in Southeast Asia and to YouTube for most, while ChatGPT leaned on government sites, Wikipedia, banks and comparison sites; in a health niche, ChatGPT leaned on health publishers and journals, Perplexity on forums and reviews, AI Mode on social and video.
4. **Check readability.** For each high-value source, fetch the page as an AI agent (see `ai-crawler-access-audit`) and confirm your details are in the HTML. Before paying for a listing, check AI can read it.
5. **Mark the brand's status** on each source: present and accurate, present but wrong, absent, or rival ranked higher.
6. **Assign actions by type.**

## Action by source type

| Source type | What to do there |
|-------------|------------------|
| Customer review sites | Collect reviews after the customer has a result; ask reviewers to mention the specific strength you want AI to repeat; answer negative reviews with facts. |
| Editors, rankings, "best of" lists | Brief them, supply test data, correct errors through a trusted editor. The rankings AI cites for your rival are your PR target list. |
| Forums, Reddit, communities | Signed, expert presence as the brand. Reply to the top threads about you with dated facts, especially outdated complaints that were since fixed. No ads, no sock puppets. |
| Marketplaces, comparison and price sites | Complete, consistent listings. Same price, stock and specs as your site and feeds. |
| Video (YouTube, Facebook video) | Answer buyer questions on video where the engine cites video. See `video-for-ai-overviews`. |
| Directories and maps | Correct name, address, phone, hours, categories. Google Business Profile first for local. |
| Employer review sites | Involve HR. AI quotes these too. |
| Government, regulators, Wikipedia | Make sure official facts about you are accurate and that your own site publishes the same facts (licence numbers, registrations) in readable HTML. |

## Output format

```
Category / market / engines / prompts analysed

Top cited domains (per engine): | Domain | Type | Citations | Share | Brand status |
Pages with outsized influence: | URL | Prompts it appears in | Brand status |
Readability check: sources AI cannot read (skip paying for these)
Action plan by type, top 10 actions ranked by citations x gap
Rival advantage: lists and sources that rank a competitor above the brand
```

## Rules

- Never generalise a source list from one market to another. Pull it per market before planning outreach.
- You don't need to be everywhere. Be where AI reads about your category.
- Keep one version of your facts and make every source quote the same one.
- Earn presence honestly. Fake reviews, sock-puppet accounts and paid placements disguised as independent opinion breach platform rules and, as several engines already do, get flagged as marketing.

Source: Robert Niechciał (map the sources, act by type), Margarita Loktionova (reinforce everywhere), Mark McDowell (engine and country differences in SE Asia), Rahul Sengupta (per-market sources, readability before paying, Reddit replies), Oliver Pechter (outsized-influence pages), Jeremy Burgos (sites AI cites for local). LLM Mastery 4.0, Chiang Mai, Nov 2026.
