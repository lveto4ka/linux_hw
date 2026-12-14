#!/bin/bash
users_file=$1
directory=$2
gff_file=$3
grep -oE ".+@.+\.ru|.+@.+\.рф" "$users_file"
grep -oE "[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}" "$users_file"
find "$directory" -type f \( -name "*genome*" -or -name "*GCA*" \)
grep -P "^.*\t.*\tgene\t.*\t.*\t.*\t-\t[^\t]*\t.*(;)?gene_name=[^AZH][^;]{3,}" "$gff_file"
