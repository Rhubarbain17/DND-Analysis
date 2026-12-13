# Packages and data
## install.packages("tidytuesdayR")
library(tidyverse)
library(dplyr)

monsters <- readr::read_csv('https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2025/2025-05-27/monsters.csv')

monsters <- monsters |>
  mutate(
    type_grouped = case_when(
      type == "Swarm of Tiny Beasts" ~ "Beast",
      type == "Swarm of Tiny Undead" ~ "Undead",
      .default = type
    )
  )

count(monsters, type_grouped, sort = TRUE)