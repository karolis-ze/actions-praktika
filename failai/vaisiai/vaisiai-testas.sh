#!/usr/bin/env bash

S=./vaisiai.sh
PASS=0
FAIL=0

OUT=$("$S" Obuolys Burokas)
KODAS=$?

#Tikrinam

if [ "$OUT" == $'Pasirinktas vaisius: Obuolys\nPasirinktas vaisius: Burokas' ] && [ "$KODAS" -eq 0 ]; then
  echo "✅ Du vaisiai"
  PASS=$((PASS + 1))
else
  echo "❌ Du vaisiai (kodas $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi

OUT=$("$S" Obuolys)
KODAS=$?

if [ "$OUT" == $'Pasirinktas vaisius: Obuolys' ] && [ "$KODAS" -eq 0 ]; then
  echo "  Vieno vaisiaus testas pavyko"
  PASS=$((PASS + 1))
else
  echo "  Dvieju vaisiu testas nepavyko (kodas $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi



echo "Kodas: $PASS / $((PASS + FAIL))"

if [[ "$FAILL" -gt 0 ]]; then
	exit 1
fi
exit 0
