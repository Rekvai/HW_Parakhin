#!/bin/bash

for file in *.txt; do
	cp "$file" "${file%.txt}_$(date +%F).txt"
done
