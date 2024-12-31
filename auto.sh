#!/data/data/com.termux/files/usr/bin/bash

start_date="2025-01-01"
end_date="2025-12-31"

start_ts=$(date -d "$start_date" +%s)
end_ts=$(date -d "$end_date" +%s)

for i in $(seq 1 200)
do
  rand_ts=$((RANDOM % (end_ts - start_ts) + start_ts))
  rand_date=$(date -d "@$rand_ts" "+%Y-%m-%d %H:%M:%S")

  echo "activity $i at $rand_date" >> log.txt

  git add .
  GIT_AUTHOR_DATE="$rand_date" GIT_COMMITTER_DATE="$rand_date" \
  git commit -m "update $i"
done
