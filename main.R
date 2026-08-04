source("R/targetscan.R")
source("R/diana.R")
source("R/normalization.R")
source("R/scoring.R")
source("R/integration.R")

#--------------------------
# TargetScan
#--------------------------

pten_targetscan <- get_targetscan("PTEN")
pten_targetscan <- normalize_targetscan(pten_targetscan)
pten_targetscan <- score_targetscan(pten_targetscan)

#--------------------------
# DIANA
#--------------------------

pten_diana <- get_diana("PTEN")
pten_diana <- score_diana(pten_diana)

View(pten_targetscan)
View(pten_diana)


combined <- combine_predictions(
  pten_targetscan,
  pten_diana
)

View(combined)