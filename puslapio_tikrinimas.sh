#!/usr/bin/env bash

if [[ $# -ne 1 ]]; then
	echo "Naudojimas: $0 <url>" >&2
	exit 1
fi

KODAS=$(curl -s -o /dev/null -w "%{http_code}\n"  "$1" || true)
#echo $KODAS

if [[ $KODAS == 200 ]]; then
#	echo "Teisingas $KODAS"
	exit 0
else
	echo "Kodas nesutampa $KODAS"
	exit 1
fi
