# Selected code snippets from the full pipeline (not the complete program)
# Author: Pia Selke — see LICENSE. Shared for portfolio review; please do not reuse without permission.

# --- Pass-quality buckets and setter decision summary ---
collapse_passcat <- function(x) {
  case_when(
    x == "#" ~ "3Pass",
    x %in% c("+", "T") ~ "2Pass",
    x %in% c("!", "O", "/", "-") ~ "1Pass",
    x == "A" ~ "A",
    x == "SE" ~ "SE",
    TRUE ~ NA_character_
  )
}

collapse_pushcat <- function(x) {
  case_when(
    x == "4" ~ "Push4",
    x == "2" ~ "Push2",
    TRUE ~ NA_character_
  )
}

# --- Build decision dataset ---

build_decision_summary <- function(decision_base) {
  
  pass_summary <- decision_base %>%
    filter(!is.na(PassCat)) %>%
    group_by(Rot, Category = PassCat, SetType) %>%
    summarise(
      Att = n(),
      Wins = sum(Win, na.rm = TRUE),
      Errors = sum(Error, na.rm = TRUE),
      .groups = "drop"
    )
  
  push_summary <- decision_base %>%
    filter(!is.na(PushCat)) %>%
    group_by(Rot, Category = PushCat, SetType) %>%
    summarise(
      Att = n(),
      Wins = sum(Win, na.rm = TRUE),
      Errors = sum(Error, na.rm = TRUE),
      .groups = "drop"
    )
  
  bind_rows(pass_summary, push_summary) %>%
    mutate(
      SO_pct = ifelse(Att > 0, Wins / Att, NA_real_),
      Err_pct = ifelse(Att > 0, Errors / Att, NA_real_),
      EPV = ifelse(Att > 0, (Wins - Errors) / Att, NA_real_),
      Category = factor(Category, levels = c("3Pass", "2Pass", "1Pass", "Push4", "Push2"))
    ) %>%
    arrange(Rot, Category)
}

build_heatmap_data <- function(decision_base, min_att = 3) {
