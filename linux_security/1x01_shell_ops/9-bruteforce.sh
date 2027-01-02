#!/bin/bash
awk '/Failed password/ {for (i=1; i<=NF; i++) if ($i == "from") print $(i+1)}' "$1" | sort | uniq -c | sort -nr | awk '{print $1, $2}'
