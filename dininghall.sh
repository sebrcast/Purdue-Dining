#!/usr/bin/env bash
# dininghall.sh - fetch the Purdue dining court menus

BASE_URL="https://api.hfs.purdue.edu/menus/v2/locations"
COURTS=("Earhart" "Ford" "Hillenbrand" "Wiley" "Windsor")
DAY="2026-11-30"
NOW=$(date +%H:%M:%S)

for COURT in "${COURTS[@]}"; do
    echo ""
    echo "===== Checking $COURT ====="
    RESPONSE=$(curl -fsS --max-time 10 "$BASE_URL/$COURT/$DAY")
    if [ $? -ne 0 ]; then
        echo "Unable to retrieve menu"
	continue
    fi
	
    echo "$RESPONSE" | jq -r --arg now "$NOW" '
        .Meals[]? |
        select(.Hours.StartTime != null and .Hours.EndTime != null) |
        select(.Hours.EndTime >  $now) |
        if .Hours.StartTime <= $now then
            "\(.Name): OPEN"
        else
            "\(.Name): UPCOMING - Opens at \(.Hours.StartTime)"
        end'
done
