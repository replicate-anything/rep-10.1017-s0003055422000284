# Data source (not stored in git)

Pattern B surgical fetch: the `access_data` step downloads **one** Dataverse
file into `outputs/data.dta` (gitignored). No full-dataset zip.

| Field | Value |
|-------|-------|
| Paper DOI | [10.1017/S0003055422000284](https://doi.org/10.1017/S0003055422000284) |
| Dataverse DOI | [10.7910/DVN/OXSQMU](https://doi.org/10.7910/DVN/OXSQMU) |
| File id | `14058927` (listed as `data-1.tab`; native Stata) |
| Direct URL | https://dataverse.harvard.edu/api/access/datafile/14058927?format=original |
| Local output | `outputs/data.dta` |

Uses `replicateEverything::fetch_dataverse_file()` / `engine: dataverse`.
First live run needs network. Re-run `access_data` or
`run_replication(doi, "tab_1", given = "nothing")` on a fresh clone.
