#!/bin/sh

INPUT_JSON="../ex00/hh.json"
OUTPUT_CSV="hh.csv"

if [ ! -f "$INPUT_JSON" ]; then
  echo "Xato: $INPUT_JSON topilmadi!"
  exit 1
fi

jq -f filter.jq "$INPUT_JSON" > "$OUTPUT_CSV"

