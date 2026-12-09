#!/usr/bin/env bash

S=./failai/failo-patikra.sh

PASS=0
FAIL=0

OUT=$("$S" README.md 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'Failas yra' ] && [ $KODAS -eq 0 ]; then
	echo  "✅ README.md yra kodas: $KODAS"
	PASS=$((PASS + 1))
else
	echo "isvestis nesutapo"
	FAIL=$((FAIL + 1))
fi

OUT=$("$S" test.txt 2>/dev/null)
KODAS=$?

if [[ "$OUT" == "Failo nera" ]]; then
	echo "Nurodyto failo nera" >&2
	echo "✅ Nurodyto failo nėra (kodas 1)"
  		PASS=$((PASS + 1))
else
 	 echo "❌ Neegzistuojančio failo patikra nepavyko: $KODAS"
  		FAIL=$((FAIL + 1))
fi

echo "Rezultatas: $PASS / $((PASS + FAIL))"

if [[ "$FAIL" -eq 0 ]]; then
  exit 0
else
  exit 1
fi
