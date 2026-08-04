library(readr)
library(dplyr)

# Load TargetScan predictions
targetscan_data <- read_tsv(
  "data/Summary_Counts.default_predictions.txt",
  show_col_types = FALSE
)

targetscan_columns <- function() {
  names(targetscan_data)
}

get_targetscan <- function(gene) {
  
  gene <- toupper(gene)
  
  targetscan_data %>%
    filter(
      `Gene Symbol` == gene,
      `Species ID` == 9606
    ) %>%
    transmute(
      gene = `Gene Symbol`,
      mirna_family = `miRNA family`,
      representative_mirna = `Representative miRNA`,
      weighted_context = `Cumulative weighted context++ score`,
      aggregate_pct = `Aggregate PCT`,
      total_context = `Total context++ score`,
      conserved_sites = `Total num conserved sites`,
      conserved_8mer = `Number of conserved 8mer sites`,
      conserved_7mer_m8 = `Number of conserved 7mer-m8 sites`,
      conserved_7mer_1a = `Number of conserved 7mer-1a sites`
    )
  
}