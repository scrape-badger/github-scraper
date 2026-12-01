#!/usr/bin/env bash
# List a profile's repositories with the ScrapeBadger GitHub Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/profile-repositories.sh
# Docs: https://docs.scrapebadger.com/github/profiles

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/github/profiles/microsoft" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'tab=repositories' \
  --data-urlencode 'page=1'
