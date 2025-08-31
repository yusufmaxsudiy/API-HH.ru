#!/bin/sh  

if [ -z "$1" ]; then
  echo "Foydalanish tartibi: $0 \"vakansiya nomi\""
  exit 1
fi  

VACANCY=$(echo "$1" | jq -s -r -R @uri)  
curl -s "https://api.hh.ru/vacancies?text=${VACANCY}&per_page=20&page=0" | jq '.' > hh.json
