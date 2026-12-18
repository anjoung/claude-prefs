---
paths:
  - "**/*.py"
---

# Python conventions

The repo's own configuration and style guide win wherever they differ from this file. These rules
apply to code that you write or edit. Do not restyle code that the task does not touch.

## Layout and tools

- Run the repo's own formatter and linter on each file you edit, and fix each new finding in the
  lines you wrote.
- Where a repo has none, write new code to these Ruff settings: 88 characters, rules `E F W I B D`,
  Google docstring convention. Use `ruff format` on new files. In an existing file, format only the
  lines you wrote (`ruff format --range`).
- When a whole file needs formatting, propose it as a separate commit. Do not mix it with a real
  edit.
- Anchor an exact-text edit on the file as it reads after formatting.
- Wrap comments and long f-strings by hand. The formatter does not.

## Naming

- `snake_case` for functions and variables, `PascalCase` for classes, `UPPER_SNAKE` for module
  constants.
- No single-letter names. The exceptions are `i`, `j`, `k` as loop counters, `f` for a file handle,
  `v` in a one-line lambda or comprehension, and notation from a cited algorithm. Never `l`, `O` or
  `I`.
- Name a DataFrame for what it holds: `orders_raw` and `stores`, not `df1` and `d`. One name means one
  thing across the whole project.
- Lists of columns, codes or paths go in a named constant, not inline in a call.

## Imports

- Order: standard library, third party, local, with a blank line between groups.
- Import modules, not names: `import itertools`, then `itertools.combinations`.

## Functions

- Every public function has a Google docstring: a one-line summary, then `Args:` and `Returns:`.
  Name each part of a returned tuple. Use `Raises:` for an error that a caller can handle.
- Type hints on function signatures, unless the repo does without them.

```python
def clean_names(values, drop_suffixes=False):
    """Standardize a column of store names.

    Args:
        values: Series of raw strings.
        drop_suffixes: If True, remove legal suffixes such as "Inc".

    Returns:
        Series aligned to `values`, uppercase, with single spaces.
    """
```

## Loops, comprehensions and lambdas

- Iterate directly, or with `enumerate` or `zip(..., strict=True)`. No `range(len(items))`.
- A comprehension has one `for` and at most one `if`. Anything longer is a loop.
- Never bind a lambda to a name. Write a function.

## Data work in pandas

- Prefer method chains with `.assign`, `.query` and `.pipe`. Never use `inplace=True`.
- Use whole-column operations, `merge` and `groupby`. Row-wise `apply`, `iterrows` and `itertuples`
  need a comment that says why the step cannot be vectorized.
- Set types explicitly after a load. Use `.loc` or `.assign` to avoid `SettingWithCopyWarning`.
- Test a row from `df.loc[idx]` with `is not None`. A Series has no truth value.
- Set the random seed once, at the top of the script.

## Files and figures

- Paths are relative to the repo root and use `pathlib`. No absolute paths.
- Give each figure an explicit size and dpi, save it, then close it with `plt.close(fig)`.
- In `pyreadstat.write_dta`, `version` takes a Stata release from 8 to 15, and 15 is the default.
  When `read_dta` fails on encoding, use `pd.read_stata`.

## Comments

- Say why, or where a choice comes from. Do not restate the code.
- No commented-out code.
