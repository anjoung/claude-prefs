---
name: writing-style
description: Draft, edit or check a memo, report, README, design note or other document against my writing style guide. Use when I ask for a document, ask for an edit "in my style", or ask for a style check.
argument-hint: "[file to check, or what to draft]"
---

# Writing style

The rules are in [guide.md](guide.md). Read that file in full before you draft or check. A summary
keeps only the rules that are easy to search for, and those are the least important ones.

**Input:** `$ARGUMENTS`, a file to check or a description of the document to write.

## Scope

- The guide covers documents: memos, reports, READMEs, design notes, how-to pages.
- A team or company style guide wins wherever it differs. Ask for it when the document is official.
- Code comments and commit messages follow the repo's conventions, not this guide.

## To draft

1. Settle the reader, the decision or question the document serves, and its kind: hub, reference,
   stage note, record, review or report. Ask only for what you cannot find.
2. Read `guide.md` in full.
3. Draft with the sentence that the reader came for at the top.
4. Run the two-pass check at the end of the guide. The first pass is a reading test by a subagent in
   a fresh context, given only the draft and the guide.
5. Fix the findings. List the fixes in your message, not in the document.

## To check an existing document

1. Read `guide.md` in full, then the document.
2. Run the two-pass check.
3. Report each finding with its location, the rule number, the current text and the proposed text.
   Do not edit the file until I approve.
