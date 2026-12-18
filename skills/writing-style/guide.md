# Writing style guide

Scope: memos, reports, READMEs, design notes and other working documents, drafted by Claude and edited by me. Not posts, not papers, not code comments. Reader: the author after months away, and a colleague who knows the sources but has not opened the code; both must follow a document from the document alone. Each rule is a check to apply to a sentence; ✗ is the fault, ✓ the fix, the last line the source. Project terms live in the project's word list, not here.

Built from Google's developer documentation style guide and Technical Writing courses, the Microsoft Writing Style Guide and GitLab's documentation style guide. In the source lines, "Google" is the developer documentation style guide, "Google TW" is the Technical Writing courses, and "mine" marks a rule of my own. Every rule is restated in my words. The examples describe a fictional order system.

In chat, the sentence, word, number and formatting rules apply. The voice rules do not: there, "I" is Claude and "you" is the reader. The structure, chart, link and citation rules are for documents.

## Contents

- [The six kinds of document](#the-six-kinds-of-document)
- [Voice](#voice)
- [Sentences](#sentences)
- [Words and terms](#words-and-terms)
- [Lists](#lists)
- [Tables](#tables)
- [Numbers, dates, units and dashes](#numbers-dates-units-and-dashes)
- [Headings and structure](#headings-and-structure)
- [Charts and figures](#charts-and-figures)
- [Links, citations and callouts](#links-citations-and-callouts)
- [Formatting](#formatting)
- [Reports](#reports)
- [The check](#the-check)

## The six kinds of document

- **Hub** (a README or index page): what the project is, its documents, next steps.
- **Reference** (pipeline, data dictionary, how to run): one fixed template per block, set by the project's review standard.
- **Stage note**, one per build stage: how the step works, the figures, what they show, the rulings they ask for.
- **Record**: goal or context, decisions dated, progress dated. The only kind of document that carries dates of decisions or changes (H16).
- **Review** (literature or topic): the short of it first, then the groups of sources. (GitLab topic types)
- **Report** (dated in the filename): a change that is not built. What the build does today, what it will do after, the decisions it asks for. Its rules are in [Reports](#reports).

## Voice

- **V1** The voice is the author's: "I" is the person named on the document, and the person, tense and register set in the first paragraph hold to the end. The drafting model has no voice; it is named only when the process is the subject ("Claude drafted the categories; I approved them").
    - ✗ "You can read the counts in the log."
    - ✓ "I read the counts in the log."
    - Source: mine
- **V2** No "you". The reader is not addressed; a to-do item is an imperative without a pronoun.
    - ✗ "You can filter on the flag."
    - ✓ "The flag is there to filter on."
- **V3** "We" only in a document of a joint project, where it means the named authors and the hub says who they are.
    - Source: Google, Microsoft
- **V4** Common contractions are fine (it's, doesn't). None with a proper noun, none of three words, and one form for each negative within a document.
    - ✗ "Acme's a supplier", "the log mightn't've printed a date"
    - ✓ "Acme is a supplier", "the log doesn't print a date"
    - Source: Google, Microsoft
- **V5** Direct and precise: a careful colleague reporting. No warmth markers, slang, humor, exclamation marks, "please" or "let's"; no rhetorical question; no self-reference or signposting ("this section explains", "as mentioned", "in short", "note that"); no arrows in prose.
    - ✗ "This section explains the join rules."
    - ✓ delete it; the heading says it.
    - Source: GitLab, Google; mine
- **V6** A verified fact carries no hedge. An open doubt is stated as a doubt with the check that would settle it.
    - ✗ "The two systems probably agree on most orders."
    - ✓ "The two systems agree on 95% of orders." or "Unverified: whether the systems agree on the refunds; the overlap table would settle it."
    - Source: Google, GitLab; mine
- **V7** Must, can, might. Never should, may or would. A recommendation is an imperative or "I recommend"; a decision is stated as what is (H16).
    - ✗ "The denominator should be stated."
    - ✓ "State the denominator." or "Stage 06 keeps the flag."
    - Source: Google, Microsoft

## Sentences

- **S1** One idea per sentence, under 26 words.
    - ✗ "The import loads the order files, and a file with a bad header is not something the loader can read, so the import skips it: the skip goes to the log (with the file name and the first line) and the run goes on; the number of skipped files is printed last; …"
    - ✓ "The import loads the order files. The loader cannot read a file with a bad header, so the import skips that file. The log records the file name and the first line. The run prints the number of skipped files last."
    - Source: Google, Google TW, Microsoft
- **S2** Name the actor: the stage, the script, the rule, the log, the source, or I. Passive only when no actor exists ("the value is missing").
    - ✗ "A flag beside the order, read from the three checks stage 03 keeps."
    - ✓ "Stage 06 reads the three checks that stage 03 keeps and writes a flag beside the order."
    - Source: Google, GitLab
- **S3** Mechanical verbs for code and data: reads, writes, drops, joins, keeps, counts, prints, returns. Not knows, sees, wants, assumes, tells, asks, needs. A condition takes "requires" or "must".
    - ✗ "The log needs a date for every event."
    - ✓ "The log requires a date for every event."
    - Source: GitLab, Google
- **S4** Present tense for what the build does and what is. What was done once, and when, belongs in a Record (H16).
    - ✗ "The check will be retired." or "The check was retired on 2025-03-14."
    - ✓ "Stage 06 has no check."
    - Source: Google, Microsoft
- **S5** Condition, location or purpose first, then the action or result.
    - ✗ "An order uses the address of the account when it has no shipping address."
    - ✓ "When an order has no shipping address, it uses the address of the account."
    - Source: Google, Microsoft, GitLab
- **S7** A pronoun has a visible antecedent in the same sentence or the one before, with no other noun between; otherwise repeat the noun. No sentence opens with a bare This, It, These or That. A person of unknown gender is "they"; a store, a code, a source or a script is "it".
    - ✗ "It is there for the billing report to filter on."
    - ✓ "The flag is there for the billing report to filter on."
    - Source: Google, Google TW, GitLab
- **S8** Keep "that", "which", "then" and "of" where they mark the structure of a sentence. Comma before "which", none before "that".
    - ✗ "the three checks stage 03 keeps"
    - ✓ "the three checks that stage 03 keeps"
    - Source: Google, Microsoft
- **S9** At most two nouns before the noun they modify; "only" sits next to the word it limits.
    - ✗ "the order status change log file"
    - ✓ "the log file for changes in order status"
    - Source: Google, Microsoft, GitLab
- **S12** No "there is", "there are", "it is … that". Start with the subject.
    - ✗ "There are 20 stores in two regions."
    - ✓ "Of 500 stores, 20 sit in two regions."
    - Source: Google TW, Microsoft, GitLab
- **S14** No contrast tricks ("not X but Y", "it's not X, it's Y", a colon that sets up a reveal), no forced threes, no run of sentences in one shape, no bold lead-in on every point. Vary sentence and paragraph length.
    - ✗ "The flag is not a correction but a label."
    - ✓ "The flag is a label. It changes no amount and no status."
    - Source: mine; Google
- **S16** When a reader could assume an effect, say there is none.
    - ✗ "The flag is a label beside the order."
    - ✓ "The flag is a label beside the order. It changes no amount and no status."
    - Source: mine; Google
- **S17** Each step or rule says what it does and what it settles, in itself.
    - ✗ "3. The groups (ruling 6)."
    - ✓ "3. The groups (ruling 6). The sales report totals by group, so this step assigns every store to one group and writes the group id beside the store."
    - Source: Google TW; mine
- **S18** A sentence that lists two or more things of more than a few words each becomes a list, each item parallel; shorter things stay in the sentence with serial commas.
    - ✗ "Each rule reads one order, compares the shipping address with the address of the account, and writes a flag when the two differ."
    - ✓ a three-item list under "Each rule does three things:"
    - Source: Google TW, Microsoft, GitLab; mine
- **S19** A paragraph holds one topic, states it in the first sentence, and runs three to five sentences. No forced line breaks inside a paragraph.
    - Source: Google, Google TW, Microsoft
- **S20** A fragment is allowed in a table cell and after a run-in label. A sentence in a paragraph has a verb.
    - ✗ "- **Writes:** groups file." in prose
    - ✓ "- **Writes:** `store_groups.csv`, one row per store."
    - Source: Microsoft, Google
- **S22** No figurative language: no metaphor, idiom or figure, project terms included. A figurative term already in use (dead store, bucket, funnel, chain) gets a literal replacement in the project's word list, and the documents change over; the code identifier appears once, in code font, beside the literal term.
    - ✗ "a store that died before the cutoff"
    - ✓ "a store that closed before the cutoff (`inactive` in the status column)"
    - Source: Google, Microsoft

## Words and terms

- **W1** One term per thing, from the project's word list. A thing named two ways in one document is a finding.
    - ✗ "line items" in the log line and "Order lines" in the table below it
    - ✓ "order lines" in both.
    - Source: Google, Google TW, Microsoft, GitLab
- **W3** Define a term at its first use in a document, in italics, in the same sentence. Define it once; never vary or restate it.
    - ✗ "the hold flag" used in step 2 and defined in step 5
    - ✓ "The *hold flag* is a label beside each order that says why billing paused it." at first use
    - Source: Google, Microsoft
- **W4** An abbreviation is spelled out at its first use in a document with the short form in parentheses, then the short form only; one used once is not introduced; the project's word list names the short forms that need no spelling out. Its plural adds s with no apostrophe; no "(s)" plurals; "one or more" takes a plural.
    - ✗ "the DC of its largest store" at first use; "postal code(s)"
    - ✓ "the distribution center (DC) of its largest store", then "DC"; "postal codes"
    - Source: Google, Microsoft, Google TW, GitLab
- **W6** "e.g." and "i.e." only inside parentheses or a table cell, never in running text. No etc., cf., viz. or via anywhere; "vs." only in a table header; "et al." only inside a citation.
    - ✗ "the reporting period, e.g. 2020–2024"
    - ✓ "the reporting period (e.g. 2020–2024)" or "the reporting period, for example 2020–2024"
    - Source: Google, Microsoft, GitLab
- **W7** Words in their primary sense: since is time, because is cause; once is one time; while is time; as is not because. A word is not both a noun and a verb in the same passage.
    - ✗ "once the log is done"; "the load loads the file"
    - ✓ "after the log is done"; "the load step reads the file"
    - Source: Google, GitLab, Microsoft
- **W9** No now, currently, new, recently, latest, soon, still, not yet, at present, as of this writing. A state is stated as is; a number carries its source (R9).
    - ✗ "now 12 joins"
    - ✓ "12 joins (`03_regions.log`)"
    - Source: Google, GitLab; mine
- **W10** No evaluative or stock words: simply, easily, quickly, carefully, properly, robust, clearly, obviously, interestingly, significant as praise, delve, crucial, landscape, leverage, notably, genuinely, unlock, harness, navigate, pivotal, showcase, underscore, nuanced, insights, journey, realm, tapestry, seamless, "it's worth noting", "at the end of the day". Give the number or the fact.
    - ✗ "The two systems agree well."
    - ✓ "The two systems agree on 95% of orders."
    - Source: mine; Google, GitLab
- **W11** The plain word, and no filler: use not utilize, begin not commence, so not consequently, about not approximately, also not in addition, to not in order to, some not a number of, because not due to the fact that; not "note that", "respectively", "at this point in time", "is able to". One strong verb over a weak verb and a noun.
    - ✗ "causes the triggering of the import"
    - ✓ "triggers the import"
    - Source: Google TW, Microsoft, GitLab
- **W12** Keep a, an and the in prose. Keep prepositions where they read best, at the end of a sentence included. No more than two prepositional phrases in a row.
    - ✗ "the ids of the stores of the table of the billing system"
    - ✓ "the billing store ids in the table"
    - Source: Google, Microsoft
- **W14** US spelling (license, color, analyze, neighboring). No non-English words (de facto, ad hoc, per se).
    - Source: Google, Microsoft, GitLab
- **W15** "Data" takes a singular verb.
    - Source: GitLab

## Lists

- **L1** A numbered list for a sequence or a rank; a bulleted list for everything else; never a one-item list.
    - ✗ a bulleted list with one entry under "Writes"
    - ✓ "Writes `orders_stacked.csv`, one row per source row."
    - Source: Google, Google TW, Microsoft, GitLab
- **L2** Every list is introduced by a complete sentence or a run-in label ending in a colon; the items never complete a sentence begun in the introduction.
    - ✗ "Each rule matches orders by: / - joining …"
    - ✓ "Each rule matches orders in one of four ways:"
    - Source: Google, Google TW, GitLab
- **L3** Items are parallel: same part of speech, shape, case and end punctuation, and the first item sets the pattern. An item starts with a capital unless it is a code name; it ends with a period when it contains a verb, with nothing when it is a word, a phrase, a code item or a link.
    - ✗ "- Returns and refunds. / - Cancelling an order. / - 15 gift orders"
    - ✓ "- Returns and refunds. / - Cancellations and edits. / - Gift orders."
    - Source: Google, Google TW, Microsoft, GitLab
- **L5** A rule or step item: bold name, colon, lowercase description, the count last. Bold is reserved for these run-in labels.
    - ✗ "- Returns and refunds — after the cutoff a return joins its order (14)."
    - ✓ "- **Returns and refunds** (ruling 3): after the cutoff, a return joins the order it came from. 14."
    - Source: Google run-in headings; mine
- **L6** No worked example inside a rule list; an example the reader needs goes in a sentence after the list.
    - Source: mine
- **L7** At most two levels of nesting; a third level becomes a table or a section. No item ends in etc., and so on, a comma or a semicolon.
    - Source: Google, GitLab, Microsoft
- **L10** A list longer than seven items is grouped under sub-labels or split, unless its order mirrors the code or a ruling.
    - Source: Microsoft

## Tables

- **T1** A table when each item carries three or more pieces of data, when numbers must line up, or when the items are measure-and-value pairs; a pair list is a table where the format has no description list. Never a table for layout, a one-column list or a single row.
    - Source: Google, Microsoft, GitLab
- **T2** Every table is introduced by a sentence that says what it shows and ends in a colon, with the table directly after. That sentence is the caption; tables carry no numbers.
    - ✗ "- **Counts** (`06_store_groups.log`)."
    - ✓ "The counts, from `06_store_groups.log`:"
    - Source: Google, Google TW, GitLab
- **T3** A header row in sentence case with no end punctuation; a numeric column's header names the unit; numeric columns right-aligned (`---:`), text columns left, one unit and one precision per column.
    - ✗ "Value" over a column mixing counts and shares; `|---|---|`
    - ✓ "Orders" and "Share (%)"; `|---|---:|`
    - Source: Google, Microsoft, GitLab
- **T4** The identifying column first and a description column last; rows in a logical order, else alphabetical; no merged cells; no blank cells. A cell with nothing to show holds an em dash, the one place an em dash is allowed.
    - ✗ "| shipped | 8,310 | |"
    - ✓ "| shipped | 8,310 | — |"
    - Source: Microsoft, GitLab, Google
- **T6** A cell holds a value, a phrase or one sentence; no lists or paragraphs in cells.
    - ✗ a Measure cell "Orders with one refund; orders with two refunds" with Value "18; 57"
    - ✓ two rows
    - Source: Google TW, Microsoft, GitLab
- **T7** Entries are parallel down a column (all nouns, all sentences or all numbers); a footnote under a table only for content no cell can hold.
    - Source: Google TW, Microsoft, GitLab
- **T10** The prose after a table says what the counts show and names the largest items; it repeats no number the table shows unless the sentence needs it.
    - Source: mine; Google TW

## Numbers, dates, units and dashes

- **D1** Zero to nine as words in prose. Numerals for 10 and up, for every number in a table, beside a unit or %, for years, codes and identifiers, and for a small number in a sentence that also holds one of 10 or more. A sentence never starts with a numeral: rewrite it.
    - ✗ "4 groups span two regions."
    - ✓ "Four groups span two regions."
    - Source: Google, Microsoft, GitLab
- **D2** A comma from four digits; none in years, codes, identifiers, page or line numbers.
    - ✗ "4250 orders", "SKU 20,417", "2,019"
    - ✓ "4,250 orders", "SKU 20417", "2019"
    - Source: Google, Microsoft
- **D3** Decimals with a leading zero; one decimal for a share unless two are needed to tell rows apart.
    - ✗ ".4", "2.75%" over "6%"
    - ✓ "0.4", "2.8%" over "6.0%"
    - Source: Google, Microsoft
- **D4** The percent sign attached to the numeral; "percentage points" in words; the word "percent" never.
    - ✗ "2.8 percent", "2.8 %"
    - ✓ "2.8%"
    - Source: Google
- **D5** A rounded number is "about 4,000" or "1.5 million"; no k, M or B. Ordinals as words (first, twelfth). Fractions as decimals or percentages, never 3/4.
    - Source: Microsoft, Google
- **D7** A range takes an en dash with no spaces and both ends in full.
    - ✗ "2010–19", "2010-2019"
    - ✓ "2010–2019"
    - Source: mine
- **D8** A date is written 2025-03-14; a month alone "March 2025"; a decade "the 2010s"; no seasons. A time of day is written as the source prints it, otherwise 24-hour "14:05".
    - ✗ "Mar 14", "3/14/2025", "spring 2025"
    - ✓ "2025-03-14", "March 2025"
    - Source: mine; Google's numeric form
- **D10** A space between a number and its unit (800 px, 120 lines), none before % and none after $; the unit repeated at both ends of a range; an abbreviated unit never pluralized, a spelled unit plural except after 1. Money with the dollar sign, commas and two decimals when cents matter ($12.50, $2,400); a currency code when the currency is not US dollars (CAD 2,400).
    - ✗ "800px", "64 GBs", "40–85 °C"
    - ✓ "800 px", "64 GB", "40 °C to 85 °C"
    - Source: Google, Microsoft
- **D12** Dimensions with × and no spaces (1200×800 px). A negative number takes a hyphen-minus in text and tables (-0.25); the true minus only inside math.
    - Source: mine
- **D14** A formula goes in math notation ($\beta_k$, $y = a + bx$); a variable named in prose is italic or in math; operators upright; no caret outside math.
    - ✗ "beta_k", "x^2 in the text"
    - ✓ "$\beta_k$", "$x^2$"
    - Source: Google
- **D15** A compound modifier before a noun is hyphenated when the reader could misread it (store-level, 64-bit, five-minute); not after an -ly adverb; not after the noun; not a number with an abbreviated unit. No suspended hyphens: both compounds spelled out.
    - ✗ "store level counts", "publicly-available", "500-GB disk", "one- or two-hour"
    - ✓ "store-level counts", "publicly available", "500 GB disk", "one-hour or two-hour"
    - Source: Google, Microsoft
- **D16** Prefixes close up (nonmissing, preprocessing, rerun) except before a capital or a number (non-Google, pre-2015) or where the closed form misreads (re-sign).
    - Source: Google, Microsoft
- **D18** No semicolons: two sentences, or a list. The em dash only as an empty-cell marker; the en dash only in a range; the hyphen everywhere else; no dash is spaced.
    - ✗ "The export must name a region; otherwise, billing rejects the file."
    - ✓ "The export must name a region. Otherwise billing rejects the file."
    - Source: GitLab; mine
- **D19** Prose gives the exact number when the number is the point of the sentence and a rounded one when it is context; a table is always exact.
    - ✗ "the 3,918 orders with two regions are mostly gift orders"
    - ✓ "about a third of the orders with two regions are gift orders; the table has the counts"
    - Source: mine

## Headings and structure

- **H1** One H1, the document's title, in sentence case; the filename may carry a sort prefix (`01_`, `02_`); front matter, where the format has it, holds tags, status and created.
    - Source: mine; GitLab, Google
- **H2** Levels in order, none skipped: H2 for sections, H3 for blocks, H4 for items, nothing deeper.
    - ✗ "## Raw data" followed by "#### Billing export"
    - ✓ "## Raw data", "### Billing", "#### Billing export"
    - Source: Google, GitLab, Microsoft
- **H3** Sentence case; no end punctuation; no bold and no link in a heading; a code item in a heading carries a noun, and the exact filename sits in the Path line below.
    - ✗ "#### rules_store.csv"
    - ✓ "#### The rules_store table"
    - Source: Google, Microsoft, GitLab
- **H4** Headings at one level are parallel. A reference or concept heading is a noun phrase; a task heading is a verb plus a noun. No -ing opener, no "How to", and none of Overview, Introduction, Notes, Misc, Important notes, Limitations.
    - ✗ "## Cleaning orders", "## How to run"
    - ✓ "## Order cleaning", "## Run the build"
    - Source: Google, Microsoft, GitLab
- **H5** Headings are unique within a document, because links target them, and a heading does not repeat the title or its parent's words. A label that recurs in every block (Counts, Path) is a run-in label, not a heading.
    - Source: Google, GitLab
- **H6** At least one sentence under every heading, a grouping heading included; never two headings in a row. A section shorter than three sentences merges into its neighbor or becomes a list item or a table row.
    - ✗ "## Regions" directly followed by "### 03 regions"
    - ✓ one sentence on what the section holds between them
    - Source: Google, Microsoft, Google TW, GitLab
- **H8** The first paragraph names the subject and its boundary: what the document covers, for whom, what it leaves to other documents, with links to the parent and the siblings. It names the subject, never the document.
    - ✗ "This document describes the nightly import."
    - ✓ "The nightly import turns the raw order files into the two tables that billing reads. The [billing run](2_billing_run.md) has its own document."
    - Source: Google TW, GitLab
- **H9** The sentence the reader came for leads the document, the section and the paragraph; history, method and caveats follow it.
    - Source: Google TW, Microsoft, Google
- **H10** A document with more than six top-level sections opens with a Contents list of links to them.
    - Source: Microsoft; mine
- **H11** A stage or script number stays in its heading as an identifier ("### 06 store groups"); no other number marks order in a heading.
    - Source: mine
- **H13** In a Record, a dated entry (decided, progress, ruling) is one bullet that begins with its date, in chronological order. No other kind of document has dated entries (H16).
    - ✗ "- The check was added (sometime in March)."
    - ✓ "- 2025-03-14: the totals check added."
    - Source: mine; GitLab
- **H14** Things appear in the order the reader needs them: a term before the rule that uses it, the rule before the count it produces, the count before the review it leaves.
    - Source: Google TW, Google
- **H15** A reference to another part of the document is a link to its heading or "the following table" and "the preceding table"; never above, below or "the next section".
    - ✗ "the table below"
    - ✓ "the following table" or a link to the Counts heading
    - Source: Google, GitLab
- **H16** Outside a Record, a document states what is. It gives no account of when, how or by whom something was decided, built or changed, in how many rounds, or what it replaced, and carries no dates of decisions, builds or runs; no "decided", "ruled", "added", "rebuilt", "since" or "no longer". A rule is stated as the rule, a parameter as its value, a choice as the choice with its reason. The history lives in the decision log and the Records, reached by the one pointer of R8.
    - ✗ "I decided the cutoff on 2025-03-14 and the tie rule a week later, in three rounds."
    - ✓ "The cutoff is 30 days. A tie goes to the earlier order."
    - ✗ "The check was retired and its rule file deleted."
    - ✓ delete it, or "Stage 06 has no check." when a reader could expect one (S16).
    - Source: mine

## Charts and figures

- **C1** A chart or figure where words would be longer or less clear: a flow with branches, a chain of stages, a distribution over years. Not a list of three things, and never a picture of text, code or a table.
    - Source: Google, GitLab, Google TW
- **C2** Every chart and figure is introduced by a sentence that says what it shows, ending in a colon, directly before it.
    - ✗ "The steps as a chart:"
    - ✓ "The four steps of stage 06, in run order:"
    - Source: Google, GitLab, Google TW
- **C3** A figure is numbered only in a document that refers to figures by number; then every figure in that document carries a line "Figure 3. What it shows." under the image, and the text says "figure 3" in lowercase. Otherwise no numbers.
    - ✗ "the tables behind figures 1 and 2" with unnumbered figures
    - ✓ numbered captions, or "the tables behind the orders and refunds figures"
    - Source: Google
- **C4** Every embedded image carries alt text: one sentence under 155 characters, with a period, that says what the figure shows in the context of the section; no "image of"; no all caps.
    - ✗ `![](01_orders.png)`
    - ✓ `![Orders per month by sales channel, 2020 to 2024.](01_orders.png)`
    - Source: Google, GitLab, Google TW
- **C5** Every fact a picture shows is also in the text or a table next to it, and the sentence after a chart says what to notice: the path, the branch, the largest bar.
    - Source: Google, Microsoft, GitLab, Google TW
- **C7** A step chart in every stage block: one box per numbered step, labels of two to four words in the document's own terms, rectangles only (no diamonds), no counts or conditions in a box, at most three boxes abreast, top to bottom.
    - ✗ `A[Acme price list<br/>2019 edition]`
    - ✓ `PRICES[Price list]`
    - Source: mine; GitLab
- **C8** For a viewer that does not scale charts to the page, a Mermaid chart is under 600 px wide, measured before shipping (`npx --offline @mermaid-js/mermaid-cli -i chart.mmd -o chart.svg`, read the viewBox), because such a viewer draws it at full scale in a narrow column and clips the rest. The header is fixed: `%%{init: {"flowchart": {"nodeSpacing": 20, "rankSpacing": 26}}}%%` then `flowchart TD`; short capital node ids; one arrow per dependency; no styles, colors, classes or links.
    - Source: mine; GitLab
- **C10** One idea per picture: a complex flow splits into an overview chart and one chart per part; a plot with more than five series becomes small multiples or a table.
    - Source: Google TW, GitLab
- **C11** Shape carries meaning, never color alone: one shape per kind of thing, the same size for the same kind, a label on every element, a legend when two kinds of edge appear.
    - Source: GitLab, Microsoft, Google TW
- **C12** A data figure comes from a script and is embedded by path, never hand-edited; the numbers it rests on sit in a table in the document or in a named CSV file; at most one figure per subsection. How a plot looks is the figure script's business, set in the code conventions.
    - Source: mine; Google
- **C13** Text inside a figure is short, in sentence case, with units in the axis title and no abbreviation the document has not introduced. A figure is not wider than the text column and is not scaled up.
    - Source: Google, Microsoft

## Links, citations and callouts

- **R1** A link where the reader may need to go next, once per section per target, at the most useful place; Contents, Reads and Writes lines are exempt. A Related list of bare links at the end of a section only when inline links do not suffice.
    - Source: Google, GitLab
- **R2** A link inside a sentence carries display text that reads as part of the sentence, usually the target's heading in lowercase; a bare file name appears only in a Contents, Reads, Writes or Related list.
    - ✗ "The price list it reads, sheet by sheet: [1a_price_list](1a_price_list.md)."
    - ✓ "It reads the [price list](1a_price_list.md) sheet by sheet."
    - Source: Google, GitLab
- **R3** A link to a section targets the heading (`[text](doc.md#heading)`); a link within the document uses `[text](#heading)`, and the sentence says it stays in the document.
    - Source: Google, GitLab
- **R4** A sentence that exists only to point elsewhere reads "For X, see Y.", with Y a link.
    - ✗ "Read more in [03_regions](03_regions.md)."
    - ✓ "For the order flags, see [the tie rules](03_regions.md#tie-rules)."
    - Source: Google, GitLab
- **R5** Never "here", "this document", "this page", "click", "above", "below", or a URL as link text.
    - Source: Google, Microsoft, GitLab
- **R6** Never a bare URL. Every URL is a link with display text, in Sources, Path and Progress lines too, and no period follows the link directly.
    - ✗ "Review page: https://example.com/review/41"
    - ✓ "Review page: [the open-items page](https://example.com/review/41)"
    - Source: Google, Microsoft
- **R7** A source is cited by author and year with its title: italics for a book or data product, quotation marks for an article or a section; a data source is linked to its data dictionary when one exists.
    - ✗ "the Knuth book"
    - ✓ "Knuth (1997), *The Art of Computer Programming, Volume 1*"
    - Source: Google, Microsoft; mine
- **R8** A document points to the file that records its decisions once, in the first paragraph: a repo plan file in code font, another document as a link. After that, a rule is stated as the rule (H16), with no date, no question or ruling number and no citation per sentence: those numbers index the decision log and the code comments, where a reader checks code against the log; in a document they carry nothing and go stale when a later ruling amends an earlier one. A rule may be named in words (the 30-day rule) when the document refers to it more than once.
    - ✗ "late orders get no review (Q12)", "ruling 4 of 2025-03-14", "late orders get no refund, ruled on 2025-03-20"
    - ✓ "late orders get no refund and no review", "an order with no store takes the store of its account (the account rule)"
    - Source: mine; GitLab
- **R9** A number carries its source: the log, the diagnostics file, or the script that printed it, never a date or a run; a claim about the code names the script; a document asserts nothing that no file supports. Every number and figure in a document comes from the current files; when a file changes, the document's numbers are re-read from it.
    - ✗ "about 3,900 orders sit in another region", "3,918 orders (log of 2025-03-14)"
    - ✓ "3,918 orders sit in another region (`orders_regions.csv` against `orders.csv`)"
    - Source: GitLab; mine
- **R10** Paraphrase and link; a quotation is short, in quotation marks, with its source; no passage is copied from a source.
    - Source: Google, GitLab
- **R11** A callout only for information outside the flow: a note for an aside the reader may skip, a warning for an action that loses data or cannot be undone. Never for a prerequisite, a result, a step or a cross-reference; never two in a row; the text stands without it. A blockquote only for a quotation.
    - Source: Google, GitLab, Microsoft

## Formatting

- **F1** Bold only for a run-in label (Path, Reads, a rule name); never for emphasis, a keyword or a term.
    - ✗ "The flag **changes no amount**."
    - ✓ "The flag changes no amount."
    - Source: Google, GitLab; mine
- **F2** Italics for a term at its definition, a word named as a word, a variable in prose, and the title of a book or data product. Never for emphasis.
    - ✗ "the amount is *never* changed"
    - ✓ "the flag changes no amount"
    - Source: Google, Microsoft, GitLab
- **F3** Code font for anything a machine reads or prints: file names, paths, columns, variables, flags, commands, values, function and script names, identifiers in a rules column. A code item takes a noun after it, is never inflected or made possessive, and never sits in quotation marks.
    - ✗ "orders_clean's rows", "set it to \"true\""
    - ✓ "the rows of `orders_clean.csv`", "set it to `true`"
    - Source: Google, GitLab
- **F5** Straight double quotation marks; single only inside a quotation. A period or comma sits inside the closing mark when the quotation is prose and outside when the quoted thing is a value.
    - Source: Google, Microsoft, GitLab
- **F6** A file type is named by its format (a CSV file, a Parquet file), not by its extension, unless the extension itself is the point; the word "file" or "table" follows a filename in prose.
    - ✗ "a .csv", "reads orders_clean.csv"
    - ✓ "a CSV file", "reads the `orders_clean.csv` file"
    - Source: Google
- **F7** Punctuation takes the surrounding font: the period after a code item is plain, the colon of a run-in label is bold only when it sits inside the label. No underlining, color, all caps, emoji or HTML in a document; a keyboard key, rarely, in code font (`Control+C`).
    - Source: Microsoft, Google, GitLab

## Reports

A report describes a change that is not built: what the build does today, what it will do after, and the decisions the change asks of me. The rules of the other sections hold, with the one exception P1 names. These rules exist because a report can pass a scan for semicolons and banned words and still be unreadable without the code open.

- **P1** Each change is stated as before and after: what the step does today, what it will do after the change, why, and what the change affects in later steps. Present tense for today, "will" for after; "today" and "after the change" mark the two states. P1 overrides S4, W9 and H16 for those words only; V7 holds.
    - ✗ "Its two reads and its stack become one read."
    - ✓ "Today stage 02 loads the orders from two exports and appends them into one table. After the change it will load one export, and the append step is deleted."
    - Source: mine
- **P2** An action is a verb with its actor and its object, never a noun that stands for the action.
    - ✗ "the read", "the stack", "the key", "the string rules meet strings they were not drafted on"
    - ✓ "stage 02 loads the file", "stage 02 appends the two files", "stage 02 builds the order id", "the rules were written against the legacy spellings, and some will match nothing"
    - Source: mine; S2, S22
- **P3** The plain description first. A code name (a file, a column, a constant, a function) follows in parentheses, once, and only where the reader must find the thing in the code. A sentence never has a code name as its only subject.
    - ✗ "`BILL_ADDR`, `ship_addr` and `ship_addr_fix` give way to one address."
    - ✓ "The legacy system records two addresses for each order, the buyer's and the recipient's (`BILL_ADDR`, `ship_addr`). The new feed records one."
    - Source: mine; F3
- **P4** The first section stands alone: it gives the finding, the size of the work and the decision asked for, and it uses no term that a later section defines. A project term (a stage, the second pass, a store group) is defined at its first use in the report even when a linked document defines it (W3).
    - Source: mine; H9
- **P5** A decision states the question, each option with what it costs, and the recommendation with its reason, in full sentences, then an Answer line.
    - ✗ "Keep `region_id` and `region_name` from the legacy file by order number, or drop them."
    - ✓ "Option A: stage 02 copies the region id and the region name from the legacy file, matched on the order number. The build keeps one legacy file as an input. Option B: …"
    - Source: mine

## The check

Before drafting, read this file in full, not a summary of it. After drafting, check the document in two passes, in this order:

1. **The reading test.** A reader with no access to the code or the conversation reads the document. The reader lists every term the document does not define and every sentence the reader cannot restate in plain words. When Claude drafts, a subagent in a fresh context is that reader, given only the document and this page. Fix every item on the list.
2. **The rules.** Go through the document sentence by sentence against this page, the reader, W3, S2, S17 and S22 first. A search for semicolons, banned words and long sentences comes last and is not the check.

List the fixes in the message that delivers the document, not in the document.
