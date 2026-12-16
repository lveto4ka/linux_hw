#!/bin/bash

hosts="$1"

for host in $hosts
do
    echo "Проверка $host:"
    ping -c 4 $host
done
