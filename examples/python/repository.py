"""Get a repository with the ScrapeBadger GitHub Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/repository.py
Docs: https://docs.scrapebadger.com/github/repositories
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

owner = "react"
repo = "react"

response = requests.get(
    f"https://scrapebadger.com/v1/github/repositories/{owner}/{repo}",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
