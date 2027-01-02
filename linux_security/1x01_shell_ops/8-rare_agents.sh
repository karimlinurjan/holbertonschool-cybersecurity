#!/usr/bin/env bash
awk -F'"' '$6 != "" {print $6}' "$1" | sort | uniq -c | awk '$1 < 10 {sub(/^[ \t]*[0-9]+[ \t]+/, ""); print}'
