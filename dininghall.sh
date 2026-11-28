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
DAY="2026-11-30"
NOW=$(date +%H:%M:%S)

echo "Purdue Dining - $(date '+%A, %B %-d, %Y, %H:%M')"
for COURT in "${COURTS[@]}"; do
    echo ""
    echo "===== Checking $COURT ====="
    
    if ! RESPONSE=$(curl -fsS --max-time 10 "$BASE_URL/$COURT/$DAY"); then
        echo "Unable to retrieve menu"
        continue
    fi

#A closed day returns meals with null hours, so zero meals with hours
# means the court is closed all day.
    SCHEDULED=$(echo "$RESPONSE" | jq '[.Meals[]? | select(.Hours.StartTime != null)] | length')
    if [ "$SCHEDULED" -eq 0 ]; then
        echo "CLOSED today"
        continue
    fi
#Skip meals that have ended. Started = OPEN (list the food)
#not started yet = UPCOMING
    MENU=$(echo "$RESPONSE" | jq -r --arg now "$NOW" '
        .Meals[]? |
        select(.Hours.StartTime != null and .Hours.EndTime > $now) |
        if .Hours.StartTime <= $now then
            "\(.Name): OPEN until \(.Hours.EndTime[0:5])",
            (.Stations[]? |
            " \(.Name):",
            (.Items[]? | "   - \(.Name)"))
        else
            "\(.Name): UPCOMING - opens at \(.Hours.StartTime[0:5])"
        end')
    if [ -z "$MENU" ]; then
        echo "No more meals today"
    else
        echo "$MENU"
    fi
done	
