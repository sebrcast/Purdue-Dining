#!/usr/bin/env bash
# dininghall.sh - fetch the Purdue dining court menus
#checks for both curl and jq
if ! command -v curl > /dev/null 2>&1; then
    echo "Error: curl is required but not installed." >&2
    exit 1
fi
if ! command -v jq > /dev/null 2>&1; then
    echo "Error: jq is required but not installed." >&2
    exit 1
fi
BASE_URL="https://api.hfs.purdue.edu/menus/v2/locations"
COURTS=("Earhart" "Ford" "Hillenbrand" "Wiley" "Windsor")
DAY=$(date +%F)
NOW=$(date +%H:%M:%S)

echo "Purdue Dining - $(date '+%A, %B %-d, %Y, %H:%M')"
for COURT in "${COURTS[@]}"; do
    echo ""
    echo "===== Checking $COURT ====="
    RESPONSE=$(curl -fsS --max-time 10 "$BASE_URL/$COURT/$DAY")
    if [ $? -ne 0 ]; then
        echo "Unable to retrieve menu"
	continue
    fi
#runs through all the meals and mealtimes and compares them to the current time
#in order to know if they need to be listed	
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
