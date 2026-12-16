#!/bin/bash

mkdir -p backup

for day in {1..7}
do
    mkdir -p "backup/day_$day"
    echo "Резервная копия за день $day" > "backup/day_$day/info.txt"
done

mkdir -p backup/all_backups

for day in {1..7}
do
    cp "backup/day_$day/info.txt" "backup/all_backups/info_day_$day.txt"
done

ls backup/all_backups
