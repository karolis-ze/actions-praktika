#!/usr/bin/env bash

if [[ -z $1 ]]; then
	echo "Nurodyk varda" >&2
	exit 1
else
	echo "Sveikas, $1 !"
fi
