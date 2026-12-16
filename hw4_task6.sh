#!/bin/bash
sed -e 's/;/,/g' -e '/^".*[^"]$/ s/$/"/' -e 's/"//g' data.csv > fixed.csv
awk -F',' '{
    print "Строка " NR ": полей = " NF
    if (NF != 3)
        print "Error: " $0
}' fixed.csv
while IFS=, read -r name age city
do
    awk -v name="$name" -v age="$age" -v city="$city" 'BEGIN {
        print "Hello, my name is " name ". I am " age " years old and I live in " city "."
    }'
done < <(tail -n +2 fixed.csv)
