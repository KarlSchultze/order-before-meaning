# Order Before Meaning

**Book 1 of the Reversal Framework Series**  
*A mathematical journey from distinction to structure*

Author: **Karl Schultze**

---

## Project summary

`Order Before Meaning` is an educational mathematics book project. It
introduces mathematical thinking from the ground up, beginning not with
formulas, arithmetic, or advanced theory, but with a simpler act:

> noticing that things can be different.

Book 1 develops the reader from distinction, to order, to transformation, to
reversal, to invariant structure. The first public-facing version is the
**Reader's Edition**, designed for accessibility, reflection, and early reader
feedback.

This repository contains manuscript sources, layout/build files, reader-circle
materials, and generated PDFs for Book 1.

---

## Current status

**Current milestone:** Book 1 / M1 / Draft 1.0 Reviewer Copy  
**Current edition:** Reader's Edition / Reader Circle Edition  
**Audience:** general readers, curious learners, early reviewers, and future mathematical-edition readers  
**Publication status:** private review draft; not final publication

## Reader portal

The repository includes a reader portal in `docs/`.

The portal gathers current drafts, links to the Reader Edition and Math Edition scaffolds, and includes a no-account feedback form.

The current deployment target is Cloudflare Pages with a Cloudflare D1 database for reader feedback. Setup notes live in:

```text
docs/CLOUDFLARE_DEPLOYMENT.md
```

The older GitHub Pages workflow remains in `.github/workflows/pages.yml`, but Cloudflare is preferred while the repository stays private and feedback responses remain project-owned.

The M1 reviewer copy includes:

- Preface
- Introduction
- Part I - Discovering Difference
- Chapter 1 - Noticing Difference
- Chapter 2 - The Same Things, A Different Story
- Chapter 3 - Stepping Back
- Part II - Discovering Transformation
- Chapter 4 - Following the Rules
- Chapter 5 - Turning Things Around
- Chapter 6 - Coming Home Again
- Part III - Discovering Structure
- Chapter 7 - What Never Changes?
- Chapter 8 - Seeing the Whole Picture
- Closing Remarks
- Acknowledgements
- About the Author
- Glossary
- Appendix A - Experiments for the Curious
- Appendix B - Where to Go Next
- Reader Feedback
- Version Information

---

## What this book is trying to do

This project is not trying to impress the reader with advanced notation. It is
trying to show that meaningful mathematics can begin from simple observations.

The Reader's Edition repeatedly asks:

- What do you notice?
- What changed?
- What stayed the same?
- What structure appears when we step back?

The core learning path is:

1. **Difference** - objects can be distinguished.
2. **Order** - the same objects can be arranged differently.
3. **Collection** - all arrangements can be viewed together.
4. **Rule** - a consistent transformation moves one arrangement to another.
5. **Reversal** - turning an arrangement around changes order while preserving the objects.
6. **Involution** - applying reversal twice returns home.
7. **Invariant** - some things remain unchanged through transformation.
8. **Structure** - the whole system becomes visible when observations connect.

The intended feeling is: calm, curious, clear, and participatory.

---

## Important boundaries

This repository is for an **educational book series**, not for a claimed proof
of a major open problem.

When editing this repo:

- Preserve the distinction between the **Reader's Edition** and any future **Mathematical Edition**.
- Do not over-formalize the Reader's Edition.
- Keep the prose approachable and observation-driven.
- Avoid turning gentle explanations into dense textbook language.
- Preserve the central theme: **order before meaning**.
- Treat generated PDFs as build outputs unless intentionally released.
- Do not overwrite manuscript sources without keeping a recoverable version.

---

## Project history

This educational book project grew out of earlier explorations of reversal,
dyadic refinement, and Nyman-Beurling-style questions. Those research notes are
part of the project's history, but they are not the purpose of this repository.

This repository should not claim a proof of the Riemann Hypothesis. Any future
applications or RH-adjacent research should be documented separately from the
Reader's Edition and should clearly distinguish proven statements, conditional
reductions, numerical evidence, heuristics, and open questions.

