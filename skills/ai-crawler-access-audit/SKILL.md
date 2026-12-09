---
name: ai-crawler-access-audit
description: Audit whether AI crawlers can actually reach and read a site through three gates (permission in robots.txt, the edge firewall or CDN, and rendering), check Common Crawl presence, verify bots are real, and produce a fix list. Use when someone asks why a site is missing from ChatGPT or other AI answers, whether Cloudflare blocks AI bots, if GPTBot, ClaudeBot or CCBot can crawl them, or before any AI visibility work.
---

# AI crawler access audit

If you're not in the crawl, you're not in the model. Common Crawl's own analysis, shown at LLM Mastery, puts the share of high-quality sites that block AI crawlers at about 35%, usually by accident: CDN defaults nobody chose. A page can be "Allowed" in robots.txt and still get a 403 or 429 from the firewall. Allowed is not the same as reachable. Test it.

## Know the bot types

| Purpose | Examples | What blocking it does |
|---------|----------|----------------------|
| Training | CCBot (Common Crawl), GPTBot, ClaudeBot, Google-Extended, Applebot-Extended | Keeps you out of future model memory. Training runs months to a year after the crawl. |
| Search index | OAI-SearchBot, PerplexityBot, Bingbot, Googlebot | Keeps you out of the engine's own index, so it can't cite you. |
| User / agent fetch | ChatGPT-User, Claude-User, Perplexity-User | Blocks live fetches when a user asks about you. |

Decide consciously which to allow. Multi-purpose rules can be judged by the strictest setting, so blocking training can block search by accident.

## The three gates

**Gate 1: Permission.**
- Fetch `/robots.txt`. Does it return 200? A 429 or 403 on robots.txt itself means no crawler can read the rules, and every gate behind it inherits the failure.
- Read the rules bot by bot. Look for CDN-managed blocks (for example a "Cloudflare Managed content" section) that list AI bots the owner never chose.

**Gate 2: Edge.**
- Request key pages (home, top service, top product, about, pricing) with each bot's user agent and read the status code and the body.
- Export the firewall / WAF / bot-management rules and compare them line by line with robots.txt. Check CDN AI-crawler settings (Cloudflare split crawlers into search, agent and training buckets in 2026, with new defaults on pages with ads; verify current defaults).
- A 200 status on a bot-challenge page is still a block. Check the page, not the status code.
- Confirm in server or CDN logs. A single request can mislead.

**Gate 3: Rendering.**
- Compare raw HTML with the rendered page. AI crawlers mostly do not run JavaScript. If the price, product name or main text is not in the raw HTML, AI cannot see it.
- Quick test: `curl -A "ChatGPT-User" https://site.com/product | grep -c "<price>"`.
- Custom headless builds can hide every product page from a link-only crawl. Check top templates every release.

## Extra checks

- **Common Crawl presence:** search `index.commoncrawl.org` for the domain. Is the homepage captured in recent monthly crawls? How many words were stored? (Free audit tool shown at the conference: audit.stephenburns.ai.)
- **Crawl priority:** Common Crawl ranks hosts by harmonic centrality (closeness to the core of the web graph), not PageRank. A brand-new or isolated site may be skipped until one link from a central site points to it. A genuine profile or project page on a central platform (for example GitHub, Hugging Face, Substack, WordPress.com) that links to your site is a legitimate way to get discovered. Common Crawl honours nofollow.
- **Indexing:** not indexed means not cited. Check Google Search Console and Bing Webmaster Tools; ChatGPT search leans on Bing-style indexes and its own crawl.
- **Fake bots:** many requests claiming to be OpenAI bots are not. Verify against published IP ranges (for example openai.com/gptbot.json, searchbot.json, chatgpt-user.json). Fake bots often probe for secrets such as `/.env`. Allow verified bots; block impostors.
- **Lighter formats:** consider serving markdown to agents (some CDNs offer "Markdown for Agents") and an agent sitemap listing machine-readable pages.

## Output format

```
Domain / pages tested / date

Gate 1 Permission: robots.txt status, rules per bot, CDN-managed blocks
Gate 2 Edge: | Page | Bot | Status | Body OK? | Note |
Gate 3 Rendering: raw vs rendered words, key facts missing from HTML
Common Crawl: last homepage capture, captures in last 6 crawls
Indexing: Google / Bing status
Bot verification: share of claimed AI bot hits that are real

Verdict: Pass / Partial / Fail per gate
Fixes, in order (gate 1 first, every later gate inherits its failure)
Decision needed from the owner: which bot purposes to allow
```

## Rules

- Fix crawl access before anything else. Content work is wasted on pages bots cannot reach.
- Recovery is slow. After unblocking, it can take months for training-based visibility to return. Say so.
- Do not use cloaking (showing bots different content from humans). It breaks search engine rules and the trust you are trying to build.

Source: Stephen Burns (Common Crawl), "How Common Crawl Impacts AI Visibility"; Rahul Sengupta (Prosperity Media), Crawl and Comprehend; Marc Moeller (fake OpenAI bots, indexing); Jeremy Burgos (allowed is not reachable). LLM Mastery 4.0, Chiang Mai, Nov 2026.
