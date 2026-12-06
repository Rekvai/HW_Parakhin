#!/bin/bash

if [[ "$1" == *.fasta || "$1" == *.fa || "$1" == *.fna ]]; then
	echo "Проверенный файл является FASTA"
else
	echo "Ошибка: проверенный файл не является FASTA"
	exit 1 
fi
