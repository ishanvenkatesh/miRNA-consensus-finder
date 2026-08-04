#calculates scores from normalized functions

CONTEXT_WEIGHT <- 0.7
PCT_WEIGHT <- 0.3

score_targetscan <- function(df){
  
  df <- df %>%
    mutate(
      targetscan_score =
        CONTEXT_WEIGHT * weighted_context_norm +
        PCT_WEIGHT * aggregate_pct_norm
    )
  
  return(df)
  
}


test_df <- data.frame(
  weighted_context_norm = c(1.0, 0.5, 0.0),
  aggregate_pct_norm = c(0.9, 0.8, 0.2)
)

score_targetscan(test_df)
