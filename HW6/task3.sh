#!/bin/bash

if [ ! -d "$1" ]; then 
        echo "Ошибка: директория не найдена!!!"
        exit 1
fi

file_list=$(ls -1 "$1")

echo "$file_list" | grep -E -e "-- genome|-- GCA"

