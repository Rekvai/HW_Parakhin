#!/bin/bash

if [ ! -e "$1" ]; then
	echo "Ошибка файл не найден"
	exit 1
fi

if [[ "$2" == "human" || "$2" == "mouse" || "$2" == "rat" || "$2" == "fly" ]]; then 
	echo "Обрабатывается $1"
else
	echo "Ошибка: неизвестный организм, выберете организм из списка: human, mouse, rat, fly"
fi
