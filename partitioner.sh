#!/bin/sh

INPUT_FILE="../ex03/hh_positions.csv"

HEADER=$(head -n 1 "$INPUT_FILE")

tail -n +2 "$INPUT_FILE" | while IFS= read -r line; do

  DATE=$(echo "$line" | awk -F"&" '{print $2}' | cut -d"T" -f1 | xargs)

  OUT_FILE="${DATE}.csv"


  if [ ! -f "$OUT_FILE" ]; then
    echo "$HEADER" > "$OUT_FILE"
  fi

  echo "$line" >> "$OUT_FILE"
done
