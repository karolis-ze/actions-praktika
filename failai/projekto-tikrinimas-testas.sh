#!/usr/bin/env bash

KODAS=0
PASS=0
FAIL=0

./projekto-tikrinimas.sh projektas README.md config.txt >/dev/null || KODAS=$?

if [[ "$KODAS" -eq 0 ]]; then
  echo "✅ patikra pavyko"
  PASS=$((PASS + 1))
else
  echo "❌ patikra nepavyko (kodas: $KODAS)"
  FAIL=$((FAIL +1))
  exit 1
fi

KODAS=0

./projekto-tikrinimas.sh REDME.md >/dev/null || KODAS=$?
#echo $KODAS
if [[ "$KODAS" -eq 1 ]] ; then
  echo "✅ Nurodyto katalogoo nera"
  PASS=$((PASS + 1))
else
  echo "❌ Katalogo patikra nepavyko"
  FAIL=$((FAIL + 1))
  exit 1
fi

echo "Rezultatas: $PASS / $((PASS + FAIL))"
