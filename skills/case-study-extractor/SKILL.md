---
name: case-study-extractor
description: Use when the source material for a case study already exists but is scattered or buried — old portfolio decks, PDFs, design files, repos, Slack/email threads, meeting transcripts, a legacy website. Mines it into structured case content without the designer re-typing it from memory. Pairs with case-study-interviewer (extractor pulls from artifacts; interviewer pulls from the person).
---

# Case Study Extractor

Years of real evidence usually already exist — a 68-page spec, an old deck, a repo, a research doc. The detail in those beats reconstructed memory. Extract it, structure it, and flag what's missing.

## Method

1. **Inventory the sources.** List every artifact and what kind it is (deck, spec, repo, transcript, exported site). Note size and date — newer usually wins on conflicts.
2. **Pull text losslessly first.** Convert each source to plain text before interpreting (PDF→text, export→markdown). Keep the raw extraction; never discard fidelity at the extraction step.
3. **Read for the case, not the noise.** From the raw text, pull: the problem framing, the approach/process shown, specific design decisions, the system/IA, any stated metrics, and the designer's own voice/phrasing.
4. **Structure per case.** Produce one organized markdown per project: problem · approach · key decisions · what shipped · outcomes · method-on-display. Preserve the designer's own words where they're strong.
5. **Resolve conflicts with newest-info.** When an old artifact and the current portfolio disagree on a figure, prefer the current/defensible one and record the discrepancy — don't silently pick.
6. **Flag, don't fabricate.** Tag every metric `[in source]` vs `[needs verification]`. If a famous number (e.g. "$5M saved") isn't actually in the artifact, say so explicitly — route it to `proof-finder`.

## Output

- `extract/raw/` — lossless text of every source.
- `extract/organized/<case>.md` — structured per-case content.
- `extract/README.md` — index mapping sources → cases, plus an **honesty-flags** section listing every conflict, missing metric, and "this isn't where that number lives."

## Rules
- Read-only on the originals. Copy out; never edit or delete the source.
- Don't summarize away the detail — the detail is the point.
- Image-only assets (screenshots) are noted by path, not invented into prose.
- Hand the organized output to `case-study-builder`; hand the flags to `proof-finder`.
