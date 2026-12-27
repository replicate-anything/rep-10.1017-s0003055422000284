# Preventing Rebel Resurgence after Civil War (Blair et al., APSR 2022)

Folder-backed replication study for [replicateEverything](https://github.com/replicate-anything/replicateEverything).

- **Paper:** [10.1017/S0003055422000284](https://doi.org/10.1017/S0003055422000284)
- **Data:** [Harvard Dataverse 10.7910/DVN/OXSQMU](https://doi.org/10.7910/DVN/OXSQMU) — Pattern B surgical file `14058927` → `outputs/data.dta` (not committed; not a full archive)
- **Engines:** `engine: dataverse` (access) + Stata 17+ (tables)

## Run

From this study folder. Display uses baked files in `outputs/` (for example `outputs/tab_1.html`). First live run may download `data-1.tab` from Dataverse.

```r
library(replicateEverything)
run_replication("local", "tab_1", format = TRUE)
```

Set `STATA` to your Stata executable if needed.

## Pipeline

| Step | Engine | Output |
|------|--------|--------|
| `access_data` | dataverse | `outputs/data.dta` |
| `tab_1` | Stata | `outputs/tab_1.html` |

## Fresh clone / bake

Full chain (fetch + Table 1) when `outputs/data.dta` is absent:

```r
run_replication("local", "tab_1", given = "nothing", language = "stata", format = TRUE, install_deps = TRUE)
build_study_outputs(".", install_deps = TRUE)
```

Maintainer monorepo options (`registry_root`, `study_folders_root`) are only needed when resolving this study from outside the folder.

## Scope

Table 1 is wired. Additional main-text tables from the author `analysis.do` can be added as `tab_N` steps.
