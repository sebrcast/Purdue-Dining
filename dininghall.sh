#!/usr/bin/env bash
# dininghall.sh - fetch the Purdue dining court menus

BASE_URL="https://api.hfs.purdue.edu/menus/v2/locations"
COURTS=("Earhart" "Ford" "Hillenbrand" "Wiley" "Windsor")
DAY="2026-11-30"

for COURT in "${COURTS[@]}"; do
    echo ""
    echo "===== Checking $COURT ====="
    RESPONSE=$(curl -fsS --max-time 10 "$BASE_URL/$COURT/$DAY")
    if [ $? -ne 0 ]; then
        echo "Unable to retrieve menu"
	continue
    fi
	
    echo "$RESPONSE" | jq -r '.Meals[]? | 
        "\(.Name): \(.Status) - \(.Hours.StartTime) to \(.Hours.EndTime)"'
done
