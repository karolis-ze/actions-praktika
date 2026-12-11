#!/usr/bin/env bash

if [[ "$#" -ne 3 ]]; then
	echo "Naudojimas: $0  <aplankas> <failas1> <failas2>"
	exit 1
fi

if [[ ! -d  "$1" ]]; then
	echo "$1 nera tokio katalogo" >&2
	exit 1
elif [[ ! -f "$1/$2" || ! -f "$1/$3" ]]; then
	echo "Truksta $2 arba $3"
	exit 1
else
	echo "Projektas paruostas"
fi
