#!/usr/bin/env bash
# List a user's starred repositories with the ScrapeBadger GitHub Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/profile-stars.sh
# Docs: https://docs.scrapebadger.com/github/profiles

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/github/profiles/sindresorhus" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'tab=stars'
