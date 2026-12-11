#!/usr/bin/env bash

if [[ -z "$1" || -z "$2" || -f "2" ]]; then
	echo "Paieska nepavyko"
	exit 1
fi

if grep -q -- "$1" "$2"; then
	echo "Zodis rastas"
	exit 0
else
	echo "Paieska nepavyko"
	exit 1
fi
