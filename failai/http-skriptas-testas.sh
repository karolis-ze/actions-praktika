#!/usr/bin/env bash

KODAS=0
PAVYKO=0
KLAIDA=0

./http-skriptas.sh 200 &>/dev/null || KODA=$?

if [[ "$KODAS" -eq 0 ]]; then
	echo "✅ 200 patikra pavyko"
	PAVYKO=$((PAVYKO + 1))
else
	echo "❌ 200 patikra nepavyko"
	KLAIDA=$((KLAIDA + 1))
	exit 1
fi

./http-skriptas.sh 500 &>/dev/null || KODA=$?

if [[ "$KODAS" -ne 1 ]]; then
        echo "✅500 patikra pavyko"
        PAVYKO=$((PAVYKO + 1))
else
        echo "  500 patikra nepavyko"
        KLAIDA=$((KLAIDA + 1))
        exit 1
fi

echo "Pavyko $PAVYKO is $((PAVYKO + $KLAIDA))"
