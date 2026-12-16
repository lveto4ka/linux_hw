#!/bin/bash

mkdir images documents scripts archives

for file in *
do
    case $file in
        *.jpg|*.png)
            mv $file images/
            ;;
        *.txt|*.pdf)
            mv $file documents/
            ;;
        *.sh)
            mv $file scripts/
            ;;
        *.tar.gz)
            mv $file archives/
            ;;
    esac
done

ls -R
