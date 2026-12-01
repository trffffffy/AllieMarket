#!/bin/zsh
MINUTE=$(date +%M)
REMAINING=$((25 - (10#$MINUTE % 25)))
PROGRESS=$(awk "BEGIN { printf \"%.2f\", (25 - $REMAINING) / 25.0 }")
cat <<JSON
{
  "title": "Pomodoro Focus",
  "subtitle": "${REMAINING}m remaining in current block",
  "satelliteActive": true,
  "satelliteProgress": ${PROGRESS},
  "components": [
    { "type": "metric", "label": "Remaining", "value": "${REMAINING} min", "accentHex": "#F97316" },
    { "type": "progress", "label": "Focus Block", "value": ${PROGRESS}, "total": 1.0, "accentHex": "#F97316" }
  ]
}
JSON
