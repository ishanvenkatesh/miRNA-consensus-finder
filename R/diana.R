library(readr)
library(dplyr)
library(stringr)

#----------------------------
# Load DIANA microT data
#----------------------------

diana_data <- read_tsv(
  "data/interactions_human.microT.mirbase.txt",
  show_col_types = FALSE
)

#----------------------------
# Load NCBI Gene Info
#----------------------------

gene_info <- read_tsv(
  "data/Homo_sapiens.gene_info",
  show_col_types = FALSE
)

#----------------------------
# Build lookup table
#----------------------------

gene_lookup <- gene_info %>%
  mutate(
    ensembl_gene_id = str_extract(dbXrefs, "ENSG[0-9]+")
  ) %>%
  filter(!is.na(ensembl_gene_id)) %>%
  filter(type_of_gene == "protein-coding") %>%
  distinct(Symbol, .keep_all = TRUE) %>%
  select(Symbol, ensembl_gene_id)

#----------------------------
# Utility
#----------------------------

diana_columns <- function() {
  names(diana_data)
}

get_ensembl_id <- function(gene){
  
  gene <- toupper(gene)
  
  gene_lookup %>%
    filter(Symbol == gene) %>%
    pull(ensembl_gene_id) %>%
    first()
  
}

get_diana <- function(gene){
  
  ensembl_id <- get_ensembl_id(gene)
  
  if (is.na(ensembl_id)) {
    warning("Gene not found.")
    return(tibble())
  }
  
  diana_data %>%
    filter(ensembl_gene_id == ensembl_id)
  
}