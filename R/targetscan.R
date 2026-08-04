library(dplyr)
library(readr)

#Load TargetScan Summary Counts

targetscan_data <- read_tsv(
  "data/Summary_Counts.default_predictions.txt",
  show_col_types = FALSE
)

#Return all TargetScan predictions for one gene

get_targetscan <- function(gene) {
  gene <- toupper(gene)
  
  df <- targetscan_data %>%
    filter(`Gene Symbol` == gene) %>%
    select(
      `Gene Symbol`,
      `miRNA family`,
      `Representative miRNA`,
      `Cumulative weighted context++ score`,
      `Aggregate PCT`,
      `Total context++ score`,
      `Total num conserved sites`,
      `Number of conserved 8mer sites`,
      `Number of conserved 7mer-m8 sites`,
      `Number of conserved 7mer-1a sites`
    ) %>%
    rename(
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
          
  return(df)
}

#Display available columns

targetscan_columns <- function(){
  names(targetscan_data)
}

