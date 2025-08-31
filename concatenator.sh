#!/bin/sh

OUTPUT_FILE="concatenated.csv"

HEADER=$(head -n 1 $(ls -1 *.csv | head -n 1))

echo "$HEADER" > "$OUTPUT_FILE"

for file in $(ls -1 *.csv | grep -v "concatenated.csv" | sort); do
  tail -n +2 "$file" >> "$OUTPUT_FILE"
done

