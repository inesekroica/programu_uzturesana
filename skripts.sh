#!/bin/bash

dir_name="$1"

echo "Pārbauda vai direktorija ar nosaukumus \"$dir_name\" eksistē.."

if [ -z "$dir_name" ]; then
	echo "Kļūda! Nav ievadīts direktorijas nosaukumus!"
	echo "Programma tiek aizvērta! "$(date)
	exit 1
fi

if [ -d "$dir_name" ]; then
	fcount=$(ls "$dir_name" |wc -l)
	if [ $((fcount%10)) -eq 1 ]; then 
		echo "Direktorijā ar nosaukumu \"$dir_name\" atrodas $fcount fails."
	else
		echo "Direktorijā ar nosaukumu \"$dir_name\" atrodas $fcount faili."	
	fi
else
	mkdir "$dir_name"
	echo "Direktorija ar nosaukumu \"$dir_name\" izveidota!"
fi

echo "Programma tiek aizvērta! "$(date)
