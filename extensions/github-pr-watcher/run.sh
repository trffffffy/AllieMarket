#!/bin/zsh
cat <<'JSON'
{
  "title": "GitHub PR Watcher",
  "subtitle": "Ready to connect your repo",
  "satelliteActive": false,
  "components": [
    { "type": "badge", "text": "GitHub Ready", "colorHex": "#38BDF8" },
    { "type": "button", "title": "Open GitHub", "urlString": "https://github.com/pulls", "systemImage": "safari" }
  ]
}
JSON