---

## Repository layout

The repo is currently organized around these roles:

```text
.
|-- README.md
|-- PROJECT_STATE.md
|-- DECISIONS.md
|-- CHANGELOG.md
|-- REVISION_HISTORY.md
|-- KNOWN_IMPROVEMENTS.md
|-- books/
|   `-- book1/
|       |-- reader/
|       |   |-- README.md
|       |   |-- current/
|       |   |   `-- master.md
|       |   |-- drafts/
|       |   |   `-- v0.1/
|       |   |       `-- master.md
|       |   |-- english/
|       |   |   |-- README_FIRST.md
|       |   |   `-- READER_PACKAGE_STRUCTURE.md
|       |   `-- vietnamese/
|       |       |-- README.md
|       |       `-- drafts/
|       |           `-- v0.1/
|       |               `-- master.md
|       |-- reviews/
|       |   |-- README.md
|       |   `-- forms/
|       |       `-- Book_1_Reviewer_Feedback_Form.pdf
|       |-- figures/
|       `-- assets/
|-- reader_circle/
|-- scripts/
|   `-- build_reader_circle.ps1
`-- typst/
    |-- book1-reader.typ
    |-- output/
    `-- styles/
        `-- obm-style.typ
```

If the local tree evolves, prefer the existing local structure and update this
section rather than moving files unnecessarily.

---

## Key source files

### Manuscript

The canonical manuscript source is:

```text
books/book1/reader/current/master.md
```

The preserved initial recovered draft is:

```text
books/book1/reader/drafts/v0.1/master.md
```

The first Vietnamese reader draft is:

```text
books/book1/reader/vietnamese/drafts/v0.1/master.md
```

These should be treated as important source material. Do not delete or rewrite
them without first confirming which file is canonical and preserving a
recoverable version.

### Typst layout

The current Typst project lives under:

```text
typst/book1-reader.typ
typst/styles/obm-style.typ
```

The Typst files control page layout, typography, headers, chapter openers, page
numbering, and reader-edition formatting.

### Build script

The Windows build script is:

```text
scripts/build_reader_circle.ps1
```

This script builds the current Reader Circle PDF.

---

## Building the Reader Circle PDF

