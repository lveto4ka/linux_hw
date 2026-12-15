#!/bin/bash
awk -F, 'BEGIN {OFS=","} NR > 1 {print $3, $4, $5, $4*$5}' products.csv > sum.csv
sort -t, -k4,4 -n -r sum.csv
sed '/,0$/d' products.csv > available_products.csv
while read line
do
    echo "$line" | awk -F, '$4>100 {print $2}' >> expensive_good.txt
done < available_products.csv

