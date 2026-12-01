"""List a user's starred repositories with the ScrapeBadger GitHub Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/profile-stars.py
Docs: https://docs.scrapebadger.com/github/profiles
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

username = "sindresorhus"

response = requests.get(
    f"https://scrapebadger.com/v1/github/profiles/{username}",
    headers={"X-API-Key": API_KEY},
    params={
        "tab": "stars",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
