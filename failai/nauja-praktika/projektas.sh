#!/usr/bin/env bash

if [[ -d "$1" && -f $1/README.md && -f $1/planas.txt ]]; then
	echo "Projektas paruostas!"
	exit 0
else
	echo "Projektas neparuostas"
	exit 1
fi
