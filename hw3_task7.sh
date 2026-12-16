#!/bin/bash
read -p "Введите число: " num
for ((i=num; i>=0; i--))
do
    printf "%${i}s\n" | tr ' ' '*'
    sleep 1
done
