#!/usr/bin/env bash
# Get a user profile with the ScrapeBadger GitHub Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/profile.sh
# Docs: https://docs.scrapebadger.com/github/profiles

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/github/profiles/torvalds" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
