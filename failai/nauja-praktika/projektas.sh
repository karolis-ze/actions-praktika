#!/usr/bin/env bash

if [[ -d "$1" && -f $1/$2 && -f $1/$3 ]]; then
	echo "Projektas paruostas!"
	exit 0
else
	echo "Projektas neparuostas"
	exit 1
fi
