#!/usr/bin/env bash

if [[ "$#" == 0 ]]; then
	echo "Naudojimas: $0  <aplankas> <failas1> <failas2>"
	exit 1
fi

if [[ -d  "$1" ]]; then
	echo "$1 nera tokio katalogo" >&2
elif [[ -f "$1" && "$2" ]]
	echo "$1 ir $2 nera failai"
else
	echo "Projektas paruostas"
fi
