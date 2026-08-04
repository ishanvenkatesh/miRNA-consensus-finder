source("R/targetscan.R")
source("R/normalization.R")
source("R/scoring.R")

pten <- get_targetscan("PTEN")

pten_norm <- normalize_targetscan(pten)

pten <- score_targetscan(pten_norm)

View(pten)

