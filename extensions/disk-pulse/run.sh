#!/bin/zsh
AVAIL=$(df -H / | awk 'NR==2 {print $4}')
CAP=$(df -H / | awk 'NR==2 {print $5}')
UPTIME=$(uptime | sed 's/.*up \([^,]*\),.*/\1/')
cat <<JSON
{
  "title": "Disk & Uptime",
  "subtitle": "Macintosh HD",
  "satelliteActive": false,
  "components": [
    { "type": "metric", "label": "Available", "value": "${AVAIL}", "accentHex": "#22C55E" },
    { "type": "metric", "label": "Used", "value": "${CAP}", "accentHex": "#F59E0B" },
    { "type": "metric", "label": "Uptime", "value": "${UPTIME}", "accentHex": "#38BDF8" }
  ]
}
JSON
