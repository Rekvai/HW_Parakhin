#!/bin/bash

for host in "$@"; do
	ping -c 1 -W 1  "$host" > /dev/null 2>&1
	if [ "$?" -eq 0 ]; then
		echo "Ура! Победа! $host доступен!!!"
	else
		echo "Увы, $host недоступен((("
	fi
done


