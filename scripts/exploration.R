library(tidyverse)

bbrkc <- read_csv("data/BBRKC.csv")

bbrkc <- bbrkc %>%
  mutate(
    utc_date = mdy(utc_date),
    year = year(utc_date),
    month = month(utc_date),
    season = case_when(
      month == 5 ~ "spring",
      month %in% c(8, 9) ~ "summer",
      TRUE ~ NA_character_
    )
  )

bottom_samples <- bbrkc %>%
  filter(samp_type == "Bottom") %>%
  count(year, season, name = "n_bottom_samples")

print(bottom_samples)

ph_summary <- bbrkc %>%
  filter(samp_type == "Bottom") %>%
  group_by(year, season) %>%
  summarise(
    n_bottom_samples = n(),
    n_low_ph = sum(`pH in` <= 7.8, na.rm = TRUE),
    prop_low_ph = n_low_ph / n_bottom_samples,
    .groups = "drop"
  )

totals <- ph_summary %>%
  summarise(
    year = NA_real_,
    season = "Total",
    n_bottom_samples = sum(n_bottom_samples),
    n_low_ph = sum(n_low_ph),
    prop_low_ph = n_low_ph / n_bottom_samples
  )

ph_summary <- ph_summary %>%
  select(-n_low_ph) %>%
  bind_rows(select(totals, -n_low_ph))

print(ph_summary)

dir.create("output", showWarnings = FALSE)
write_csv(ph_summary, "output/ph_summary.csv")
