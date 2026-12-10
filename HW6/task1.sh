#!/bin/bash

if [ ! -f "$1" ]; then
	echo "Ошибка: файл не найден!!!"
	exit 1
fi

grep -E -o "[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.(ru|рф)" "$1"
