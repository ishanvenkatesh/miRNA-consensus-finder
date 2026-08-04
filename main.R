source("R/targetscan.R")
source("R/normalization.R")

pten <- get_targetscan("PTEN")

pten_norm <- normalize_targetscan(pten)

View(pten_norm)
