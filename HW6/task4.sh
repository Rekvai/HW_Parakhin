#!/bin/bash

if [ ! -f "$1" ]; then 
        echo "Ошибка: файл не найден!!!"
        exit 1
fi

awk -F'\t' '$7 == "-" && $9 ~ /gene_name=[^AZH][^;]{3,}/' { match($9, /gene_name=[^;]+/); name_str = substr($9, RSTART, RLENGTH); split(name_str, arr, "="); print arr[2] }' "$1"
