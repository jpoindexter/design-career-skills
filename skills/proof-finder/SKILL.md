---
name: proof-finder
description: Use when a case study or portfolio needs metrics and you must ensure every number is real and defensible. Surfaces the genuine figures from a CV, repos, analytics, and project docs; verifies each against a source; and flags or kills anything fabricated or unsourced. Run before any number goes on a page.
---

# Proof Finder

Fabricated metrics are the fastest way to lose a hiring manager who checks. This skill makes every number earn its place, and makes the absence of a number honest rather than papered over.

## Method

1. **List the claims.** Pull every quantitative or superlative claim the draft wants to make (users, revenue, %, "first", "largest", saved, faster).
2. **Find the source for each.** Search the designer's real records: `cv.md`, project READMEs, repo facts (stars, tests, commits), analytics exports, the case's own docs. Cite where each number comes from.
3. **Grade each claim:**
   - **`verified`** — traced to a source the designer can show.
   - **`self-stated`** — the designer asserts it but it's not independently in a doc (usable, but they must own it; flag if two of their own sources disagree).
   - **`unsourced`** — no source found. Do not use until sourced.
   - **`fabricated`** — appears in a draft but contradicts or is absent from every source. Kill it.
4. **Resolve conflicts.** When sources disagree (e.g. "32M MAU" vs "143M/yr"), surface both, recommend the defensible one, and use only that.
5. **Handle the gap honestly.** When a real outcome has no number, propose honest non-fabricated language ("adopted across three product lines", "thousands of internal users") instead of inventing a figure.

## Output

A **proof ledger**: each claim → grade → source (or "no source") → recommended wording. Plus a short "do not ship" list of fabricated/unsourced claims.

## Rules
- Never invent, extrapolate, or round-up a number into existence.
- "It probably was around X" is not a source. Mark it `unsourced`.
- A placeholder in a wireframe (e.g. "19,000 visitors") is not a result — never cite mock data as an outcome.
- Prefer one defensible number over three impressive-but-shaky ones.
