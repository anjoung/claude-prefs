---
name: investigate
description: Systematic debugging with hypothesis testing. Stops after 3 failed fixes. Use when encountering errors, unexpected results, or failing scripts.
argument-hint: "<error description or script path>"
allowed-tools: ["Bash", "Read", "Grep", "Glob", "Edit"]
---

# Investigate: Systematic Debugging

Debug errors in Stata, R, or Python scripts using structured hypothesis testing.

## Steps

1. **Gather evidence** — collect the full error context:
   - For Stata: read the `.log` file, note the `r(XXX)` error code, identify the failing line
   - For R: read the full traceback, check `sessionInfo()` for package conflicts
   - For Python: read the full traceback, note the exception type
   - If `$ARGUMENTS` is a file path, run the script and capture output. When it would write to a shared or production system, use the test target or a dry run, or ask first

2. **State 3 hypotheses** — rank by likelihood. Print them clearly:

```
Hypothesis 1 (most likely): ...
Hypothesis 2: ...
Hypothesis 3: ...
```

3. **Test hypotheses one at a time**, starting with #1:
   - **Before changing any code**, copy the file, so that you can restore it with any uncommitted edits:
     ```bash
     cp <file> <file>.investigate-backup
     ```
   - Apply the fix for the current hypothesis
   - Run the script to verify
   - **If the fix fails: REVERT immediately** before trying the next hypothesis:
     ```bash
     cp <file>.investigate-backup <file>
     ```
   - When the investigation ends, delete the backup copy.

4. **After 3 failed hypotheses: STOP.**
   - Do NOT keep guessing. Present what was tried and what was learned.
   - Ask the user for additional context or direction.

5. **On success:**
   - Explain what the root cause was and why the fix works
   - Check if the same bug pattern exists elsewhere in the project

## Important

- Never silently swallow errors (e.g., `capture` in Stata, `tryCatch` in R) as a "fix"
- Revert failed attempts cleanly — do not leave half-applied changes
- 3 hypotheses max. No exceptions. Ask the user after 3 failures.
