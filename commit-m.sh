#!/usr/bin/env bash

git status

read -r -p "Ar testi ir isiuti pakeitimus i Github?  (taip/ne): " ats >&2

case "$ats" in
	taip|TAIP|t|T)
	  read -r -p "Iveskite commit zinute: " msg >&2
	  if  [ -z "msg" ]; then
	    echo "Klaida: commit zinute negali buti tuscia!"
	    exit 1
	  fi
	  git add .
	  git commit -m "$msg"
	  git push
	  ;;
	  ne|NE|n|N)
	    echo "Viso gero"
	    exit 1
	    ;;
	  *)
	    echo "Klaida! nesupratau atsakymo!"
	    exit 1
	    ;;
esac

