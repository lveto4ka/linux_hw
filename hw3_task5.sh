#!/bin/bash

read -p "Введите порог оценки: " threshold

awk -F';' -v t="$threshold" '$2 > t {print $3 ": " $1 " - " $2}' grades.txt
