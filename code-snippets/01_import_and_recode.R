# Selected code snippets from the full pipeline (not the complete program)
# Author: Pia Selke — see LICENSE. Shared for portfolio review; please do not reuse without permission.

# --- Set-type recoding: team call codes -> names ---
settype_recode <- c(
  "72" = "72","71" = "Shoot","61" = "Gap","52" = "52","51" = "51","51S" = "Power",
  "32S" = "Curl","32" = "32","31" = "31","31S" = "6","31X" = "Toe","21S" = "Z","21" = "21",
  "22S" = "I","11S" = "Flare","22"="22","12" = "12","11" = "11",
  "99" = "Red","81" = "Bic","82" = "Pipe","91S" = "Gold","91" = "Black",
  "D"  = "Dump","X" = "OOSL","Y" = "OOSR","Z" = "OOSB")

# --- Custom SetType order ---
settype_order <- c("72", "Shoot", "Gap", "52", "51", "Power", "Curl", "32", "31", "6", "Toe", "Z",
                   "21", "I", "22", "Flare", "12", "11", "Red", "Bic", "Pipe", "Gold", "Black", "OOSL","OOSR","OOSB","Dump")

# --- Attack direction categories ---
distribution <- list(
  Left = c("72", "Shoot", "Gap", "52", "51", "Power","Red","OOSL"),
  Middle = c("Curl", "32", "31", "6", "Toe", "Z", "21","Bic", "Pipe","OOSB","Dump"),
  Right = c("I", "Flare", "22", "12", "11","Gold", "Black","OOSR")
)

# --- Reading one match (entry/sideout/player CSVs) ---
read_game <- function(game_dir) {

  game_raw <- basename(game_dir)

  date <- str_extract(game_raw, "\\d{2}-\\d{2}")
  opponent <- str_remove(game_raw, "\\d{2}-\\d{2}_vs_")
  game_full <- paste0(date, "_vs_", opponent)

  # PLAYER TABLE
  players <- read_csv(
    file.path(game_dir, "player.csv"),
    col_types = cols(
      Player = col_character(),
      .default = col_double()
    )
  ) %>%
    mutate(GameFull = game_full)

  # SIDEOUT TABLE
  sideout <- read_csv(
    file.path(game_dir, "sideout.csv"),
    col_types = cols(.default = col_character())
  ) %>%
    mutate(GameFull = game_full)

  # Return both tables
  list(players = players, sideout = sideout)
}

#Execute to read all Games
game_files <- list.dirs(
  games_path,
  full.names = TRUE,
  recursive = FALSE
)
