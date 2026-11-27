#!/usr/bin/env bash
# dininghall.sh - fetch the Purdue dining court menus

BASE_URL="https://api.hfs.purdue.edu/menus/v2/locations"
COURT="Earhart"
DAY=$(date +%F)

curl -fsS --max-time 10 "$BASE_URL/$COURT/$DAY"
