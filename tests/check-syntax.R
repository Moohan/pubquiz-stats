# Check report syntax without executing chunks or importing quiz data.
scripts <- list.files("code", pattern = "[.]R$", full.names = TRUE, recursive = TRUE)
for (path in scripts) {
  parse(file = path, keep.source = FALSE)
}

report <- "quizstats.Rmd"
lines <- readLines(report, warn = FALSE)
start <- NA_integer_
checked <- 0L
for (i in seq_along(lines)) {
  if (is.na(start) && grepl("^\\s*```\\{r([ ,}]|$)", lines[[i]], perl = TRUE)) {
    start <- i
  } else if (!is.na(start) && grepl("^\\s*```\\s*$", lines[[i]], perl = TRUE)) {
    chunk <- if (i > start + 1L) lines[seq.int(start + 1L, i - 1L)] else character()
    tryCatch(
      parse(text = chunk, keep.source = FALSE),
      error = function(e) {
        stop(sprintf("%s, R chunk at line %d: %s", report, start, conditionMessage(e)),
             call. = FALSE)
      }
    )
    checked <- checked + 1L
    start <- NA_integer_
  }
}

if (!is.na(start)) {
  stop(sprintf("%s: unclosed R chunk at line %d", report, start), call. = FALSE)
}
if (!checked) {
  stop(sprintf("%s: no R chunks found", report), call. = FALSE)
}
message(sprintf("Parsed %d scripts and %d report chunks. No code was run.", length(scripts), checked))
