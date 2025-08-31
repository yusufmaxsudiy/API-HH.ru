#!/bin/sh

INPUT_CSV="../ex01/hh.csv"
OUT_PUT="hh_sorted.csv"
head -n 1 "$INPUT_CSV" > "$OUT_PUT"

tail -n +2 "$INPUT_CSV" | sort -t'&' -k1,1n -k2,2 >> "$OUT_PUT"
