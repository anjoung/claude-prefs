---
name: reframe
description: Pre-analysis forcing questions to clarify estimand, identification, and output design before writing code. Use before starting any new empirical analysis.
disable-model-invocation: true
argument-hint: "<brief description of the analysis>"
allowed-tools: ["Read", "Write", "Glob"]
---

# Reframe: Pre-Analysis Forcing Questions

Before writing any analysis code, work through these 7 questions with the user. This prevents wasted effort from unclear thinking.

## Steps

1. **Ask each question one at a time.** Wait for the user's answer before proceeding to the next. The questions are:

   1. **Estimand** — What is the exact causal parameter? (ATT, ATE, LATE, CATE, or descriptive)
   2. **Identification** — What is the identification strategy? (DiD, IV, RDD, selection on observables, descriptive)
   3. **Key assumption** — What is the critical identifying assumption? (parallel trends, exclusion restriction, continuity, conditional independence)
   4. **Falsification** — What pattern in the data would undermine this strategy?
   5. **Simplest version** — What is the simplest version of this analysis? (core comparison before controls/FEs/robustness)
   6. **Literature benchmark** — What is the standard specification for this type of question?
   7. **Output design** — What table or figure will show the main result? (design the output before the code)

2. **After all 7 answers are collected**, compile them into an analysis spec:

```markdown
# Analysis Spec: <title from $ARGUMENTS>
Date: <today>

## Estimand
<answer 1>

## Identification Strategy
<answer 2>

## Key Identifying Assumption
<answer 3>

## Falsification
<answer 4>

## Simplest Version
<answer 5>

## Literature Benchmark
<answer 6>

## Output Design
<answer 7>

## Next Steps
- [ ] Implement simplest version first
- [ ] Check identifying assumption
- [ ] Run falsification test
- [ ] Build toward full specification
```

3. **Save the spec** as `YYYY-MM-DD_<short-title>.md` in the project's documentation folder (`5docs/quality_reports/specs/` in the research layout). Ask where when the project has none.

4. **Present the spec** to the user for confirmation before any code is written.

## Important

- Do NOT write any analysis code during this skill — only the spec document
- If the user cannot answer a question, that is a signal: note it as unresolved
- The simplest-version question (Q5) is the most important — it prevents scope creep
