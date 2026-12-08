#!/bin/bash
if [ ! -d "$1" ]; then
	echo "Ошибка: директория не найдена!"
	exit 1 
fi 

declare -A count
declare -A size 

for file in "$1"/*; do
	if [ -f "$file" ]; then 
		a="${file##*.}"
		b=$(du -b "$file" | awk '{print $1}')
		((count[$a]++))
		((size[$a]+=$b))
	fi
done

for a in "${!count[@]}"; do
	    echo "Тип: $a | Файлов: ${count[$a]} | Размер: ${size[$a]} байт"
done
