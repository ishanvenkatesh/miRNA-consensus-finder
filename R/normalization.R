#Contains normalization functions

library(dplyr)

#Min max normalization function
normalize_minmax <- function(x, higher_is_better = TRUE){
  
  # Handle all missing values
  if(all(is.na(x))){
    return(rep(NA_real_, length(x)))
  }
  
  # Prevent division by zero
  if(min(x, na.rm = TRUE) == max(x, na.rm = TRUE)){
    return(rep(1, length(x)))
  }
  
  # Standard min-max normalization
  if(higher_is_better){
    
    normalized <-
      (x - min(x, na.rm = TRUE)) /
      (max(x, na.rm = TRUE) - min(x, na.rm = TRUE))
    
  } else {
    
    normalized <-
      (max(x, na.rm = TRUE) - x) /
      (max(x, na.rm = TRUE) - min(x, na.rm = TRUE))
    
  }
  
  return(normalized)
  
}

#Normalize targetscan data using min max 

normalize_targetscan <- function(df){
  
  df <- df %>%
    mutate(
      weighted_context_norm = normalize_minmax(
        weighted_context,
        higher_is_better = FALSE
      ),
      
      aggregate_pct_norm = aggregate_pct
    )
  
  return(df)
  
}


