---
name: video-for-ai-overviews
description: Decide whether a topic's AI answers cite video, then plan a YouTube video built to be cited. Title equals the search phrase, first sentence restates the answer Google already gives, headline answer by 2:00, every claim shown on a real page, and a description, chapters, captions and transcript page that work as a quotable text page. Use when someone wants to get into Google AI Overviews or AI Mode with video, write a YouTube script for AI search, or asks if video helps AI visibility.
---

# Video for AI Overviews

Some searches want a demonstration. In data shown at LLM Mastery, YouTube was one of the most-linked sites in Google AI Overviews, and Google AI Overviews linked to Facebook for every brand tracked in Southeast Asia and to YouTube for most of them, mostly ordinary posts and videos. ChatGPT links to video far less. So check first, then build.

## Step 1: Does this topic cite video?

- Take the questions people ask in the field (from `query-fanout` or `frame-semantics`).
- Check the AI Overview / AI Mode answer for each (manually, or with a SERP API such as DataForSEO that returns the AI Overview with sources).
- Count how many answers link to YouTube. Practical, physical topics (roofing, welding, HVAC, repairs, setup how-tos, tool walkthroughs) tend to cite video. Legal, accounting and dental tended not to.
- If video is rarely cited, stop and recommend text work instead.

## Step 2: Say Google's answer back to Google

Capture the current AI answer for the target query, word for word, with its definitions and steps. The video's first sentence restates that answer with the same claims, names and order. The steps become the chapters. Your video adds the proof and depth.

## Step 3: Script rules

- **Title first:** title = the search phrase, word for word, plus the year or method if natural. The script is written to pay off the title, with the hook paying it off inside 30 seconds.
- **First sentence = the answer.** Name every entity before any pronoun.
- **Headline answer by 2:00. Strongest proof before 3:00.** Detail in the back half.
- **Every claim gets a receipt:** if a line can't be shown on a real page or demonstrated, rewrite it or cut it.
- **Length from pace:** measure the presenter's speaking rate (for example about 2.8 words per second) and size the script to the target length.
- Mark shots in the script: `[SCREEN]`, `[BROLL]`, `[ON-SCREEN TEXT]`.

## Step 4: The text Google actually reads

- **Description as a quotable page:** line one is the answer in one or two sentences; then definitions one per line; then Step 1, Step 2, each a standalone sentence.
- **Chapters:** one per step, so there is a timestamp to cite.
- **FAQ:** three or four questions phrased the way people type them into an assistant.
- **Three text surfaces:** the video, your own uploaded captions (not auto-captions), and a transcript page on your site or podcast page.

## Step 5: Distribute and measure

- Embed the video on the relevant page and link it into your content.
- Share it where the community genuinely wants video posts. Do not spam communities.
- Check the AI Overview before and after publishing for the same queries.

## If you automate production

Build checks that fail closed: black or frozen frames, captchas or block pages in screen recordings, loudness, a transcript check against a blocklist, and a minimum number of real source pages on screen. Label AI-generated or synthetic presenters as YouTube requires.

## Output format

```
Topic check: | Query | AI Overview cites video? | Video URLs |
Verdict: build video / text first
Script: title, first sentence, outline with timestamps and shot markers, receipts list
Description block, chapters, FAQ, transcript page plan
Before/after measurement plan
```

Source: Stewart Vickers, "Can I Make Google's AI Say It"; Mark McDowell (Primal) on AI Overviews citing Facebook and YouTube in SE Asia; David Quaid on video ranking speed. LLM Mastery 4.0, Chiang Mai, Nov 2026.
