---
paths:
  - "**/*.py"
---

# Python Code Standards

**Standard:** Senior Data Engineer + PhD researcher quality

The repo's own configuration and style guide win wherever they differ from this file. These rules apply to
code that you write or edit; untouched code is not retrofitted. Sections 5 and 6 come from a review of my
habits against the Google Python Style Guide, with the exceptions that each rule names. Folder names follow
the research layout: `1data/` for raw data, `3edited/` for processed data, `4analysis/` for tables and
figures. In any other repo, use its own folders.

---

## 1. Reproducibility

- `random.seed()` and `np.random.seed()` called ONCE at top (YYYYMMDD format)
- All imports at top of file, grouped: stdlib → third-party → local
- All paths relative to repository root
- `os.makedirs(..., exist_ok=True)` for output directories
- Script runs cleanly from the repository root on a fresh clone

## 2. Style

- `snake_case` for functions/variables, `PascalCase` for classes
- Type hints on function signatures, unless the repo does without them; then the docstrings carry the types (§5)
- Docstrings (Google style) on every function (§5)
- f-strings for string formatting (not `.format()` or `%`)
- Lines <= 88 characters, comments and strings included, no exceptions

## 3. Data Analysis (pandas)

- Method chaining preferred over intermediate variables
- Use `.pipe()` for custom transformations in chains
- **Never** use `inplace=True` — always reassign
- Processed data → `3edited/`
- Output tables/figures → `4analysis/`

```python
orders = (
    pd.read_csv("1data/raw_orders.csv")
    .rename(columns=str.lower)
    .query("year >= 2015")
    .assign(log_amount=lambda v: np.log(v["amount"]))
    .pipe(add_custom_vars)
)
orders.to_csv("3edited/orders_clean.csv", index=False)
```

## 4. Figure Standards

- matplotlib/seaborn with consistent project palette
- `plt.savefig()` with explicit dpi and figsize
- Save to `4analysis/Figures/`
- Always close figures after saving (`plt.close()`)

```python
fig, ax = plt.subplots(figsize=(12, 5))
# ... plot code ...
fig.savefig("4analysis/Figures/plot_name.pdf", dpi=300, bbox_inches="tight")
plt.close(fig)
```

## 5. Legibility

How the code reads.

### Layout

- 88 characters per line, comments and strings included (the formatter wraps code; wrap comments and long
  f-strings by hand).
- Lists of column names, codes or file paths go in a named constant near the top of the file, not inline in a call.

### Naming

- No single-letter names. Allowed exceptions only: `i`, `j`, `k` as loop counters; `v` for the element in a loop or
  one-line lambda; `f` for a file handle in `with open(...) as f`; and notation that matches a cited algorithm
  or formula (e.g. `n` and `k` in a binomial coefficient), with the source named in a comment or docstring.
- Never `l`, `O` or `I` as names (they read as digits).
- A DataFrame is named for what it holds: `orders_raw`, `stores_raw`, `refunds`, not `o`, `s`, `r`, `df1`. A name
  means one thing across all stages.
- `lower_snake` for variables and functions, `UPPER_SNAKE` for module-level constants. Abbreviations only if
  established in the project (`sku`, `dc`, `qty`) or in the source data's own variable names.
- Shared primitives (a `helpers.py`) hold nothing domain-specific.

### Imports

- Import modules, not names: `import helpers`, then `helpers.check_key(...)`, `helpers.OUTPUT_DIR`. Same for the standard
  library (`import itertools`, then `itertools.combinations`). `import numpy as np` and `import pandas as pd` stay.
