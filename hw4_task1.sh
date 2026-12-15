#!/bin/bash
awk '{print $1, $9}' access.log > status_codes.txt
sed -n 's/" 4[0-9][0-9] /CLIENT_ERROR/p' access.log > errors.log
awk '{print $1}' status_codes.txt | sort | uniq > uniq_ips.txt
for ip in $(cat uniq_ips.txt)
do
 grep $ip status_codes.txt | wc -l
done

