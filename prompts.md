# Summarize BBRKC.csv
- Use R
- Work in tidyverse
- Open data/BBRKC.csv
- Add a 'scripts' folder in the repo.
- Create 'exploration.R' in 'scripts' folder.
- Add a 'season' column to BBRKC.csv. This should include 'spring' for May samples and 'summer' for August/September samples. 
- Add a 'year' column with the correct year.
- Use utc_date to extract season and year.
- Return a table with the number of bottom samples by year and season.   

# First summary
- Continue working in 'exploration.R'
- Calculate the proportion of bottom samples in each season-year combination with pH <= 7.8

# Refine table
- Remove the n_low_ph column.
- Add a Totals row at the bottom with total n and total proportion <= pH 7.8

# Save output
- Create an 'output' folder, and save the table there as a .csv