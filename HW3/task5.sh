#!/bin/bash

if [ ! -e "$2" ]; then
	echo "Ошибка файл не существует"
	exit 1
fi

if [ "$#" -ne 2 ]; then
	echo "Ошибка: необходимо указать порог и файл"
	exit 1
fi

while IFS=',' read -r name grade subject; do
	if [ "$grade" -gt "$1" ]; then
		echo "Студент $name получил $grade баллов по предмету $subject"
	fi
done < "$2"
