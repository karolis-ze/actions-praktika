#!/usr/bin/env bash

if [[ -f "$1" ]]; then
  echo "Aplankalas yra"
  exit 0
fi

echo "Aplanko nėra"
exit 1