- Order: standard library, third party, local, one blank line between groups (Ruff's `I` sorts within groups).
- Follow the repo on `main()` and the `if __name__ == "__main__":` guard. Do not add or remove one in a file
  that the task does not otherwise restructure.

### Loops, comprehensions, lambdas

- Iterate directly: `for item in items`, `enumerate`, `zip(..., strict=True)` (Python 3.10 and later). No
  `range(len(items))`.
- A comprehension has one `for`, at most one `if`, and each part fits on one line. Anything more is a loop.
- Build a list with a comprehension, not `append` in a loop, when the loop does nothing else.
- No lambda bound to a name: `key = lambda s: ...` becomes `def key(s): ...`. A one-line lambda passed inline
  (`.assign`, `.map`, `.agg`, `sorted(key=...)`) is fine.
- DataFrames: whole-column pandas or numpy operations, `merge` and `groupby` by default. Row-wise
  `.apply(..., axis=1)`, `iterrows` and `itertuples` only with a comment saying why the operation can't be
  vectorized (e.g. a string-distance loop over candidate pairs).

### Comments

- Say why, or where a choice comes from (a decision record, the code it replaces, a source page), not what the
  line does.
- A trailing comment is fine if the line still fits in 88 characters; otherwise it goes on its own line(s) above the
  code. Two spaces before `#`.
- No commented-out code.

### Docstrings

- Every module keeps the header its repo requires (for a pipeline script: what it reads and what it writes).
- Every function, local helpers included, gets a Google docstring: a one-line summary, a blank line, then
  - `Args:` every argument, with its type in words (where the repo has no type hints, this is the only place
    types are written) and what it means;
  - `Returns:` the type and shape; name each part of a returned tuple;
  - `Raises:` only for an `assert` or error a caller is expected to trip.

```python
def total_orders(orders, by, min_orders=1):
    """Total the order amounts within each group.

    Args:
        orders: DataFrame with one row per order and an `amount` column.
        by: List of column names that define a group.
        min_orders: Int; a group with fewer orders is dropped.

    Returns:
        Tuple (totals, dropped): `totals` is a DataFrame with one row per
        group and the columns `orders` and `amount`; `dropped` is the number
        of groups below `min_orders`.
    """
```

## 6. Tooling: Ruff

- Run the repo's own formatter and linter on each file you edit, and fix every new finding in the lines you
  wrote. The rest of this section applies where a repo has none.
- Do not add a Ruff config to such a repo, and do not download or install Ruff there, without asking. Until
  then, write new code to the settings below by hand.
- Where Ruff is set up, it formats and lints with these settings, shown as a `ruff.toml` file:

```toml
line-length = 88

[lint]
select = ["E", "F", "W", "I", "B", "D"]

[lint.pydocstyle]
convention = "google"
```

- Ruff is a tool, never imported and never a runtime dependency. Run it from the project's dev group when it is
  installed there (`uv run --project <dir> ruff`), or from the machine's own install.
- Before finishing an edit, run `ruff format` and `ruff check` on a file you created. In an existing file that
  was never formatted, format only the lines you wrote (`ruff format --range`). `# noqa` only for E402 on an
  import that must follow `sys.path.insert`.
- Formatting a whole existing file takes two commits: (1) `ruff format` on the file and nothing else, then re-run
  the script and confirm its outputs are unchanged; (2) the real edit. Propose the first commit; do not make it
  unasked.
- Anchor an exact-text edit on the file as it reads after formatting. A file written and then formatted no
  longer matches the text that was written.
- Ruff cannot check single-letter names beyond `l`, `O`, `I`, or whether a docstring says the right thing (D417
  does catch an `Args:` section that omits a parameter). The rest depends on reading §5.

## 7. Common Pitfalls

| Pitfall | Impact | Prevention |
|---------|--------|------------|
| `SettingWithCopyWarning` | Silent incorrect assignment | Use `.loc[]` or `.assign()` |
| Implicit dtype conversion | Wrong calculations | Explicit `.astype()` after loads |
| `os.path` vs `pathlib` inconsistency | Breaks cross-platform | Pick one per project, prefer `pathlib` |
| Missing `random.seed()` | Non-reproducible results | Set at top of script |
| `inplace=True` | Hidden mutation, breaks chaining | Always reassign |
| `zip` over lists of unequal length | Silently drops the extras | `zip(..., strict=True)` |
| `if row:` on a variable that holds a Series or `None` | `ValueError`: the truth value of a Series is ambiguous | Test with `is not None` |
| `DataFrame.at[]` assignment across dtypes | `LossySetitemError` | Build the row as a dict, then assign |
| `pyreadstat.write_dta(version=...)` | Wrong file format | `version` is a Stata release from 8 to 15; 15 is the default |
| `pyreadstat.read_dta` encoding error | The file does not load | Use `pd.read_stata()` |

## 8. Code Quality Checklist

```
[ ] Imports at top, grouped (stdlib → third-party → local); modules imported, not names
[ ] random.seed() / np.random.seed() at top
[ ] All paths relative to repo root
[ ] Functions have docstrings with Args/Returns (and type hints unless the repo does without them)
[ ] No single-letter names outside the §5 exceptions; no lambda bound to a name; no range(len(...))
[ ] The repo's formatter and linter, where it has them, are clean on the lines you wrote
[ ] Figures: explicit size/dpi, saved to 4analysis/Figures/
[ ] Processed data saved to 3edited/
[ ] No inplace=True
[ ] Comments explain WHY not WHAT
```
