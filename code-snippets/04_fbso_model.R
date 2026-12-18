# Selected code snippets from the full pipeline (not the complete program)
# Author: Pia Selke — see LICENSE. Shared for portfolio review; please do not reuse without permission.

# --- First-ball sideout outcome definitions ---
    
    Receiver = factor(Receiver),
    
    # FIRST create PassCat
    PassCat = collapse_passcat(RecRating),
    
    # THEN convert it to numeric pass score
    PassScore = case_when(
      PassCat == "3Pass" ~ 3,
      PassCat == "2Pass" ~ 2,
      PassCat == "1Pass" ~ 1,
      TRUE ~ NA_real_
    ),
    
    Kill = ifelse(HitOutcome == "*", 1, 0),
    
    FBSOWin = ifelse(
      HitOutcome %in% c("*", "+"),
      1, 0
    ),
    
    Error = ifelse(
      HitOutcome %in% c("/", "//", "-"),
      1, 0
    ),
    
    PassCat = factor(
      PassCat,
      levels = c("1Pass", "2Pass", "3Pass")
    ),
    
    Rot = factor(Rot),
    Setter = factor(Setter),
    SetType = factor(SetType),
    Hitter = factor(Hitter),
    HitterPosition = factor(HitterPosition),
    ServeType = factor(ServeType),
    
    PushCat = case_when(
      `2/4` == "2" ~ "Push2",
      `2/4` == "4" ~ "Push4",
      TRUE ~ NA_character_
    ),
    
    PushCat = factor(PushCat),
    
    Direction = case_when(
      SetType %in% distribution$Left   ~ "Left",
      SetType %in% distribution$Middle ~ "Middle",
      SetType %in% distribution$Right  ~ "Right",
