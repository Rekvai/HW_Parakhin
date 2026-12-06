#!/bin/bash

if [ -e "$1" ]; then
	ln -s "$1" "$(basename "$1")"
	echo "успешно!"
else
	echo "Ошибка: файл не существует"
fi
