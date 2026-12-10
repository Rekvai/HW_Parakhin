#!/bin/bash

if [ ! -e "$1" ]; then
	echo "Ошибка, файл не найден"
	exit 1
fi


mkdir -p  terminal_task/results

awk -F'\t' '
	$3 == "gene" && $9 ~ /gene_type=unprocessed_pseudogene/ {
        match($9, /gene_name=[^;]+/)
        name_str = substr($9, RSTART, RLENGTH)
        split(name_str, arr, "=")
        gene_name = arr[2]

        if ($7 == "+") {
            start = $4
            end = $4 + 1
        } else if ($7 == "-") {
            start = $5
            end = $5 + 1
        }

        print $1 "\t" start "\t" end "\t" $7 "\t" gene_name
    }
' "$1" > terminal_task/results/result.tsv
