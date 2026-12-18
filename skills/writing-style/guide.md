# Writing style guide

For memos, reports, READMEs and design notes. The reader is the author after months away, or a
colleague who knows the subject and has not opened the code. Both must follow the document from the
document alone.

Each rule is a check to apply to a sentence. ✗ marks the fault and ✓ the fix. The rules draw on the
Google developer documentation style guide, the Google Technical Writing courses, the Microsoft
Writing Style Guide and the GitLab documentation style guide, restated in my own words.

Sections: voice, sentences, words, lists, tables, numbers and dates, headings and structure, figures,
links and sources, formatting, reports, the check.

## Voice

- **V1** "I" is the named author. Person, tense and register stay the same from the first paragraph to
  the last. A drafting model has no voice of its own.
- **V2** In a reference or report, do not address the reader. In a how-to, use the imperative.
    - ✗ "You can filter on the status."
    - ✓ "The status column is there to filter on."
- **V3** "We" means a named group, and the document says who.
- **V4** Common contractions are fine (it's, doesn't). None on a proper noun.
- **V5** Direct and precise, like a careful colleague. No warmth markers, slang, humor, exclamation
  marks or rhetorical questions. No signposting ("this section explains", "as mentioned", "note
  that"). No arrows in prose.
- **V6** A verified fact carries no hedge. An open doubt is stated as a doubt, with the check that
  would settle it.
    - ✗ "The two systems probably agree on most orders."
    - ✓ "The two systems agree on 95% of orders."
    - ✓ "Unverified: whether the systems agree on refunds. The refund table would settle it."
- **V7** Use must, can and might. Avoid should, may and would. A recommendation is an imperative or
  "I recommend".

## Sentences

- **S1** One idea per sentence, under 26 words.
    - ✗ "The import leaves sets of duplicate ids, and a set is not something a merge can use, so each
      set becomes a row, whose id is the lowest in the set and never changes."
    - ✓ "The import leaves sets of duplicate ids. A merge cannot use a set, so each set becomes one
      row. The row keeps the lowest id in the set."
- **S2** Name the actor: the job, the script, the rule, the log, the team, or I. Passive only when no
  actor exists.
    - ✗ "A flag beside the order, read from the three checks."
    - ✓ "The import job reads the three checks and writes a flag beside the order."
- **S3** Mechanical verbs for code and data: reads, writes, drops, joins, keeps, counts, returns. Not
  knows, sees, wants or thinks. A condition takes "requires" or "must".
- **S4** Present tense for what the system does. What happened once, and when, belongs in a record.
- **S5** Condition, place or purpose first, then the action.
    - ✗ "An order takes the store's region when it has no region code."
    - ✓ "When an order has no region code, it takes the store's region."
- **S7** A pronoun has one visible antecedent, in the same sentence or the one before. Otherwise
  repeat the noun. No sentence opens with a bare This, It, These or That.
- **S8** Keep "that", "which", "then" and "of" where they show the structure. A comma goes before
  "which" and none before "that".
- **S9** At most two nouns before the noun that they modify. "Only" sits next to the word it limits.
    - ✗ "the order status change log file"
    - ✓ "the log file for changes in order status"
- **S12** No "there is", "there are" or "it is … that". Start with the subject.
    - ✗ "There are 20 stores in two regions."
    - ✓ "Of 500 stores, 20 sit in two regions."
- **S14** No contrast tricks ("not X but Y", a colon that sets up a reveal). No forced groups of
  three. No run of sentences in one shape.
    - ✗ "The flag is not a correction but a label."
    - ✓ "The flag is a label. It changes no order."
- **S16** When a reader could assume an effect, say there is none.
- **S17** Each step says what it does and what it settles, without a lookup elsewhere.
- **S18** A sentence that lists two or more long items becomes a list. Short items stay in the
  sentence, with serial commas.
- **S19** A paragraph holds one topic, states it in the first sentence and runs three to five
  sentences.
- **S20** A fragment is allowed in a table cell and after a label. Elsewhere a sentence has a verb.
- **S22** No figurative language: no metaphor, idiom or figure, project jargon included. Replace the
  figure with the literal term. Give the code identifier once, in code font.
    - ✗ "stores that died before the cutoff"
    - ✓ "stores that closed before the cutoff (`inactive` in the status column)"

## Words

- **W1** One term per thing. A thing with two names in one document is a finding.
- **W3** Define a term at its first use, in italics, in the same sentence. Define it once.
- **W4** Spell out an abbreviation at its first use, with the short form in parentheses. Do not
  introduce one that is used once. A plural adds s with no apostrophe. No "(s)" plurals.
- **W6** "e.g." and "i.e." only inside parentheses or a table cell. No etc., cf., viz. or via.
- **W7** Words in their primary sense: since is time, because is cause, while is time, once is one
  time.
- **W9** No now, currently, new, recently, latest, soon or "at present". State what is.
    - ✗ "now 12 joins"
    - ✓ "12 joins (`import.log`)"
- **W10** No praise or stock words: simply, easily, robust, clearly, crucial, leverage, seamless,
  insights, landscape, delve, unlock, navigate, pivotal, showcase, underscore. Give the number or the
  fact.
    - ✗ "The two systems agree well."
    - ✓ "The two systems agree on 95% of orders."
- **W11** The plain word and no filler: use not utilize, so not consequently, about not
  approximately, to not in order to, because not due to the fact that. One strong verb over a weak
  verb and a noun.
    - ✗ "causes the triggering of the import"
    - ✓ "starts the import"
- **W12** Keep a, an and the. No more than two prepositional phrases in a row.
- **W14** US spelling. No Latin or other non-English phrases.
- **W15** "Data" takes a singular verb.

## Lists

- **L1** Numbers for a sequence or a rank, bullets for the rest. Never a list of one item.
- **L2** A complete sentence or a label introduces every list and ends in a colon. The items do not
  complete a sentence begun in the introduction.
- **L3** Items are parallel in grammar, length and punctuation. An item with a verb ends in a period.
- **L5** A rule or step item has a bold name, a colon and a lowercase description.
- **L6** No worked example inside a list of rules. Put the example in a sentence after the list.
- **L7** At most two levels. A third level becomes a table or a section.
- **L10** More than seven items are grouped or split, unless the order mirrors the code.

## Tables

- **T1** A table when each item carries three or more values, when numbers must line up, or for pairs
  of measure and value. Never for layout or for a single row.
- **T2** A sentence before the table says what it shows and ends in a colon.
- **T3** Headers in sentence case, with the unit of a numeric column. Numbers align right. One unit
  and one precision per column.
- **T4** The identifying column comes first and the description last. Rows have a logical order. No
  merged or blank cells. An empty cell holds an em dash, the one place where an em dash is allowed.
- **T6** A cell holds a value, a phrase or one sentence.
- **T7** Entries in a column are parallel.
- **T10** The text after a table says what the numbers show. It does not repeat them.

## Numbers and dates

- **D1** Words for zero to nine in prose. Numerals from 10, in tables, with a unit or %, and for
  years and identifiers. A sentence never starts with a numeral.
- **D2** A comma from four digits. None in years, codes or line numbers.
- **D3** A leading zero before a decimal. One decimal for a share, unless two are needed to tell rows
  apart.
- **D4** The percent sign attached to the numeral. "Percentage points" in words.
- **D5** A rounded number is "about 4,000". No k, M or B.
- **D7** A range takes an en dash with no spaces and both ends in full: 2010–2019.
- **D8** A date is 2026-01-31. A month alone is "January 2026". Time is 24-hour, 17:30.
- **D10** A space between a number and its unit (800 px). None before % or after $. Abbreviated units
  have no plural.
- **D12** Dimensions use ×: 1200×800 px.
- **D14** Formulas go in math notation. A variable in prose is italic or in math.
- **D15** Hyphenate a compound before a noun when it could be misread (store-level, five-minute). Not
  after an -ly adverb. No suspended hyphens.
- **D16** Prefixes close up (nonmissing, rerun) except before a capital or a number.
- **D18** No semicolons: write two sentences or a list. Hyphens join words, en dashes join ranges, and
  neither takes spaces.
- **D19** Prose gives the exact number when the number is the point, and a rounded one when it is
  context. A table is exact.

## Headings and structure

- **H1** One title, in sentence case.
- **H2** Levels in order, none skipped, nothing deeper than the fourth.
- **H3** Sentence case with no end punctuation, bold or links.
- **H4** Headings at one level are parallel: a noun phrase for reference, a verb and a noun for a task.
  No -ing opener, no "How to", and none of Overview, Introduction, Notes or Misc.
- **H5** Headings are unique in a document and do not repeat the parent's words.
- **H6** At least one sentence under every heading. A section under three sentences merges into its
  neighbor.
- **H8** The first paragraph names the subject and its boundary: what is covered, for whom, and what
  other documents cover.
    - ✗ "This document describes the import."
    - ✓ "The nightly import turns the raw order files into the two tables that billing reads."
- **H9** The sentence that the reader came for leads the document, the section and the paragraph.
  History, method and caveats follow it.
- **H10** A document with more than six sections opens with a list of them.
- **H13** In a record, each entry is one bullet that begins with its date, in date order.
- **H14** Things appear in the order the reader needs them: a term before the rule that uses it, the
  rule before the count that it produces.
- **H15** Refer to a section by its heading, and to a table as "the following table". Never "above" or
  "below".
- **H16** Outside a record, state what is. Leave out when, how and by whom it was decided or changed,
  and what it replaced. Give a choice with its reason.
    - ✗ "I decided the cutoff on 2026-01-31, after three rounds."
    - ✓ "The cutoff is 30 days, because refunds close after 30 days."

## Figures

- **C1** A figure where words would be longer or less clear. Never a picture of text, code or a table.
- **C2** A sentence before the figure says what it shows. The sentence after says what to notice.
- **C4** Every image has alt text: one sentence that says what the figure shows.
- **C5** Every fact in a picture is also in the text or in a table beside it.
- **C10** One idea per figure. A plot with more than five series becomes small multiples or a table.
- **C11** Shape or a label carries the meaning, never color alone.
- **C12** A data figure comes from a script and is never edited by hand.
- **C13** Text inside a figure is short, with units on the axes and no undefined abbreviation.

## Links and sources

- **R1** Link where the reader may need to go next, once per section per target.
- **R2** Link text reads as part of the sentence and names the target. Never "here", "this page" or a
  bare URL.
- **R7** Cite a source by author, year and title, or by organization and title.
- **R8** Point to the decision record once, in the first paragraph. After that, state the rule with no
  date and no ticket number.
- **R9** A number carries its source: the log, the table or the script that printed it. Assert nothing
  that no file supports. When a file changes, read the number again.
- **R10** Paraphrase and link. A quotation is short, in quotation marks, with its source.
- **R11** A callout only for information outside the flow, such as a warning before an action that
  cannot be undone.

## Formatting

- **F1** Bold only for a label that starts an item. Never for emphasis.
- **F2** Italics for a term at its definition, a variable and the title of a book. Never for emphasis.
- **F3** Code font for anything a machine reads or prints: files, paths, columns, flags, commands,
  values. A code item takes a noun after it and no possessive.
    - ✗ "`orders.csv`'s rows"
    - ✓ "the rows of the `orders.csv` file"
- **F5** Straight double quotation marks. A period goes inside for prose and outside for a value.
- **F6** Name a file type by its format (a CSV file), not its extension.
- **F7** No underlining, colored text, all caps or emoji.

## Reports

A report describes a change that is not built: what the system does today, what it will do, and the
decisions the change needs.

- **P1** State each change as before and after: what the step does today, what it will do, why, and
  what it affects later. "Today" and "after the change" mark the two states, and both are allowed
  here.
    - ✗ "Its two reads become one read."
    - ✓ "Today the import loads two order files and appends them. After the change it will load one
      file, and the append step is deleted."
- **P2** An action is a verb with its actor and its object. Never a noun that stands for the action,
  such as "the read" or "the merge".
- **P3** The plain description comes first. A code name follows in parentheses, once, where the reader
  must find the thing in the code.
- **P4** The first section stands alone. It gives the finding, the size of the work and the decision
  asked for, and it uses no term that a later section defines.
- **P5** A decision states the question, each option with its cost, and the recommendation with its
  reason, in full sentences.

## The check

After drafting, check the document in two passes, in this order:

1. **The reading test.** A reader with no access to the code or the conversation reads the document.
   The reader lists every undefined term and every sentence that the reader cannot restate in plain
   words. When Claude drafts, a subagent in a fresh context is that reader, given only the document
   and this guide. Fix every item on the list.
2. **The rules.** Go through the document sentence by sentence. Start with the reader, W3, S2, S17 and
   S22. A search for semicolons, banned words and long sentences comes last, and it does not replace
   the check.
