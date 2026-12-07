#!/bin/bash

if [ ! -f  "$1" ]; then
	echo "Ошибка: файл не найден"
	exit 1
fi

cat "$1" | tr -s ' ' '\n' | sort | uniq -c | sort -nr | head -n 10
