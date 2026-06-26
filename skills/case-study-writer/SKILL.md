---
name: case-study-writer
description: Use to draft case-study prose from a structured outline (from case-study-builder) in the designer's own voice (from voice-extractor). Writes the sections, not a wall of text — concrete, honest, decision-forward. Use after the structure and voice are set, never before.
---

# Case Study Writer

The structure is the argument; this skill gives it words. Good case-study prose is specific, decision-forward, and sounds like the designer — not like a portfolio template.

## Method

1. **Load the inputs.** The outline (sections, jobs, evidence, lengths) and the `voice.md` guide. Match the voice; do not default to LLM register.
2. **Write section by section,** each landing its one point. Lead with the specific, not the abstract ("The checkout dropped 12% of users at the address step" beats "There were UX challenges").
3. **Write the Decisions section hardest.** Name the fork, the choice, the rejected alternative, the reasoning. This is where craft shows.
4. **Keep yourself in it.** First person, your specific contribution. "I decided", "I argued for", not "the team felt".
5. **Numbers only as graded.** Use `proof-finder` grades — `verified` numbers stated plainly, `self-stated` owned carefully, nothing `unsourced`.
6. **Cut on the second pass.** Delete restated-the-obvious, process theater, and adjectives doing the work nouns should. 600–1200 words.

## Voice floor (unless voice.md overrides)
- No filler openings ("In today's fast-paced world"), no "passionate about", no "results-oriented".
- No em-dashes if the designer's brand bans them; no emojis on a professional case.
- Concrete verbs, real specifics, honest scope.

## Output
Finished case-study prose, section by section, ready to drop into the page. Flag any spot where the outline promised evidence that's still `[needs asset]`.

## Rules
- Don't invent detail to make a section flow — if the material isn't there, the section is too long.
- Don't smooth a fabrication into elegant prose. Honest-and-plain beats polished-and-false.
- Match the depth budget; a longer case study is not a better one.
