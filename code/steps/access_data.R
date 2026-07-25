# Surgical Dataverse fetch → outputs/data.dta
# File id 14058927 (native Stata behind data-1.tab); package helper only.

make_access_data <- function() {
  replicateEverything::fetch_dataverse_file(
    file_id = "14058927",
    path = "outputs/data.dta",
    original = TRUE,
    server = "dataverse.harvard.edu"
  )
}