On Windows PowerShell, from the repo root:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\build_reader_circle.ps1
```

The script currently runs:

```powershell
typst compile typst/book1-reader.typ typst/output/Order_Before_Meaning_Book1_ReaderCircle_v1.pdf
```

Expected output:

```text
typst/output/Order_Before_Meaning_Book1_ReaderCircle_v1.pdf
```

If the build fails inside Typst with a context-related page counter error,
check page-number code inside `typst/styles/obm-style.typ`. Typst page counters
that depend on layout context may need to be wrapped in a `context` expression.

---

## Reader Circle package

The Reader Circle package is designed for private early review.

A complete package should include:

1. **Start Here** - short instructions for readers.
2. **Order Before Meaning - Book One** - the reviewer PDF.
3. **Optional Reader Reflection** - an HTML reflection form that lets readers save feedback locally.
4. **Optional Conversation Notes** - a printable notes page for discussion.

The reviewer package should make the reader feel invited, not tested. Feedback
should focus on clarity, pacing, emotional response, confusing moments, and
where the reader felt curiosity.

---

## Reader feedback goals

When sending the book to early readers, ask for feedback such as:

- Where did the book feel clear?
- Where did the book feel slow?
- Where did curiosity increase?
- Which chapter felt strongest?
- Which chapter felt weakest?
- Were there moments where the reader wanted an example, diagram, or pause?
- Did the idea of reversal feel natural by the time it appeared?
- Did the ending make the book feel complete, or did it feel like it needed more?

Avoid asking early readers to judge the mathematical depth. The Reader's
Edition is meant to test accessibility and resonance first.

---

## Style guide

### Voice

Use a calm, direct, reflective voice.

Good:

```text
What changed?
Not the objects.
Only their positions.
```

Avoid:

```text
The permutation operation induces a nontrivial transformation on the ordered tuple while preserving the underlying set.
```

That kind of formal language belongs in a future Mathematical Edition, not the
Reader's Edition.

### Paragraphs

Short paragraphs are intentional. The book is designed to breathe.

Do not compress the manuscript into dense blocks unless preparing a separate
technical edition.

### Repetition

Some repetition is part of the teaching style. It helps the reader notice the
same idea from different angles. Remove repetition only when it weakens the
pacing.

### Spelling and tone

The manuscript currently uses spellings such as `colours`. Preserve the
existing spelling style unless the entire project is intentionally standardized
later.

---

## Visual direction

The visual identity developed for the project uses:

- clean serif typography;
- generous margins;
- chapter opener pages;
- subtle geometric watermark/emblem motifs;
- minimal black/grey text;
- a calm book-like layout rather than a flashy textbook style.

Chapter opener concepts include:

- Chapter 1 - Noticing Difference: "These things are different."
- Chapter 2 - The Same Things, A Different Story: "The same things can be arranged differently."
- Chapter 3 - Stepping Back: "Many arrangements begin to reveal a landscape."
- Chapter 4 - Following the Rules: "A rule gives change a direction."
- Chapter 5 - Turning Things Around: "Reversal changes order while preserving what is there."
- Chapter 6 - Coming Home Again: "Repeating a simple rule can reveal a journey."
- Chapter 7 - What Never Changes?: "Some things remain even as the arrangement moves."
- Chapter 8 - Seeing the Whole Picture: "The structure appears when the observations connect."

---

## Versioning

Use simple milestone labels:

```text
M1 - Draft 1.0 Reviewer Copy
M2 - Reader Circle Revision
M3 - Layout Revision
M4 - Mathematical Edition Scaffold
```

Suggested file naming:

```text
Order_Before_Meaning_Book1_Readers_Edition_M1.pdf
OBM_Book1_M1_ReaderCircle.zip
book1-reader.pdf
```

When generating release packages, avoid overwriting prior milestones. Add a
new milestone or date suffix instead.

---

## Working with Codex

Codex should be asked to work conservatively in this repo.

Recommended first tasks:

1. Inspect the repo tree.
2. Identify the canonical manuscript file.
3. Identify the canonical Typst entry point.
4. Run or inspect `scripts/build_reader_circle.ps1`.
5. Fix build errors without changing manuscript content.
6. Add missing documentation around build outputs.
7. Preserve previous README content by folding it into this README rather than replacing useful sections.

Recommended instruction for Codex:

```text
This is the Order Before Meaning educational book repo, not the Nyman-Beurling/RH research repo. Preserve the Reader's Edition tone. Do not over-formalize the manuscript. Focus first on build reliability, README clarity, packaging, and reader-circle handoff materials.
```

---

## Suggested `AGENTS.md`

For Codex or other repo assistants, consider adding:

```md
# AGENTS.md

## Project identity

This is the Order Before Meaning educational book repository. It is Book 1 of the Reversal Framework Series.

## Primary goal

Maintain and improve the Reader's Edition manuscript, Typst layout, build scripts, and Reader Circle package.

## Editing rules

- Preserve the calm, accessible, observation-first tone.
- Do not turn Reader's Edition prose into dense formal mathematics.
- Separate Reader's Edition material from future Mathematical Edition notes.
- Do not overwrite canonical manuscript files without preserving a backup or diff.
- Prefer small, reviewable commits.
- Keep generated PDFs and packaged zips clearly separated from source files.

## Build priority

The build should work from the repo root with:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\build_reader_circle.ps1
```

If Typst reports a context error for page counters, inspect `typst/styles/obm-style.typ` and wrap context-dependent calls appropriately.
```

---

## Copyright and use

Copyright (c) 2026 Karl Schultze. All rights reserved.

This draft is provided for private review and feedback. Do not redistribute
without permission from the author.

---

## Project note

This book began from a simple guiding idea:

> Before we can ask what something means, we can ask how it is ordered.

That idea should remain visible in every part of the project: the writing, the
structure, the diagrams, the reader prompts, and the build package.
