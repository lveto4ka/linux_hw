#!/bin/bash
df -h | awk 'NR>1 { print $1, $5}' > res.csv
sed 's/%//g' res.csv | sed 's/dev/device/g' > correct_res.csv
correct_res=$(cat correct_res.csv), IFS=$'\n'
for use in $correct_res
do
    echo "$use" | awk '$2>80 {print "Wrning!" $1, $2}'
done
