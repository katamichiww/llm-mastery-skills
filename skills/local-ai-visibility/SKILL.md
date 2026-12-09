---
name: local-ai-visibility
description: Improve how a local business shows up in Google Maps, the local pack and AI answers to local questions ("who in [city] can come today, and what should it cost?"). Google Business Profile categories, address, hours, reviews and review recency, service pages linked to the profile, prices and service areas on the site, consistent citations, and a competitor gainer analysis. Use for local SEO, plumbers, clinics, contractors, restaurants, childcare, or any "near me" question in ChatGPT or Gemini.
---

# Local AI visibility

Local AI answers are built from the same signals as Maps plus what the business publishes. When a prompt asks for urgency, location and cost, AI matches each part to something it can find: the stated specialty, listed hours, reviews that mention same-day work, a published price. When no business publishes a price, AI pulls one from a directory. In one childcare category shown at LLM Mastery, a large share of AI citations went to Google Maps listings, not websites or directories.

## Inputs

- Business name, address, service area, categories, services, hours, prices or ranges.
- Google Business Profile (GBP) access, website, top 3 to 5 local competitors.
- Optional: a local rank grid tool (heatmap) and review export.

## Method

**1. Google Business Profile**
- Primary category is the strongest Maps factor. Check which primary and secondary categories the top-ranking competitors use (a category helper tool can list them) and choose the most accurate.
- Show the address if you have a real storefront or office; service-area-only listings tend to perform worse. Make sure the pin is placed correctly and the business is inside the city boundary it targets.
- Hours accurate, including holidays. "Open at the time of search" is a ranking factor and an AI answer factor ("today").
- Services and products with descriptions, photos and videos added regularly, posts, socials.
- Business name exactly as registered. Do not keyword-stuff the name; it breaks Google's guidelines and risks suspension.

**2. Reviews**
- Benchmark review count, monthly review velocity and average rating against the top three competitors.
- Recency matters: in a test of same-city HVAC shops, the shop with more recent reviews (last 90 days) beat the one with more total reviews in 7 of 9 matchups.
- Ask every happy customer after the job is done. A QR code on the business card or invoice helps. Ask them to mention the service and the area in their own words. Reply to every review quickly.
- Never buy, fake or gate reviews, and don't pay per review in ways that breach the platform's policy.

**3. The website**
- One dedicated page per service, linked from the GBP (the GBP landing page is a strong factor).
- Prices or price ranges and service areas on service pages. This is what lets AI answer "what should it cost".
- Title, H1 and H2s with service + location. FAQ entries using "near me" phrasing naturally.
- Licence numbers, years in business, certifications, brands serviced, NAP in the footer, review embeds.
- Internal links with descriptive anchor text to each service page.
- Do not create hundreds of thin location pages. Scaled near-duplicate pages get penalised hard in local. Consolidate near-duplicate pages that get no traffic.

**4. Citations and listings**
- Consistent name, address, phone and hours across data aggregators, directories (BBB, Yelp, Apple Maps, Bing Places, local chambers of commerce) and social profiles.
- Check that AI can read each directory listing before paying for it.

**5. Who climbed, and why**
- When rankings drop, list the competitors that gained in the same window and what they changed just before: review bursts, new service pages, new categories, profile linked to a location page, new listings nearby, pin moves. Copy the legitimate moves.

**6. Ask the AI engines**
- Run real local prompts (unbranded, with urgency, location, cost) on ChatGPT, Gemini, AI Mode, Perplexity, Copilot. Record who gets named and what facts the answer used (see `ai-visibility-client-cycle`).

## Output format

```
Business / city / categories / competitors
GBP audit: | Item | Current | Competitor norm | Fix |
Reviews: count, 90-day velocity, rating vs top 3; review ask plan
Website: service pages, prices, areas, trust facts, gaps
Citations: inconsistencies found
Gainer analysis (if a drop happened)
AI answer check: what each engine named and why
Fix list in priority order
```

## Out of scope (policy-breaking)

Multiple profiles for one business or one per service, virtual or fake addresses, buying profiles, fake reviews and call-tracking tricks to disguise identity all breach Google Business Profile guidelines and can get every listing suspended. This skill does not plan them.

Source: Yash Singh, "Local SEO in 2026"; Jeremy Burgos (local AI prompt analysis); Mark McDowell (prices and service areas on service pages); Rahul Sengupta (childcare and Maps citations). LLM Mastery 4.0, Chiang Mai, Nov 2026.
