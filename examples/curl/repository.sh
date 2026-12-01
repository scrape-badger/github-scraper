#!/usr/bin/env bash
# Get a repository with the ScrapeBadger GitHub Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/repository.sh
# Docs: https://docs.scrapebadger.com/github/repositories

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/github/repositories/react/react" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
