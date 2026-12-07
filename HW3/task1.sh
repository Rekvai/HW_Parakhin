#!/bin/bash

if [ ! -f "$1" ]; then
	echo "Ошибка: файл не найден"
	exit 1
fi

if [[ "$1" == *.csv || "$1" == *.tsv ]]; then
	if [ "$1" == *.csv ]; then
		Columns=$( awk -F',' '{print NF}' "$1" | sort -u | wc -l)
		if [ "$Columns" -eq 1 ]; then
			echo "Файл корректен!"
		else
			echo "Ошибка. В файле разное количество столбцов"
		fi
	elif [[ "$1" == *.tsv ]]; then 
                Columns=$(awk -F'\t' '{print NF}' "$1" | sort -u | wc -l)
                if [ "$Columns" -eq 1 ]; then
                        echo "Файл корректен!"
                else 
                        echo "Ошибка. В файле разное количество столбцов" 
                fi
	fi
else
	echo "Ошибка, неверный формат файла"
fi
