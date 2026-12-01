// List a user's starred repositories with the ScrapeBadger GitHub Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/profile-stars.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/github/profiles

const username = 'sindresorhus';
const params = new URLSearchParams({
  tab: 'stars',
});

const response = await fetch(`https://scrapebadger.com/v1/github/profiles/${encodeURIComponent(username)}?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
