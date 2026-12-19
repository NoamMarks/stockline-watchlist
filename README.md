# Stockline

A private, browser-based stock watchlist. Cloudflare Workers and D1 serve the application. Finnhub provides market data; optionally connect Tradytics for consensus EPS estimates.

## Browser-only deployment

[![Deploy to Cloudflare](https://deploy.workers.cloudflare.com/button)](https://deploy.workers.cloudflare.com/?url=https://github.com/NoamMarks/stockline-watchlist)

Deploy on your own Cloudflare Free account. Do not put passwords, provider keys, settings exports or other personal files in the repository or its commit history.

1. Open the deploy link in Safari, sign in to Cloudflare, and connect a free GitHub account. The Cloudflare setup form should show a Worker name, a D1 database, and the secret fields. Keep Workers on Free; no paid domain or subscription is needed.
2. In the Cloudflare form, choose a unique, generated password of at least 20 characters for **STOCKLINE_PASSWORD**, paste your free Finnhub API key into **FINNHUB_TOKEN**, and paste your free Tradytics API key into **TRADYTICS_TOKEN** or enter `skip`. Save the password in your password manager, not in GitHub. Leave the other values as shown and tap **Deploy**. Cloudflare should show the build and then your `workers.dev` URL.
3. Open that URL. Stockline asks for the same password and opens the watchlist. If migrating, export the old watchlist from **Settings → Export settings**, then use **Settings → Import settings** on the new URL. Keep the old site until you verify the backup restored correctly.
4. In Safari, tap **Share → Add to Home Screen → Open as Web App → Add**. Look for the Stockline icon on your Home Screen.

The first sign-in uses the password from Cloudflare over HTTPS to authorize initialization. The browser derives a salted verifier; after initialization the app accepts only the derived proof on future sign-ins. After checking that a subsequent sign-in succeeds, the bootstrap secret is no longer needed and can optionally be removed in Cloudflare. The source repository contains only secret names and empty examples.

## How automated deployment works

The Wrangler config deliberately omits the account-specific D1 ID. Cloudflare deploys using its normal deploy command; Stockline initializes the database schema on the first browser visit. If an existing Cloudflare build reports a D1 permission error, do not upgrade the plan: its build token may need **D1: Edit** for this account, or the deployment form must provision the D1 binding explicitly.

## Last earnings report

Stockline shows published report dates (actual EPS or revenue present), not dates with estimates only. Finnhub Free covers roughly the past month; the optional Tradytics key with the **market** scope adds up to 180 days of US calendar coverage. Keep **research** on the same key for Forward P/E. Missing verified dates remain blank. The two Tradytics features share the same free request limits.

## Free-plan limits

Cloudflare Workers Free has 100,000 requests/day and 10 ms CPU/request; D1 Free includes 5 million rows read/day, 100,000 rows written/day and 5 GB of total storage. Workers Builds Free includes 3,000 build minutes/month. Finnhub Free allows 60 calls/min; Tradytics Free allows 5 calls/min and 50 answered calls/day. None of the configured services is a timed trial. Free quotas and pricing are controlled by the providers, and the app does not enable paid tiers.
