---
name: voice-extractor
description: Use before writing any portfolio or case-study prose, when samples of the designer's own writing exist. Learns their voice — sentence rhythm, vocabulary, what they do and don't do — and produces a reusable voice guide so everything written downstream sounds like them, not like an LLM. Feeds case-study-writer and portfolio-writer.
---

# Voice Extractor

The single biggest tell that a portfolio was AI-written is generic register. If the designer has ever written in their own voice — old case studies, notes, posts, even Slack — learn it and lock it.

## Method

1. **Gather 2-5 real samples** of the designer's writing. More is better; old case studies and personal notes beat polished marketing copy.
2. **Read for the mechanics, not the content:**
   - Sentence length and rhythm (clipped? flowing? fragments?)
   - Person and stance (first-person? confident? self-deprecating? blunt?)
   - Vocabulary fingerprints — words they reach for, words they'd never use
   - Punctuation habits (em-dashes? lists? parentheticals?)
   - How they open and close (do they hedge, or land hard?)
3. **Extract the do/don't.** Name 5-8 things this voice *does* and 5-8 it *avoids*, with a real quote as evidence for each.
4. **Write 1-2 calibration sentences** in the voice on a neutral topic, so downstream writers have a target to match.

## Output

A `voice.md` guide: a one-paragraph characterization, a do-list and don't-list (each with a quoted example), known banned words/phrases, and the calibration sentences. Downstream `*-writer` skills read this before drafting.

## Rules
- Describe the voice from evidence, not flattery. If the samples are inconsistent, say which one to anchor on.
- Capture quirks even if "wrong" (they're what make it human) unless they actively hurt clarity.
- If no samples exist, say so and recommend `case-study-interviewer` first — the transcript of how they *talk* is itself a voice sample.
