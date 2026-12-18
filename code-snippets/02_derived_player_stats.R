# Selected code snippets from the full pipeline (not the complete program)
# Author: Pia Selke — see LICENSE. Shared for portfolio review; please do not reuse without permission.

# --- Derived player statistics (efficiency, KO%, Rec3P, GP%, ...) ---
Player_derived_stats_advanced <- function(df){
  df %>%
    mutate(
      `Win%` = ifelse(Played > 0, Won / Played , 0),
      
      `F_K%` = ifelse(F_Att > 0, F_Kills / F_Att , 0),
      F_Eff   = ifelse(F_Att > 0, (F_Kills - F_TErr) / F_Att, 0),
      
      `T_K%` = ifelse(T_Att > 0, T_Kills / T_Att , 0),
      T_Eff   = ifelse(T_Att > 0, (T_Kills - T_TErr) / T_Att, 0),
      
      `K%` = ifelse(Att > 0, Kills / Att , 0),
      Eff   = ifelse(Att > 0, (Kills - TErr) / Att, 0),
      
      `KO%` = ifelse(Serves > 0, KO / Serves , 0),
      `BP%` = ifelse(Serves > 0, BP / Serves , 0),
      
      Rec3P = ifelse(Pass > 0,(`3Pass`*3 + `2Pass`*2 + `1Pass`) / Pass, 0),
      `GP%` = ifelse(Pass > 0,(`3Pass` + `2Pass`) / Pass, 0)
    )
