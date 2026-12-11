#!/usr/bin/env bash

if [[ -z $1 ]]; then
	echo "Nurodyk varda" >&2
	exit 1
else
	echo "Labas, $1 !"
fi
