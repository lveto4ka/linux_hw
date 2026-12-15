#!/bin/bash
sed 's/"//g' config.json | sed 's/{//g' | sed 's/}//g' | sed 's/ //g' | sed 's/:/=/g' | sed 's/,/\n/g' > config_clean.txt
awk '{print "CONF_" $0}' config_clean.txt > config_final.txt
for line in $(cat config_final.txt)
do
    export $line
    echo $line
done


