#!/bin/bash

mkdir -p my_project

for dir in src docs tests build
do
    mkdir -p my_project/$dir/images
    mkdir -p my_project/$dir/scripts
    mkdir -p my_project/$dir/data
done

touch my_project/README.md

for dir in my_project/src my_project/docs my_project/tests my_project/build
do
    echo "Создана директория: $dir"
    echo "Создана директория: $dir/images"
    echo "Создана директория: $dir/scripts"
    echo "Создана директория: $dir/data"
done
