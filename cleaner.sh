#!/bin/sh

INPUT="../ex02/hh_sorted.csv"
OUTPUT="hh_positions.csv"

head -n 1 "$INPUT" > "$OUTPUT"

tail -n +2 "$INPUT" | awk -F'&' 'BEGIN{OFS="&"} {
    pos="-";
    if ($3 ~ /Junior/ && $3 ~ /Senior/) pos="Junior/Senior";
    else if ($3 ~ /Middle/ && $3 ~ /Senior/) pos="Middle/Senior";
    else if ($3 ~ /Junior/ && $3 ~ /Middle/) pos="Junior/Middle";
    else if ($3 ~ /Junior/) pos="Junior";
    else if ($3 ~ /Middle/) pos="Middle";
    else if ($3 ~ /Senior/) pos="Senior";
    print $1,$2,$3=pos,$4,$5;
}' >> "$OUTPUT"
