# Data Sources & APIs for the Bass Jamz Operations Hub (UK music event brand) — research as of 18 Dec 2026

> Scope note for the report writer: each section ends with a **verdict** ("automate via API" / "semi-automate via CSV/email import" / "manual entry"). Items marked *[unverified – prior knowledge]* in the Gaps sections were NOT confirmed by a source during this research session and should be checked or flagged before being presented as fact. Some official docs (developer.spotify.com, promotioncentre.co.uk via WebFetch) were blocked by the research sandbox's network policy; promotioncentre.co.uk was read via an alternate scraper.

## 1. Skiddle (ticketing — HIGHEST PRIORITY): API, webhooks, promoter reporting, exports, pixels, reps, Zapier

### Takeaway
Skiddle has **no official promoter/organiser sales API, no webhooks and no official Zapier/Make integration** found; its only public API is a read-only, non-commercial, event-listings API. Promoter sales data is available only inside the Promotion Centre (reports, View Orders, Ticket Sales Breakdown) as **CSV exports and scheduled email reports (default 9am & 4pm)** — so the realistic verdict is **"semi-automate via CSV/email import"**, with on-site tracking pixels/GA4 and Skiddle campaign tags providing attribution data.

### Cited Findings
**Public Skiddle API (events listings only)**
- "The Skiddle API is read only. The API is for non-commercial use only." All requests need an API key (free, apply at skiddle.com/api/join.php). Skiddle "monitor[s] all requests and reserve[s] the right to rate-limit or block any excessive requests. Limits may change at any time." A PHP SDK and wiki are on GitHub. — [Skiddle API page](https://www.skiddle.com/api/)
- The GitHub wiki lists sections for Authentication and retrieving **Events, Venues, Artists** only — nothing about orders/sales; the web-api repository was **archived on 30 April 2024** and is read-only. — [Skiddle web-api wiki (GitHub)](https://github.com/Skiddle/web-api/wiki)
- A third-party integrator states (checked 31 Oct 2026) that "Skiddle has a public events API, still in beta and for non-commercial use only, but no official MCP server… It lists events for apps and sites." — [Glama listing for Cotlet Skiddle connector](https://glama.ai/mcp/servers/cotlet-connect/skiddle-mcp)

**Promoter-side data (Promotion Centre)**
- Skiddle sends ticket reports "at 9 am and 4 pm daily throughout the week" by default; timing is customisable in the Promotion Centre. — [Skiddle Experts: Customer Data and Analytics (Promotion Centre blog, 6 Mar 2024)](https://promotioncentre.co.uk/blog/skiddle-experts-customer-data-and-analytics/)
- The "Ticket Sales Breakdown" report covers tickets sold, revenue, sales by ticket type (e.g., GA, VIP), sales by period (date/time) and **sales by demographic (e.g., age, location)**. — [same, 6 Mar 2024](https://promotioncentre.co.uk/blog/skiddle-experts-customer-data-and-analytics/)
- "View Orders" shows Order ID, order date/time, customer name, order total "and many more factors". Both Ticket Sales Breakdown (filtered by timeframe) and View Orders can be **exported as CSV**. — [same](https://promotioncentre.co.uk/blog/skiddle-experts-customer-data-and-analytics/)
- Postcode analysis is an intended use (e.g., spotting many Leeds-postcode buyers for a Sheffield event to target marketing). — [same](https://promotioncentre.co.uk/blog/skiddle-experts-customer-data-and-analytics/)
- A newer "Ticket Sales Report" lets promoters review sales by event or by ticket and download as CSV. Customer exports from View Orders are one row per ticket and contain all customer data; promoters must filter for marketing opt-ins themselves. — [Skiddle help: Customer Marketing Report](https://help.promotioncentre.co.uk/en/articles/9362785-customer-marketing-report); [Skiddle help: How do I get in touch with customers](https://help.promotioncentre.co.uk/en/articles/9362929-how-do-i-get-in-touch-with-customers-and-see-who-is-coming-to-my-event) (details via search summary)
- Checkout survey questions can be added to collect extra data; post-event email surveys also exist. — [Skiddle Experts blog](https://promotioncentre.co.uk/blog/skiddle-experts-customer-data-and-analytics/); [Skiddle help: Checkout Questions](https://help.promotioncentre.co.uk/en/articles/9362828-checkout-questions)
- E-flyers (email to opted-in customers) report sent count, delivered %, bounced %, complaints %, generated sales and clicks. — [Skiddle Experts blog](https://promotioncentre.co.uk/blog/skiddle-experts-customer-data-and-analytics/)

**Tracking / attribution**
- Skiddle supports **Google Ads, Google Analytics, Facebook (Meta), Snapchat and TikTok pixels**, added per event under Promotion > Tracking. Events sent include Facebook ViewContent/AddToCart/Purchase and GA page_view/begin_checkout/purchase. — [Skiddle help: Tracking Pixels](https://help.promotioncentre.co.uk/en/articles/9362852-tracking-pixels)
- The Meta dataset (pixel) must be shared with Skiddle's Business Manager as a partner. — [Skiddle help: How to share your Facebook Dataset (Pixel) with Skiddle](https://help.promotioncentre.co.uk/en/articles/9362814-how-to-share-your-facebook-dataset-pixel-with-skiddle)
- Skiddle sends purchases to Meta server-side via **Conversions API**; "all sales from all channels will be sent to Facebook"; Skiddle's testing found browser-pixel conversion reporting "may be between 10-30% lower than actual purchases". — [Skiddle blog: An update to Facebook API conversions](https://promotioncentre.co.uk/blog/an-update-to-facebook-api-conversions/)
- "Remind Me" sign-ups (pre-sale email/SMS reminders) can be tracked as a Meta **Lead** event. — [Skiddle help: Tracking Remind Me sign-ups with the Meta Dataset](https://help.promotioncentre.co.uk/en/articles/9362781-tracking-remind-me-sign-ups-with-the-meta-dataset-pixel); [Skiddle help: How does Remind Me work](https://help.promotioncentre.co.uk/en/articles/9362850-how-does-remind-me-work)
- **Reps**: managed under Promotion > Manage Reps; reps get personal referral links, can share a link to the whole programme of events (2022 update) with commission attributed per sale; rep page shows sales and earnings per event. — [Skiddle help: How to become a rep](https://help.skiddle.com/en/articles/6912231-how-to-become-a-rep); [Promotion Centre blog: How reps and referrals help drive higher sales](https://promotioncentre.co.uk/blog/how-reps-and-referrals-help-drive-higher-sales/)
- **Campaign Tags**: tagged links attribute sales to a tag, with stats in the Promotion Centre; usable where the Rep system can't be (rep system not usable alongside Stripe payments). — [Skiddle help: How do I use campaign tags](https://help.promotioncentre.co.uk/en/articles/9363281-how-do-i-use-campaign-tags)

**Automation workarounds**
- Searches found **no official Skiddle Zapier, Make or Mailchimp integration**; Apify actors for Skiddle scrape public listings only. — [Apify Skiddle events actor](https://apify.com/bakos_bence/skiddle-events)
- Cotlet.dev (independent, "not affiliated with Skiddle Ltd") offers an MCP connector that drives a real signed-in browser session against the new Promotion Centre (app.promotioncentre.co.uk) to read ticket sales, orders, guestlists, discount codes; "you need no Skiddle API key"; Customer Data permission is needed for order details. This is browser automation, i.e. effectively screen-scraping. — [Glama: Skiddle MCP Server by cotlet-connect](https://glama.ai/mcp/servers/cotlet-connect/skiddle-mcp)
- Comparison: Billetto offers an official v3 API with orders, attendees, financials and webhooks, whereas Skiddle does not — [Glama Cotlet listing (Billetto description)](https://glama.ai/mcp/servers/cotlet-connect/skiddle-mcp)

**UK GDPR**
- Promoters must sign a GDPR-compliant privacy policy to use customer data for marketing; they may email customers for marketing ONLY if the customer opted in; independent emails to non-opted-in customers must relate solely to the event in question. — [Skiddle Experts blog (6 Mar 2024)](https://promotioncentre.co.uk/blog/skiddle-experts-customer-data-and-analytics/)

### Inferences
- **Verdict: semi-automate via CSV/email import.** Best practical pipeline: (a) staff export the Ticket Sales Breakdown/View Orders CSV (or forward the twice-daily email report) into the hub; (b) hub parses the CSV with a column-mapping importer and dedupes by Order ID; (c) optionally a dedicated inbox (e.g. Gmail API/Postmark inbound) ingests Skiddle's scheduled report emails automatically. Also store aggregate-only snapshots (tickets per tier per day) to build sales-velocity curves.
- Attribution in the hub should come from GA4/Meta (via Skiddle pixels) plus Skiddle campaign tags/rep links — encode tag names per channel (IG bio, TikTok, flyer QR, each rep) and import tag stats.
- The Skiddle public API could still be used (non-commercial terms permitting — check with Skiddle) to auto-populate the hub's gig list (event names, dates, venue, ticket link), but not sales.
- Browser-automation scraping (Cotlet or a custom Playwright script) is possible but fragile and likely against Skiddle terms; recommend asking the Skiddle account manager whether a partner/reporting API or scheduled CSV-to-email exists before building it.
- UK GDPR: to minimise risk, the hub should import aggregates (counts, revenue, postcode district/outward code, age band) by default and only store buyer PII for opted-in customers, with retention limits, role-based access, and a record of lawful basis. Bass Jamz would be a controller for any buyer data it exports and stores.

### Gaps
- Exact CSV column list for current (2025–26 "new Promotion Centre", app.promotioncentre.co.uk) exports was not confirmed; the main data-fields article is from March 2024.
- Whether Skiddle offers a private partner API to larger promoters on request — no public evidence either way; must ask Skiddle.
- Skiddle public API rate limits are unpublished ("may change at any time").
- Whether the twice-daily email report includes an attachment (CSV) or just body text — not confirmed.

## 2. Merch: Shopify, Big Cartel, Bandcamp, Printful/Printify/Teemill, Square/SumUp/Zettle

### Takeaway
Online merch on **Shopify** and on-the-night card sales on **SumUp** or **Zettle** can be fully automated via official APIs (OAuth scopes, transaction-history endpoints, webhooks/push). Square has APIs but some reporting endpoints' UK availability is unconfirmed. Bandcamp/Big Cartel/print-on-demand were not verified this session.

### Cited Findings
- **Shopify**: GraphQL Admin API rate limits are per app+store; a single query may not exceed cost 1,000 points. — [Shopify.dev: GraphQL Admin API rate limits](https://shopify.dev/docs/apps/build/apis/graphql-admin/rate-limits)
- Shopify restore rates reported as 100 points/s (Standard), 200 (Advanced), 1,000 (Plus); other secondary sources cite lower (50/s) figures — treat as conflicting, check official page. — [bulkflow.io](https://bulkflow.io/blog/shopify-api-rate-limits/); [no7software (2026)](https://no7software.co.uk/blog/shopify-graphql-admin-api-rate-limits-production)
- Shopify GraphQL throttling returns a THROTTLED error rather than HTTP 429; webhooks are push and don't count against rate limits; Bulk Operations recommended for backfills. — [adapters.io](https://adapters.io/blog/shopify-api-rate-limits); [michaeldishmon.com](https://michaeldishmon.com/writing/shopify-admin-api-rate-limits) (secondary)
- **SumUp**: `GET /v2.1/merchants/{merchant_code}/transactions/history` lists transaction history with filters for payment type, status, date range; paginated via links; supports `changes_since` for incremental sync; requires OAuth scope `transactions.history` or `transactions.read`. — [SumUp developer: List transactions](https://developer.sumup.com/api/transactions/list/); [SumUp REST API](https://developer.sumup.com/api/)
- **Zettle (PayPal)**: Purchase API is read-only; `GET /purchases/v2`; purchases up to 3 years old; paging via `lastPurchaseHash`; start/end date filters; scope `READ:PURCHASE`. Real-time via Pusher API `PurchaseCreated` event. — [Zettle Purchase API overview](https://developer.zettle.com/docs/api/purchase/overview); [Fetch a list of purchases](https://developer.zettle.com/docs/api/purchase/user-guides/fetch-purchases/fetch-a-list-of-purchases); [Pusher API overview](https://developer.zettle.com/docs/api/pusher/overview)
- **Square**: Commerce APIs cover orders/payments; a Reporting API and Cash Drawer API are listed on Square's non-UK pages; UK dashboard reporting includes sales summary/trends. — [Square UK help: sales summary reports](https://squareup.com/help/gb/en/article/6291-api-dashboard-reporting); [Square Commerce API](https://developer.squareup.com/docs/commerce); [Square API reference](https://developer.squareup.com/reference/square)

### Inferences
- **Verdicts:** Shopify — automate via API (orders/create webhook + nightly reconciliation). SumUp/Zettle — automate via API (poll with `changes_since` / date range after each gig; tag transactions to an event by date/time window). Square — automate via API (Orders/Payments); confirm UK Reporting API availability. Big Cartel/Bandcamp/print-on-demand — see gaps; default to CSV import if unconfirmed.
- For on-the-night merch, the hub should map POS transactions to a gig by device/location + event start–end time, giving "merch spend per head" (merch revenue ÷ scanned attendees).

### Gaps
- *[unverified – prior knowledge]* Big Cartel has had a limited/legacy API (historically read-only for products/orders, partner-oriented); Bandcamp's API is restricted to labels/partners ("Sales Report" and "Merch Orders" APIs via client credentials, access by request); Printful and Printify both have REST APIs with orders and webhooks (personal access tokens); Teemill has a limited API focused on product creation. None verified this session.
- Shopify per-plan official numbers not captured from the official page.
- Square Reporting API UK availability unconfirmed.

## 3. Website analytics: GA4 Data API, Plausible, Umami, Vercel Analytics

### Takeaway
**GA4 Data API** (free, service-account auth, generous token quotas) is the default choice and pairs with Skiddle's GA pixel for checkout funnels; **Plausible Stats API v2** is a simple privacy-friendly alternative. Verdict: **automate via API** for GA4/Plausible; Umami and Vercel not verified this session.

### Cited Findings
- GA4 Data API quotas (standard property): ~200,000 core tokens/day and 40,000/hour per property; 10 concurrent requests; plus a 14,000 tokens/hour per-project-per-property bucket (common cause of 429 RESOURCE_EXHAUSTED); Analytics 360 is 10× higher. — [OWOX: GA4 Data API limits](https://www.owox.com/blog/articles/google-analytics-api-comparison); [busyless: GA4 Data API token quotas](https://busyless.space/seo-apis/ga4-data-api) (secondary; one older page cites 1,250/hour — conflicting, likely outdated)
- runReport returns up to 250,000 rows per call (10,000 default); simple requests cost ~10 tokens or fewer. — [tallkarol GA4 Data API guide](https://www.tallkarol.com/knowledge-base/ga4-data-api-guide); [keepersdigital](https://keepersdigital.com/en-ca/resources/paid-search/ga4-api-data-extraction/) (secondary)
- **Plausible**: Stats API v2 is a single POST `/api/v2/query` with JSON body (`site_id`, `metrics`, `date_range`, optional `dimensions`, `filters`); Bearer API key created under account settings (shown once); v1 GET endpoints are legacy. — [Plausible Stats API reference](https://plausible.io/docs/stats-api)
- Plausible default rate limit reported as 600 requests/hour per key; some sources describe Stats API as a paid-plan feature. — [marketingskills.directory](https://marketingskills.directory/apis/plausible-stats-api/) (secondary)

### Inferences
- **Verdict: automate via API.** For GA4 use a Google Cloud service account added as Viewer on the property; pull daily: sessions, users, source/medium, landing pages, and events like `begin_checkout`/`purchase` (if Skiddle GA tag fires into the same property). Cache daily in the hub DB — the quota is ample for a 4–10 person team.
- Caveat: Skiddle checkout happens on skiddle.com, so GA4 purchase events depend on Skiddle's per-event GA tracking configured by the promoter.

### Gaps
- Official Google quota page not directly read (numbers from secondary sources, consistent with each other).
- *[unverified – prior knowledge]* Umami exposes a REST API (`/api/websites/:id/stats`, `/pageviews`, `/metrics`) with bearer token (self-hosted login token or Umami Cloud API key); Vercel Web Analytics has no well-documented public read API for exporting data (Drains/export may exist on paid plans) — verify before recommending.

## 4. Social: Instagram, Facebook Pages, TikTok, YouTube, X; Meta Ads Insights

### Takeaway
Instagram insights are obtainable for **your own professional (Business/Creator) account with Standard Access and no App Review**; metrics changed heavily in 2025–26 (impressions/plays → **views**). TikTok organic insights come via the **TikTok API for Business (Accounts API)** with access application and 24–48h lag. **X is now pay-per-use (no free tier since Feb 2026)**, so it should be manual or skipped. Verdicts: Instagram/Facebook — automate via API; TikTok — automate via API if Business API access granted, else manual/CSV; X — manual entry; YouTube — automate via API (unverified detail).

### Cited Findings
**Instagram / Meta**
- Two login paths: Business Login for Instagram (instagram_business_* permissions, **no Facebook Page required**) vs Facebook Login for Business (instagram_* + Page permissions; IG professional account must be linked to a Page). An app can use one or the other, not both. — [Meta: Instagram Platform overview](https://developers.facebook.com/documentation/instagram-platform/overview); [singhamandeep: Instagram Login vs Facebook Login 2026](https://singhamandeep.com/instagram-api-instagram-login-vs-facebook-login/)
- Standard Access serves accounts with a role on your app (fine for your own account) and needs no App Review; Advanced Access (other people's accounts) requires App Review + Business Verification. — [onlysocial: Instagram App Review 2026](https://onlysocial.io/instagram-app-review/); [singhamandeep: Advanced Access approval](https://singhamandeep.com/instagram-api-advanced-access-approval/)
- Insights permission name is `instagram_business_manage_insights` (Instagram Login) or `instagram_manage_insights` (Facebook Login); older short scope names (e.g. `business_basic`) deprecated 27 Jan 2025. — [getphyllo: Instagram API permissions](https://www.getphyllo.com/post/instagram-api-permissions-scopes); [dmpop: permissions 2026](https://www.dmpop.com/instagram-api-permissions)
- Graph API v22.0 deprecated `impressions` (media & account), `plays`, `clips_replays_count`, `ig_reels_aggregated_all_plays_count`, applying to all versions from 21 April 2025; impressions on media created on/after 2 July 2024 return errors. **`views`** replaces them; `reach` remains (unique accounts); don't splice old impressions with new views series. — [Sked Social: What's changing in Insights](https://help.skedsocial.com/whats-changing-in-your-facebook-and-instagram-insights); [frameos.studio 2026](https://frameos.studio/blog/how-to-read-instagram-insights) (secondary)
- v25.0 (Feb 2026) flagged legacy reach/impressions/3-second view metrics for deprecation; one source says Post/Page Reach, Video Impressions, Story Impressions were retired June 2026 (replaced by Media Views/Viewers); v26.0 changes apply to all versions from 27 Oct 2026. — [superdirector](https://superdirector.app/how-to/what-happens-when-meta-retires-reach-and-impressions-metrics); [social9: Graph API v26](https://social9.com/news/meta-graph-api-v26-changes-all-versions-october-27-2026) (single secondary sources — verify)
- Media-level metrics include views, reach, likes, comments, saved, shares, reposts; account level includes follower demographics; insights can lag up to 48 hours. — [octospark: what the API gives you](https://octospark.ai/blog/instagram-analytics-tools/); [postzen Instagram Graph API guide 2026](https://www.postzen.dev/blog/instagram-api-integration-guide) (secondary)

**TikTok**
- Display API gives lifetime counts (views, likes, comments, shares); reach and watch time live in the **Accounts API on TikTok API for Business**, which needs its own access application. — [outstand: TikTok API pricing 2026](https://www.outstand.so/blog/tiktok-api-pricing)
- Business video list returns per-post video_views, reach, likes, comments, shares, favorites, total/average time watched, full_video_watched_rate, new_followers, profile_views (some need extra permissions); `/business/get/` returns daily profile metrics; insights update T+24–48h; video_views mixes organic and paid. — [TikTok API for Business: Get post data of a TikTok account](https://business-api.tiktok.com/portal/docs/get-post-data-of-a-tiktok-account/v1.3); [Adverity TikTok Business fields](https://docs.adverity.com/reference/connectors/connector-tiktok-business.html)

**X (Twitter)**
- Since 6 Feb 2026, pay-per-use is the default with no free tier; approx. $0.005/post read, $0.010/user read, $0.015/post created; 3M post-read monthly cap; Basic ($200/mo) closed to new customers and reportedly retired mid-2026. Figures conflict between sources (e.g. 2M cap, $0.001 owned-post reads). — [Blotato: X API pricing Dec 2026](https://www.blotato.com/blog/twitter-api-pricing); [postproxy.dev](https://postproxy.dev/blog/x-api-pricing-2026/); [socialcrawl.dev](https://www.socialcrawl.dev/blog/x-twitter-api-2026) (all secondary)

### Inferences
- **Instagram/Facebook: automate via API** — build one Meta app in Development/Standard mode with the Bass Jamz team as app roles; use Instagram Login (no Page needed) unless Facebook Page insights and Meta Ads data are also wanted, in which case Facebook Login for Business covers IG + Page + Ads in one token. Use long-lived tokens/system-user token via Business Manager to avoid 60-day expiry chores.
- Store metrics as daily snapshots keyed by metric name + API version, since Meta renames metrics yearly.
- **TikTok:** apply for TikTok API for Business Accounts API; fallback is manual weekly entry or CSV from TikTok Studio.
- **X:** manual entry of follower count weekly (cost of API not justified for a small brand); posting cost $0.015/post if ever needed.

### Gaps
- *[unverified – prior knowledge]* **Meta Marketing API Ads Insights** (`/act_{ad_account_id}/insights`) gives spend, impressions, clicks, CPM, purchases/ROAS from pixel, needs `ads_read` — Standard access sufficient for own ad accounts. Not verified this session.
- *[unverified – prior knowledge]* **Facebook Page Insights** via Graph API `/{page-id}/insights` with `read_insights` + Page token; metrics also being migrated to "views".
- *[unverified – prior knowledge]* **YouTube Analytics API** (OAuth, channel owner) gives views, watch time, subscribers gained/lost; YouTube Data API v3 gives public subscriber/view counts with 10,000 units/day default quota; both free.
- *[unverified – prior knowledge]* **TikTok Research API** is restricted to academic/non-profit researchers (not applicable to Bass Jamz).
- TikTok Business API cost: no authoritative source found (believed free but gated).
- Official Meta changelog for the June 2026 reach retirement not read directly.

## 5. Music / A&R: Spotify, SoundCloud, YouTube, Chartmetric/Songstats/Soundcharts, Resident Advisor, Beatport

### Takeaway
**Spotify's Web API no longer returns artist `followers` or `popularity`** (removed in the February 2026 changes for Development Mode apps; Dev Mode also now requires Premium and caps apps at 5 users), so it is no longer a usable free source for artist growth tracking. For A&R growth data, the realistic options are a **paid aggregator (Soundcharts API from ~$50/mo, Chartmetric API from ~$350/mo; Songstats quote-only)** or **manual entry**. Beatport and RA have no open API.

### Cited Findings
- Spotify Dev Mode changes: new apps from 11 Feb 2026, existing Dev Mode apps migrated 9 Mar 2026; Dev Mode requires the owner to have Premium and caps apps at 5 users (down from 25); Extended Quota Mode apps unaffected by migration. — [TechCrunch, 6 Feb 2026](https://techcrunch.com/2026/02/06/spotify-changes-developer-mode-api-to-require-premium-accounts-limits-test-users/); [Spotify: February 2026 migration guide](https://developer.spotify.com/documentation/web-api/tutorials/february-2026-migration-guide)
- February 2026 changelog lists artist **`followers`** and **`popularity`** fields as removed, plus Get Several Artists (`GET /artists`), follow/unfollow endpoints; artist top tracks and new releases endpoints also deprecated. — [Spotify Web API Changelog – February 2026](https://developer.spotify.com/documentation/web-api/tutorials/february-2026-migration-guide); [GitHub PR noting removal of popularity & followers from Artist object](https://github.com/NovaLux12/spotify-mcp-server/pull/1002); [rspotify issue #550](https://github.com/ramsayleung/rspotify/issues/550)
- One third-party source claims only Extended Quota apps still receive `followers` — unverified. — (search summary; see [vorplabs: Spotify API changes 2026](https://vorplabs.com/agent-tools/spotify-api-changes))
- July 2026: Client ID limit raised 1 → 25 per developer account; quota now counted per developer account. — [Spotify blog: Web API quota updates for Development Mode (23 Jul 2026)](https://developer.spotify.com/blog/2026-07-23-web-api-quota-updates)
- **SoundCloud**: a third-party guide says self-service app registration reopened 18 May 2026 for **Artist Pro** subscribers (soundcloud.com/you/apps), OAuth 2.1; 2025 access was via manual review. — [crawlfeed.dev: SoundCloud API in 2026](https://crawlfeed.dev/blog/soundcloud-api) (secondary — verify)
- **Beatport**: no self-serve API; v4 API is for "pre-approved licensees"; new applications not openly accepted. — [Sonovault: Beatport API 2026](https://sonovault.now/beatport-api); [beets-beatport4 (PyPI)](https://pypi.org/project/beets-beatport4/)
- **Chartmetric** API reported from ~$350/month (tiers $350/$600/$1,200/$2,000 or $0.01/credit); **Soundcharts** API from $50/month for 10,000 queries (another source says $250/mo for 500k — conflicting), Soundcharts single-artist plan $10/mo; **Songstats** API price unpublished (contact sales), artist plan €9.99/mo annual. — [themusic.tech: Chartmetric review 2026](https://themusic.tech/company/chartmetric); [themusic.tech: Soundcharts review 2026](https://themusic.tech/company/soundcharts); [orphiq comparison](https://orphiq.com/resources/music-analytics-platforms-compared) (secondary)
- **Resident Advisor**: no public API found in searches. — (no source; see Gaps)

### Inferences
- **Verdicts:** Spotify — automate via API only for catalogue metadata (artist name/image/genres where still returned, links); **manual entry or aggregator** for followers/monthly listeners. Soundcharts/Chartmetric — automate via API if budget allows (Soundcharts' entry API tier is the most affordable for tracking a shortlist of DJs/acts). Beatport, RA — manual entry (links + notes in A&R records). SoundCloud — automate via API only if someone holds Artist Pro; otherwise manual.
- A&R module should treat external metrics as optional enrichments on an artist record (manual fields: fee, agent, RA link, last booked, crowd draw from Skiddle data for nights they played).

### Gaps
- Status of single `GET /artists/{id}` endpoint and whether Extended Quota apps keep followers/popularity — official page blocked by sandbox network; unverified.
- Official Chartmetric/Soundcharts/Songstats pricing pages not read directly.
- Resident Advisor: no evidence of any public/promoter API; RA Pro promoter tools' export options unknown.
- *[unverified – prior knowledge]* YouTube Data API v3 public channel stats (subscribers, views) work with an API key at no cost — useful for artist YouTube growth.

## 6. Email / SMS marketing: Mailchimp, Klaviyo, Laylo

### Takeaway
**Laylo's public API is minimal (GraphQL, one mutation to subscribe a fan; public keys can't list Drops)** — so Laylo RSVP/drop stats need manual entry or CSV export. Mailchimp/Klaviyo were not verified this session but are generally known to have full reporting APIs.

### Cited Findings
- Laylo API is GraphQL with one mutation, `subscribeToUser`; passing a `productId` records the signup as an RSVP/conversion in that Drop's analytics; public API keys cannot list Drops. — [Laylo docs: APIs and Integrations](https://docs.laylo.com/en/articles/6520155-apis-and-integrations)
- Laylo has inbound integrations/webhooks from ticketing platforms (e.g. Tixr, Tixel) and a partner Node SDK. — [Laylo help: Tixr](https://help.laylo.com/Tixr-33a23cdfc615810c8d5beb9d609e2bfe); [Laylo Integrations](https://laylo.com/integrations); [laylo-partner-node (GitHub)](https://github.com/Laylo/laylo-partner-node)
- Laylo supports pixels/advertising tracking. — [Laylo docs: Pixels & Advertising](https://docs.laylo.com/en/articles/6520295-pixels-advertising)

### Inferences
- **Verdicts:** Laylo — manual entry / CSV (RSVP counts per drop) and use its API only to push hub signups in. Mailchimp/Klaviyo — automate via API (pending verification).
- Skiddle's own E-flyer stats (sent/delivered/clicks/sales) are only in Promotion Centre → manual/CSV.

### Gaps
- *[unverified – prior knowledge]* Mailchimp Marketing API: API key or OAuth; `/reports/{campaign_id}` returns opens, clicks, bounces, unsubscribes; list growth via `/lists/{id}/growth-history`; limit of 10 simultaneous connections per account.
- *[unverified – prior knowledge]* Klaviyo API: private API key; Reporting API endpoints (campaign-values-reports, flow-values-reports) with low steady-state rate limits (e.g. a few requests/minute on reporting endpoints); profile/list counts available.
- Laylo Shopify/Skiddle integration not found; whether Laylo RSVP CSV export exists confirmed only at UI level via [Bandsintown marketplace](https://www.artist.bandsintown.com/integrations/laylo).

## 7. Calendar / Comms: Google Calendar, Slack, WhatsApp Business

### Takeaway
WhatsApp Business Cloud API is viable for reminders but now **per-message priced** (UK utility templates ≈ £0.016, marketing ≈ £0.046); Slack and Google Calendar (unverified this session) are free and simpler for internal task reminders. Verdict: **automate via API** for all three.

### Cited Findings
- WhatsApp: Meta bills per message (replaced conversation pricing); UK marketing template ≈ £0.0458 (≈$0.0635), utility/authentication ≈ £0.0159 (≈$0.022); category decided by template content (promotional wording in a utility template reclassifies to marketing); free-form service replies within 24-hour window free until 1 Oct 2026, then charged beyond first 1,000/number/month. — [whautomate: WhatsApp API pricing UK 2026](https://whautomate.com/whatsapp-business-api-pricing-uk); [everymessage UK pricing 2026](https://everymessage.com/insights/whatsapp-message-types-and-pricing/); [getkanal (Oct 2026)](https://getkanal.com/blog/whatsapp-business-pricing-guide) (secondary; verify on Meta rate card)

### Inferences
- Internal task reminders to 4–10 staff via WhatsApp utility templates would cost pennies per month, but require a Meta Business, verified number and approved templates; Slack incoming webhooks or email are simpler.
- Hub should be the source of truth for tasks and push due dates to a shared Google Calendar (one-way sync) rather than two-way sync.

### Gaps
- *[unverified – prior knowledge]* Google Calendar API: free, OAuth or service account with domain-wide delegation (Workspace), events.insert/watch push notifications; ICS feed export is an even simpler alternative.
- *[unverified – prior knowledge]* Slack: incoming webhooks (free, per-channel URL) or a bot token with chat.postMessage / chat.scheduleMessage for reminders.

## 8. Aggregators: Zapier, Make, n8n; unified social APIs (Ayrshare, Metricool)

### Takeaway
Unified social APIs reduce work but cost: **Ayrshare from ~$149/mo** and **Metricool API only on Advanced/Custom plans**. Because Skiddle has no API/webhooks, Zapier/Make/n8n cannot pull Skiddle sales directly — they are useful only for gluing email-report parsing, Shopify/SumUp webhooks and notifications.

### Cited Findings
- Ayrshare plans reported as Premium $149/mo (1 profile), Launch $299/mo (≤10 profiles), Business $599/mo; sources conflict on which tiers include advanced analytics; an older source cites a $99 tier (likely outdated). — [G2: Ayrshare API pricing 2026](https://www.g2.com/products/ayrshare-api/pricing); [social-api.ai: Ayrshare pricing 2026](https://social-api.ai/blog/ayrshare-pricing-social-media-api-2026)
- Metricool API available on Advanced and Custom plans only (not Free/Starter); auth via `userToken` (header `X-Mc-Auth`); supports exporting stats and scheduling posts. — [Metricool help: API access](https://help.metricool.com/api-access-export-your-metricool-data-to-other-tools-and-automate-tasks-x8ln5); [Metricool basic guide for API integration](https://help.metricool.com/basic-guide-for-api-integration-r97af); [Metricool pricing](https://metricool.com/pricing/)
- No official Skiddle Zapier app found; Apify Skiddle actor (public listings only) can be run from Zapier. — [Apify Skiddle events](https://apify.com/bakos_bence/skiddle-events)

### Inferences
- **Recommended approach for a 4–10 person team:** build direct integrations for the "free & solid" APIs (GA4, Meta IG/FB/Ads, Shopify, SumUp/Zettle, YouTube) with scheduled jobs; use **Metricool** (if they already use it for scheduling) as a single export source for social stats instead of building Meta/TikTok integrations — this sidesteps TikTok Business API access hurdles; keep Skiddle as CSV/email import.
- Self-hosted **n8n** is a cost-effective glue layer (cron + email parsing + webhooks) if the team prefers low-code; otherwise use the app's own background job queue.

### Gaps
- *[unverified – prior knowledge]* Zapier/Make/n8n pricing and whether Metricool's API covers TikTok business stats (Metricool UI does support TikTok) — not verified.
- Metricool Advanced plan current price not captured.

---
### Summary verdict table (for report writer; based on findings above)
| Source | Verdict | Key reason |
|---|---|---|
| Skiddle sales/orders | Semi-automate via CSV/email import | No promoter API/webhooks; CSV exports + 9am/4pm email reports |
| Skiddle public events API | Automate via API (gig list only, check non-commercial terms) | Read-only listings API, key required |
| Skiddle attribution | Automate indirectly (GA4/Meta pixels) + CSV for campaign tags/reps | Pixels per event; tags/rep stats in Promotion Centre |
| Shopify | Automate via API | Admin GraphQL + webhooks |
| SumUp / Zettle | Automate via API | Transaction history / Purchase API, OAuth |
| Square | Automate via API (verify UK reporting) | Orders/Payments APIs |
| Bandcamp / Big Cartel | CSV import (unverified APIs) | Restricted/limited APIs |
| GA4 / Plausible | Automate via API | Free, generous quotas |
| Instagram / Facebook / Meta Ads | Automate via API | Own account, Standard Access, no App Review |
| TikTok | Automate if Business API access granted; else manual/Metricool | Gated access, 24–48h lag |
| X | Manual entry | Pay-per-use only |
| YouTube | Automate via API (unverified detail) | Free Data/Analytics APIs |
| Spotify | Metadata only via API; followers/popularity manual or aggregator | Fields removed Feb 2026 |
| Soundcharts/Chartmetric | Automate via API if budget (~$50–$350+/mo) | Paid |
| Beatport / Resident Advisor | Manual entry | No open API |
| Laylo | Manual/CSV | API only subscribes fans |
| Mailchimp / Klaviyo | Automate via API (unverified detail) | Reporting endpoints |
| WhatsApp / Slack / Google Calendar | Automate via API | Notifications; WhatsApp per-message cost |
