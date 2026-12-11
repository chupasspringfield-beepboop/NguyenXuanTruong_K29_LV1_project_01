# Project 01: TMDB movies analysis with Linux commands

Analysis of tmdb-movies.csv using only command line tools (grep, awk, sort, head, cut, wc).

## Folder layout
data/      original file tmdb-movies.csv (read-only, not uploaded)
scripts/   analyze.sh: runs the whole analysis
output/    results

## How to run
    wget -P data https://raw.githubusercontent.com/yinghaoz1/tmdb-movie-dataset-analysis/master/tmdb-movies.csv
    chmod +x scripts/analyze.sh
    ./scripts/analyze.sh
Run it from the project01 folder.

## Results
1. Sorted by release date, newest first: output/movies_by_date.csv
2. Rating above 7.5 (350 movies): output/rating_above_7_5.csv
3. Highest revenue: Avatar, 2,781,505,847. Lowest above 0: 2 (Shattered Glass and Mallrats, tied). See output/revenue_extremes.txt
4. Total revenue: 432,720,192,875 (output/total_revenue.txt)
5. Top 10 by profit (revenue - budget): output/top10_profit.csv, Avatar first

## Assumptions and data problems
- Some descriptions contain line breaks, so one movie can span several lines. The script first joins them (output/movies_clean.csv: 10,866 movies).
- Revenue 0 is treated as missing data and ignored for the lowest revenue.
- Lowest values 2 and 3 look like data errors (wrong unit).
- The Net ranks 10th in profit, which also looks wrong in the data.
- Revenue and budget are the original columns, not adjusted for inflation.
- Release date is month/day/2-digit year, so the script sorts by the release_year column plus month and day.
- The script uses LC_ALL=C so that awk reads decimals with a dot.
- Beyond the course tasks: awk (from the Task 4 extra reading), grep, nano.
