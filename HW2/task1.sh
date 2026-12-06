#!/bin/bash
if [ "$#" -ne 2 ]; then
	echo "Ошибка: необходимо ввести флаг и слово (-u или -l)"
	exit 1
fi

if [ "$1" == "-u" ]; then
	echo "${2^^}"
elif [ "$1" == "-l" ]; then
	echo "${2,,}"
else
	echo "Ошибка: неизвестный флаг, используйте -u или -l"
	exit 1
fi
