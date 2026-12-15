#!/bin/bash
sed 'y/ABCDEFGHIJKLMNOPQRSTUVWXYZ/abcdefghijklmnopqrstuvwxyz/' text.txt | sed 's/[[:punct:]]//g' > processed.txt
awk '{for (i=1; i<=NF; i++) count[$i]++} END {for (word in count) print count[word], word}' processed.txt | sort -rn | head -5 > top.txt
awk '{print $2 ": " $1}'  top.txt
for word in $(awk '{print $2}' top.txt)
do
    curl "https://api.dictionaryapi.dev/api/v2/entries/en/$word"
done

