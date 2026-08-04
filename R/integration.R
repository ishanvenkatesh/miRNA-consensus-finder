library(dplyr)

combine_predictions <- function(targetscan_df, diana_df) {
  
  targetscan_small <- targetscan_df %>%
    select(
      mirna = representative_mirna,
      targetscan_score
    )
  
  diana_small <- diana_df %>%
    select(
      mirna,
      diana_score
    )
  
  inner_join(
    targetscan_small,
    diana_small,
    by = "mirna"
  ) %>%
    mutate(
      consensus_score = (targetscan_score + diana_score) / 2
    ) %>%
    arrange(desc(consensus_score))
}