---
paths:
  - "**/*.R"
---

# R Code Standards

The repo's own configuration and style guide win wherever they differ from this file. Folder names follow
the research layout: `3edited/` for processed data, `4analysis/` for tables and figures. In any other repo,
use its own folders.

---

## 1. Reproducibility

- `set.seed()` called ONCE at top (YYYYMMDD format)
- All packages loaded at top via `library()` (not `require()`)
- All paths relative to repository root
- `dir.create(..., recursive = TRUE)` for output directories

## 2. Function Design

- `snake_case` naming, verb-noun pattern
- Roxygen-style documentation
- Default parameters, no magic numbers
- Named return values (lists or tibbles)

## 3. Domain Correctness

- Verify estimator implementations match the formulas in the paper or spec
- Check known package bugs (document below in Common Pitfalls)

## 4. Visual Identity

```r
# --- Example palette: replace with the project's own ---
primary_blue  <- "#0072b2"
primary_gold  <- "#e69f00"
accent_gray   <- "#525252"
positive_green <- "#15803d"
negative_red  <- "#b91c1c"
```

### Custom Theme
```r
theme_custom <- function(base_size = 14) {
  theme_minimal(base_size = base_size) +
    theme(
      plot.title = element_text(face = "bold", color = primary_blue),
      legend.position = "bottom"
    )
}
```

### Figure Dimensions
```r
ggsave(file.path("4analysis", "Figures", "plot_name.pdf"), width = 12, height = 5)
```

## 5. RDS Data Pattern

**Heavy computations saved as RDS for downstream analyses.**

```r
saveRDS(result, file.path("3edited", "descriptive_name.rds"))
```

## 6. Common Pitfalls

| Pitfall | Impact | Prevention |
|---------|--------|------------|
| Missing explicit dimensions | Inconsistent figure sizes | Always specify width/height in ggsave() |
| Hardcoded paths | Breaks on other machines | Use relative paths |

## 7. Line Length & Mathematical Exceptions

**Standard:** Keep lines <= 100 characters.

**Exception: Mathematical Formulas** -- lines may exceed 100 chars **if and only if:**

1. Breaking the line would harm readability of the math (influence functions, matrix ops, finite-difference approximations, formula implementations matching paper equations)
2. An inline comment explains the mathematical operation:
   ```r
   # Sieve projection: inner product of residuals onto basis functions P_k
   alpha_k <- sum(r_i * basis[, k]) / sum(basis[, k]^2)
   ```
3. The line is in a numerically intensive section (simulation loops, estimation routines, inference calculations)


## 8. Code Quality Checklist

```
[ ] Packages at top via library()
[ ] set.seed() once at top
[ ] All paths relative
[ ] Functions documented (Roxygen)
[ ] Figures: explicit dimensions, saved to 4analysis/Figures/
[ ] RDS: every computed object saved
[ ] Comments explain WHY not WHAT
```

## 9. Cross-Language Pitfalls (Stata → R)

| Stata | R | Trap |
|-------|---|------|
| `reg y x, cluster(id)` | `feols(y ~ x, cluster = ~id)` | Stata clusters df-adjust differently from some R packages |
| `areg y x, absorb(id)` | `feols(y ~ x \| id)` | Check demeaning method matches |
| `probit` for PS | `glm(family=binomial(link="probit"))` | R default logit != Stata default in some commands |
| `bootstrap, reps(999)` | Depends on method | Match seed, reps, and bootstrap type exactly |
