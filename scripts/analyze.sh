#!/bin/bash
# Project 01: TMDB movies analysis
# Run from the project01 folder: ./scripts/analyze.sh
# Input: data/tmdb-movies.csv (read-only). Results go to output/.

# 0. Join descriptions that were split over several lines
awk '{ row = row $0; if (gsub(/"/, "&", row) % 2 == 0) { print row; row = "" } else row = row " " }' data/tmdb-movies.csv > output/movies_clean.csv

# 1. Sort by release date, newest first (key = YYYYMMDD)
head -n 1 output/movies_clean.csv > output/movies_by_date.csv
awk -F',' 'NR>1 { split($(NF-5), d, "/"); printf "%d%02d%02d,%s\n", $(NF-2), d[1], d[2], $0 }' output/movies_clean.csv | sort -t',' -k1,1 -n -r | cut -d',' -f2- >> output/movies_by_date.csv

# 2. Rating above 7.5 (LC_ALL=C: decimals with a dot)
LC_ALL=C awk -F',' 'NR==1 || $(NF-3) > 7.5' output/movies_clean.csv > output/rating_above_7_5.csv

# 3. Highest and lowest revenue (lowest ignores 0 = missing data)
echo "Highest revenue (id, revenue, title):" > output/revenue_extremes.txt
sort -t',' -k5,5 -n -r output/movies_clean.csv | head -n 1 | cut -d',' -f1,5,6 >> output/revenue_extremes.txt
echo "Lowest revenue above 0 (5 rows, ties possible):" >> output/revenue_extremes.txt
LC_ALL=C awk -F',' 'NR>1 && $5+0>0' output/movies_clean.csv | sort -t',' -k5,5 -n | head -n 5 | cut -d',' -f1,5,6 >> output/revenue_extremes.txt

# 4. Total revenue
awk -F',' 'NR>1 { total += $5 } END { printf "%.0f\n", total }' output/movies_clean.csv > output/total_revenue.txt

# 5. Top 10 by profit (revenue - budget)
awk -F',' 'NR>1 { printf "%.0f,%s,%s\n", $5 - $4, $1, $6 }' output/movies_clean.csv | sort -t',' -k1,1 -n -r | head -n 10 > output/top10_profit.csv
