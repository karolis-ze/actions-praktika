#!/usr/bin/env bash

KODAS=0

./labukas.sh Aiste &>/dev/null || KODAS=$?

if [[ "$KODAS" -eq 0 ]]; then
	echo "✅  Testas su vardu pavyko"
else
	echo "❌ Testas suargumentu nepavyko" >&2
	exit 1
fi

KODAS=0

./labukas.sh &>/dev/null || KODAS=$?

if [[ "$KODAS" -eq 1 ]]; then
        echo "✅ Testas be argumentu pavyko"
else
        echo "❌Testas beargumentu nepavyko" >&2
        exit 1
fi
