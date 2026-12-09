---
name: frame-semantics
description: Build a complete question checklist for a topic by filling the 15 roles of its semantic frame (cost, condition, alternative, location, time, source and more), turning each role into a buyer question with a priority, and drafting section headings. An empty role is a missing section. Use when planning what a page, hub or prompt portfolio should cover, or to find questions nobody has typed yet.
---

# Frame semantics

Every action people take (buying, hiring, booking, switching) has roles: who, what, where, when, at what cost, on what condition, instead of what. Each role is a question someone will ask. Filling every role gives a checklist that shows what is missing, instead of a list ranked by gut feel.

## Inputs

- A topic stated as an action: "buying a garden swimming pool", "hiring a corporate AI trainer", "switching business bank accounts".
- A perspective: who is asking (for example "UK homeowner", "HR director in Malaysia").
- Optional: the current page, so gaps can be marked.

## The 15 roles

| Role | Question it produces |
|------|---------------------|
| Agent | Who does it / who can install, deliver, run it? |
| Patient | What exactly is the thing? |
| Instrument | How is it done, with what? |
| Location | Where does it go / where does it happen? |
| Time | When is the best time? How long does it take? |
| Cause | Why do people want it? |
| Purpose | Is it worth it? |
| Manner | How do I choose? |
| Result | What does it lead to (running costs, outcomes)? |
| Condition | What must be true first (rules, permits, eligibility)? |
| Beneficiary | Who is it best for? |
| Source | Where do I get it / who sells it? |
| Cost | How much does it cost? |
| Alternative | What else could I choose instead? |
| Part | What comes with it / what is it made of? |

## Method

1. Restate the topic as an action and fix the perspective.
2. Fill every role with the concrete answer slot for this topic. If a role genuinely does not apply, write "n/a" and why. Never leave a role silently blank.
3. Turn each role into one question in the asker's words.
4. Give each question a priority: High (decides the purchase), Medium (shapes it), Low (background).
5. Draft an H2 heading for each High and Medium question. Phrase headings as the question.
6. If a current page was given, mark each role Covered, Partial or Missing.
7. If a `query-fanout` result exists in the conversation, map each sub-query to its role and list the roles the fan-out never reached. Those are the questions nobody has typed yet.

## Output format

```
Topic: <action>   Perspective: <who>

| Role | Question | Priority | Draft heading | On page? |
|------|----------|----------|---------------|----------|

Roles filled: 15/15
Missing on current page: <roles>
Not reached by fan-out: <roles>   (only if a fan-out exists)
Suggested section order: <High first, grouped by decision stage>
```

## Rules

- All 15 rows, every time. The fixed shape is the point.
- Roles do not change between runs, so the list can be frozen and reused as a prompt portfolio for `ai-visibility-baseline`.
- Questions are candidates, not proof of demand.

Source: method shown by Robert Niechciał (SensAI) at LLM Mastery 4.0, Chiang Mai, Nov 2026 (talk and workshop).
