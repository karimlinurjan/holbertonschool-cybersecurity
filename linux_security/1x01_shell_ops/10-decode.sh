#!/bin/bash
grep "$2" "$1" | sed -E 's/.*cmd=([^& ]+).*/\1/' | base64 -d > "$3"
