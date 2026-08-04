#calculates scores from normalized functions

CONTEXT_WEIGHT <- 0.7
PCT_WEIGHT <- 0.3

score_targetscan <- function(df){
  
  df <- df %>%
    mutate(
      targetscan_score =
        CONTEXT_WEIGHT * weighted_context_norm +
        PCT_WEIGHT * aggregate_pct_norm
    ) %>%
    dplyr::arrange(desc(targetscan_score))
  
  return(df)
  
}

score_diana <- function(df){
  
  df %>%
    mutate(
      diana_score = interaction_score
    ) %>%
    dplyr::arrange(desc(diana_score))
  
}