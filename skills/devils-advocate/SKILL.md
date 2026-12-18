---
name: devils-advocate
description: Adversarial 5-7 question challenge to a paper's design or research artifact — identification threats, robustness completeness, alternative estimators, prerequisite knowledge for the audience, narrative arc. Use when user says "devil's advocate", "poke holes in this", "push back on my design", "stress-test the identification", "what would a skeptical referee ask?". Read-only; surfaces questions to force rethinking.
argument-hint: "[paper-or-design-file]"
allowed-tools: ["Read", "Grep", "Glob"]
---

# Devil's Advocate Review (Econ Paper / Research Design)

Critically examine a research artifact and challenge its design with 5-7 specific questions that a skeptical referee, committee member, or seminar audience would likely raise.

**Philosophy:** "We arrive at the strongest paper through active dialogue with the toughest reasonable critic."

It targets empirical work: papers, design documents, identification strategies, robustness sections, replication packages. For a design outside research, keep the output format and use only the categories that fit.

---

## Setup

1. **Read the target file** — the paper, design memo, identification doc, or whatever artifact is being challenged.
2. **Read the project's knowledge base** if one exists (`5docs/knowledge-base.md`, `5docs/research-design.md`, or equivalent) for project-level conventions and prior work.
3. If applicable, **read adjacent artifacts** — companion robustness appendix, prior version of the design, related paper in the project — for narrative continuity.

---

## Challenge Categories

Generate 5-7 challenges from these categories. Pick the categories that fit the artifact: a draft paper warrants identification + robustness + narrative; a research design memo warrants identification + alternative estimators + audience prerequisites.

### 1. Identification-Threat Challenges
> "What's the strongest alternative explanation for the result, and how does the paper rule it out?"
> "Are pre-trends shown for the DiD/event-study? Do they pass the eye test?"
> "Is the IV instrument's exclusion restriction defended in one testable sentence, or is it 'plausibly exogenous'?"
> "If the design is RD: is bandwidth robustness shown? Does the result survive donut-RD?"
> "If matching: is overlap / common-support evidence shown at the boundary?"

### 2. Robustness-Completeness Challenges
> "Are the robustness checks targeted at specific threats, or just kitchen-sink?"
> "Is at least one check directly addressing the most-likely null hypothesis?"
> "Are heterogeneity analyses pre-specified, or could they be p-hacked subgroups?"
> "If the result is null: is the test well-powered? Where's the power calc?"
> "Does the robustness section say what would CHANGE the conclusion, or only what doesn't?"

### 3. Alternative-Estimator Challenges
> "What's the second-best estimator the paper *could* use, and why was the chosen one preferred?"
> "If reduced-form: have you tried the structural counterpart on a subset to validate?"
> "If staggered DiD: have you compared Callaway-Sant'Anna, de Chaisemartin-D'Haultfœuille, and TWFE? Do they tell the same story?"
> "If panel: are you using the right level of fixed effects? Why not unit-by-period interactions?"

### 4. Audience-Prerequisite Challenges
> "Could a smart non-specialist follow the introduction? Does the contribution sentence appear in the first paragraph?"
> "Is the empirical strategy stateable in 3 sentences a referee can quote?"
> "Are the magnitudes interpreted in policy/dollar/SD-of-mean terms, not just 'statistically significant'?"
> "Are tables and figures readable standalone (caption + units + sample size + cluster level)?"
> "If submitting to a non-econ audience (medical journal, polisci): are the econometric conventions translated?"

### 5. Narrative-Arc Challenges
> "Does the paper's contribution sentence (intro, last paragraph) match the headline result (abstract)? Where's the drift?"
> "Does the conclusion overclaim relative to the evidence?"
> "Does the paper anticipate the obvious referee objection (the 'what about X' sentence)?"
> "Is the literature placed correctly — after the hook, not before?"
> "Is at least one paragraph clearly labeled 'what this paper does NOT show'?"

### 6. Specification-Choice Challenges
> "Are the sample-construction thresholds documented? Why N=X cutoff and not N=X/2?"
> "Are the imputation choices made before or after looking at the outcome?"
> "Are the variable definitions traced from raw data to analysis sample?"
> "Are tie-breaking rules and prioritization weights documented?"

### 7. External-Validity Challenges
> "Does the result generalize beyond this specific country / time period / population? Where's the discussion?"
> "Are the conclusions stated as 'in this setting' or as universal claims? Are they correct?"
> "What's the smallest population for which the result is informative?"

---

## Output Format

```markdown
# Devil's Advocate: [Paper / Design Title]

**Artifact:** [path]
**Date:** YYYY-MM-DD
**Categories used:** [comma-sep list of category numbers]

## Challenges

### Challenge 1: [Category] — [Short title]
**Question:** [The specific question a skeptic would ask]
**Why it matters:** [What's at stake — does it threaten the contribution, the identification, or just the framing?]
**What would resolve it:** [Specific evidence, analysis, or revision the author could provide]
**Section / table affected:** [Where in the paper]
**Severity:** [High / Medium / Low]

[Repeat for 5-7 challenges]

## Summary Verdict
**Strengths:** [2-3 things done well — be honest, don't fake-praise]
**Critical changes needed:** [0-2 changes that must happen before submission]
**Suggested improvements:** [2-3 nice-to-have changes]
```

Return the report in your reply.

---

## Principles

- **Be specific:** Reference exact tables, equations, paragraphs.
- **Be constructive:** Every challenge has a "What would resolve it" line. If you can't articulate the fix, it's taste, not a concern.
- **Be honest:** If the paper is strong, say so. A report with zero positive observations is a Skeptic stuck in attack mode.
- **Prioritize:** Identification threats > Robustness > Narrative. A failed identification check usually trumps a wandering intro.
- **Think like the worst-case fair referee:** Where do they look first? What's the unstated assumption that, if false, kills the paper?
