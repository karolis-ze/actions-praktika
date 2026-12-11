#!/usr/bin/env bash

KODAS=0
REZULTATAS=$(bash ./labukas.sh Aiste) || KODAS=$?

if [[ "$REZULTATAS" != "Labas, Aiste !" || "$KODAS" -ne 0 ]]; then
    echo "❌  Testas su vardu nepavyko: gauta '$REZULTATAS' (kodas $KODAS)" >&2
    exit 1
else
    echo "✅ Testas su argumentu pavyko"
fi

KODAS=0
REZULTATAS=$(bash ./labukas.sh 2>&1) || KODAS=$?

if [[ "$REZULTATAS" != "Nurodyk varda" || "$KODAS" -ne 1 ]]; then
    echo "❌  Testas be argumento nepavyko: gauta '$REZULTATAS' (kodas $KODAS)" >&2
    exit 1
else
    echo "✅ Testas be argumento pavyko!"
fi

#echo "Pasisveikinimo testas pavyko"
#exit 0
