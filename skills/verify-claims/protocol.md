# Post-Flight Verification (anti-hallucination)

Symmetric partner to pre-flight input checks. Where pre-flight proves inputs were read *before* work, post-flight proves the output's factual claims hold *after* drafting — before the skill returns to the user.

**Adapted from:** Dhuliawala et al. 2023, "Chain-of-Verification Reduces Hallucination in Large Language Models" ([arXiv:2309.11495](https://arxiv.org/abs/2309.11495)). The **independence trick** — answer verification questions in a context that does not contain the original draft — is architecturally enforced here by starting `claim-verifier` by name with the Agent tool. That agent cannot self-confirm; it has never seen the draft.

## When this protocol applies

Any draft that contains **factual claims that can be independently verified** against a source. High-risk claims are citations, paraphrased findings, numbers, dataset structure, and statements that nobody has done something.

It does **not** apply to output that a compiler or a test suite already verifies.

## The 4-step CoVe protocol

### Step 1 — Draft (the skill's normal output generation)

Produce the response as usual. Do not short-circuit the post-flight check even for "obviously correct" drafts.

### Step 2 — Extract claims

From the draft, identify every assertion of the form:

- **Citation claims:** "Author (Year) shows X."
- **Existence claims:** "A dataset called X contains Y fields."
- **Numerical facts:** "N = 10,000" / "coefficient = 0.42" / "p < 0.01"
- **Named entities:** researcher names, paper titles, venues, package names
- **Negative literature claims:** "No prior work studies X."

Skip:
- **Opinions** ("this is a promising direction") — not verifiable
- **Suggestions** ("the user could try IV with instrument Z") — forward-looking
- **Definitions Claude introduces itself** ("let τ denote the treatment effect")

### Step 3 — Generate verification questions

For each extracted claim, write one specific, answerable question whose answer can confirm or refute the claim from the source material alone. Good questions name the source explicitly. Bad questions are open-ended.

| Bad question | Good question |
|-------------|--------------|
| "Is Callaway and Sant'Anna (2021) about DiD?" | "In Callaway and Sant'Anna (2021), *J. Econometrics*, what is the exact estimator name in Section 4?" |
| "Does the estimator require parallel trends?" | "Does Callaway and Sant'Anna (2021) Section 4 Assumption 2 use unconditional or conditional parallel trends?" |

### Step 4 — Answer in fresh context, then reconcile

Start `claim-verifier` with the Agent tool (`subagent_type=claim-verifier`). Do not use a fork, which inherits the conversation and the draft with it. Hand it: claims, verification questions, source material pointers. **Do not include the draft** in the prompt.

Receive back a verification report. Three outcomes:

- **PASS** (all claims match): return the draft to the user as-is.
- **PARTIAL** (some `cannot-verify`, no hard discrepancies): return the draft with explicit uncertainty flags on the unverified claims, so the user knows to double-check them.
- **FAIL** (at least one claim contradicts the source): list each discrepancy with its evidence. When the user asked for corrections, **regenerate the affected section** using that evidence. If regeneration still fails after 2 attempts, return the best draft with discrepancies surfaced as a warning block — do not silently ship a known-wrong claim.

## Output contract

Every skill that applies this protocol must include a structured Post-Flight block in its response:

```markdown
## Post-Flight Verification

**Claims extracted:** N
**Verified independently:** N (`claim-verifier`, fresh context)
**Outcome:** PASS | PARTIAL | FAIL → regenerated

### Verified

| ID | Claim | Evidence |
|----|-------|----------|
| C1 | [claim] | [source + loc] |

### Unverifiable (user review recommended)

- **C4** — [reason, e.g., paywalled source]

### Discrepancies (regenerated)

- **C3** — original draft: "N = 10,000"; source shows: "N = 1,000". Corrected in final response.
```

## Fail-closed semantics

If the verifier agent errors out, returns malformed output, or times out, **do not silently ship the draft.** Surface a warning block:

> "Post-Flight verification failed (verifier error: …). Draft has not been independently checked. Treat the output as provisional."

Hallucination discipline is most valuable precisely when things are going sideways — that's when silent failures are most expensive.


