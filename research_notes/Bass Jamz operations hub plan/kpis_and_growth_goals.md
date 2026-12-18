# KPIs, Analytics and Growth-Goal Frameworks for a UK Bass Music Event Brand (Bass Jamz ops hub)

Research date: 18 Dec 2026. All benchmarks are dated where the source gives a date. Scope: KPI catalogue (definitions, formulas, benchmarks, visualisation) and goal-tracking frameworks for a 4–10 person team selling through Skiddle.

Note on method: ~19 search/scrape calls. Public, citable benchmark data for **UK club-night ticketing** (sales curves, no-show rates, sell-through) is very thin. Platform reports from Skiddle, DICE, Fatsoma, Ticket Tailor and See Tickets did not surface in searches. The strongest hard data found was for **merch (atVenu)** and **social engagement (Hootsuite, Rival IQ, Zernio)**. Formulas in the "Inferences" sections are standard industry definitions written up for the app spec. They are not quotes from a source.

---

## 1. Ticketing KPIs: sell-through, pacing curves, tiers, conversion, sources, repeat buyers

### Takeaway
No published "normal" ticket sales curve exists for club events. Sources say the most useful benchmark is the brand's **own past events**, so the hub should save a cumulative sales curve for every event and overlay it on the live one. UK promoters report a strong shift to last-minute buying, with anecdotal claims that 70–90% of sales land in the final 48 hours. Pacing alerts therefore need to cope with a back-loaded curve.

### Cited Findings
- A typical event sales curve has "3 broad periods: an initial launch period, a quieter middle stage and a final increase as the event approaches" (Nov 2026). — [Otayo, O'Culture Insight](https://otayo.com/oculture-insight-can-you-tell-early-if-an-event-is-going-to-perform-well/)
- Same source: "there is no published universal 'normal' ticket-sales curve for concerts… the most useful benchmark may not be another producer's event. It may be your own previous ones." It also warns against rules like "we should have sold 50% by now". — [Otayo](https://otayo.com/oculture-insight-can-you-tell-early-if-an-event-is-going-to-perform-well/)
- **Sales velocity** is defined as tickets sold per day (or per hour at launch), tracked alongside the cumulative % of inventory sold. The key question is "is that pace changing?" — [Otayo](https://otayo.com/oculture-insight-can-you-tell-early-if-an-event-is-going-to-perform-well/)
- The **first 48 hours** after on-sale are flagged as a key early-signal window. Watch event-page traffic, announcement-email engagement and early bookings as well as raw sales. — [Otayo (citing a 2026 guide)](https://otayo.com/oculture-insight-can-you-tell-early-if-an-event-is-going-to-perform-well/)
- **Traffic vs purchases**: high page views with low purchases means a conversion problem. Low views with high conversion means a reach problem. Modern ticketing analytics separate page visits, orders and tickets sold. — [Otayo](https://otayo.com/oculture-insight-can-you-tell-early-if-an-event-is-going-to-perform-well/)
- **Tier/category performance**: which categories move first (early bird, VIP vs regular) shows what the audience values. A tier that stalls while others sell points to a problem with that tier, not the whole event. — [Otayo](https://otayo.com/oculture-insight-can-you-tell-early-if-an-event-is-going-to-perform-well/)
- **Marketing response attribution**: check whether sales moved after the announcement, an artist video, an email or a paid social burst. — [Otayo](https://otayo.com/oculture-insight-can-you-tell-early-if-an-event-is-going-to-perform-well/)
- UK promoter sentiment (Nov 2025): "More people are buying tickets on the day instead of in advance… When 70–90% of ticket sales come in the final 48 hours, it becomes almost impossible to plan: staffing, artist fees, marketing, even whether the night can run at all." **Anecdotal promoter claim from a UK grassroots brand's social post, not measured data.** — [RADIATE Music (@radiatemusicuk) Instagram, 19 Nov 2025](https://www.instagram.com/p/DRPah8zDAXd/)
- Older claim: "In 2019, studies found less than 20% of event attendees paying for admission bought tickets at the gate". This is a secondary Medium post and the underlying study is not named, so treat it as weak. — [Medium / partybunny](https://medium.com/@partybunny/ticket-purchasing-trends-0e9b8e7ead8a)
- No-show benchmark for **free/registration** events: "only 40–60% of event registrants actually attend". This applies to free sign-ups, **not** paid club tickets. — [EventX](https://eventx.io/blog/reduce-event-registration-no-shows)
- UK market context: the NTIA/NielsenIQ (CGA) Night Time Economy Market Monitor recorded a **net loss of 350 night-time venues in H1 2026**, more than 13 a week. The causes given are rising costs and changing consumer habits (published Oct 2026). — [Institute of Licensing](https://instituteoflicensing.org/network-news/britains-night-time-economy-shrinks-by-350-venues-in-six-months-new-data-shows/)
- UK policy: on 19 Nov 2025 the UK announced that reselling tickets above face value will be made illegal, with fines up to 10% of global turnover. NTIA says the government is fast-tracking the legislation. — [311 Institute](https://www.311institute.com/starburst-centre/trend/crackdown-on-ticket-touting-and-resale-markups/); [NTIA LinkedIn](https://www.linkedin.com/posts/night-time-industries-association_government-fast-tracking-ticket-touting-legislation-activity-7534316481728294912-0iXg)

### Inferences
**Ticketing KPI catalogue (proposed definitions and visualisations for the hub):**

| KPI | Formula / definition | Suggested visual | Notes / target-setting |
|---|---|---|---|
| Sell-through % (capacity utilisation) | tickets sold ÷ sellable capacity (excl. comps/guestlist) ×100 | Progress ring or bullet bar per event; heatmap across the season | Target per event type. Sell-outs are a key brand-heat signal. |
| Attendance % (scan-in rate) | tickets scanned ÷ tickets sold ×100. No-show % = 1 − scan-in rate | Single stat on the post-event report; trend line across events | Measure from Skiddle door-scan data. No paid-club benchmark found, so build your own baseline. |
| Gross ticket revenue | Σ face value sold (show booking fees separately) | Stat tile + cumulative area chart | |
| Net ticket revenue | gross − platform fees − VAT − refunds | Stat tile | Use for P&L, not for bragging. |
| Average ticket price (ATP) | net (or gross) ticket revenue ÷ paid tickets | Stat tile; compare by tier | |
| Average order value (AOV) | ticket revenue ÷ number of orders | Stat tile | Tickets per order = tickets ÷ orders, a group-buying signal. |
| Sales velocity | tickets sold per day (rolling 7-day avg) | Column chart by day with on-sale/announcement markers | Annotate with marketing actions to attribute spikes. |
| Pacing vs comparable | cumulative % sold at T-minus-N days vs median of the last 3–5 comparable events at the same T-minus-N | **Cumulative pacing curve** (x = days to event, counting down; y = % of capacity), live event vs ghost lines of past events + a shaded band | The core chart of the ticketing dashboard. |
| Forecast final sales | current sold ÷ historical median "share sold by T-minus-N" | Projected dashed line to the event date | Simple ratio method. Its accuracy improves as history builds. |
| % sold in first 24h / 48h of on-sale | tickets sold in first 24h ÷ final tickets sold | Stat per event; scatter of first-48h % vs final sell-through | An early-demand signal (Otayo's 48h window). |
| Final-week / final-48h share | tickets sold in last 7 days (or 48h) ÷ final total | Stacked bar per event | Measures the late-buying trend RADIATE describes. Tracking it over time shows whether early-bird incentives work. |
| Tier progression | per tier: sold ÷ allocation, date sold out, days on sale | Gantt or step chart of tier release/sell-out dates; stacked bar of revenue by tier | Flag tiers that stall. |
| Event-page conversion rate | orders ÷ unique event-page visitors ×100 | Funnel: impressions → page views → checkout starts → orders | Needs Skiddle page-view data or UTM/GA4 on your own site. |
| Sales by source / tracking link / rep | tickets and revenue per tracking link or promoter-rep code | Ranked horizontal bar; leaderboard for reps | Skiddle rep and tracking-link capability not verified in this research (see Gaps). |
| Repeat attendee rate | buyers this event who bought ≥1 previous Bass Jamz event ÷ total buyers | Stat + trend; cohort retention grid | Needs buyer-level export (email as key). |
| Buyer geography | buyers by postcode area / city | Map or ranked bar | Informs new-city expansion goals. |
| Buyer age / gender | distribution where the platform provides it | Histogram | Optional. Depends on data available. |

- A back-loaded curve (the reported 70–90% in the final 48h) means early-window pacing alerts will often fire falsely. Alert thresholds should be set against the brand's own historical curve at the same T-minus-N, not a straight line from on-sale to capacity.
- Because the UK venue base is shrinking (−350 venues in H1 2026), a "sell-through %" goal is more meaningful than raw ticket counts. Venue capacity may change from event to event.

### Gaps
- **No Skiddle, DICE, Fatsoma, Ticket Tailor, Eventbrite or See Tickets published report** with club-night sales-timing curves, average sell-through, or no-show rates surfaced in searches. I found no reliable published benchmark for "% of club tickets sold in the final week".
- No paid-ticket no-show / scan-in benchmark for UK club nights was found. The 40–60% figure applies to free registrations only.
- **Skiddle promoter tooling (tracking links, rep codes, sales API, scan data export) could not be verified**. The search on this returned nothing relevant. Another researcher, or direct Skiddle docs, should confirm which data can be pulled automatically and which must be CSV-imported.
- No benchmark found for the event-page → purchase conversion rate on ticketing platforms.

---

## 2. Event financial KPIs

### Takeaway
I found no public UK club-promoter benchmarks for artist fee %, bar spend per head or break-even. The hub should calculate these from each event's own budget-vs-actual P&L. Generic paid-social ROAS benchmarks run ~2:1–4:1 for e-commerce. These cannot be directly transferred to ticket sales.

### Cited Findings
- General ROAS ranges "anywhere from 2:1 to 4:1". Google Ads average is often cited at ~2:1 (2026 guide, e-commerce oriented). — [UpROAS](https://www.uproas.io/blog/roas-benchmarks)
- Meta Ads ROAS by industry ranges from 1.82x (Food, Beverage & Pet) to 4.17x (Home & Lifestyle) (2026). Events/entertainment is not separately reported in the snippet. — [Lebesgue](https://lebesgue.io/facebook-ads/meta-ads-benchmarks-by-industry-and-aov)
- 2026 e-commerce paid social costs: Meta CPC ~$0.70 and CPM ~$14.19; TikTok CPM ~$13.26. — [Madgicx](https://madgicx.com/blog/social-media-advertising-cost)
- Meta reported higher ad prices in Q1 2025 (revenue up 16% YoY; ad impressions +5%, average price per ad up). — [The Keyword](https://www.thekeyword.co/news/meta-beats-q1-2025-revenue-estimates-as-ad-prices-and-impressions-rise)
- UK operators face "rising costs, changing consumer habits and a challenging operating environment" (NTIA/CGA, Oct 2026). — [Institute of Licensing](https://instituteoflicensing.org/network-news/britains-night-time-economy-shrinks-by-350-venues-in-six-months-new-data-shows/)

### Inferences
**Event P&L KPI catalogue:**

| KPI | Formula | Visual |
|---|---|---|
| Break-even tickets | fixed costs (venue hire + artist fees + production + security + marketing) ÷ (net revenue per ticket + expected secondary profit per head) | Horizontal line on the pacing chart ("break-even line"); stat "X tickets to break-even" |
| Break-even % of capacity | break-even tickets ÷ capacity | Bullet chart |
| Gross revenue | tickets + bar share/deal + merch + sponsorship | Stacked bar by revenue stream |
| Net profit per event | total revenue − total costs | Waterfall chart (revenue → each cost bucket → profit) |
| Profit margin % | net profit ÷ total revenue | Stat + trend line across events |
| Profit per head | net profit ÷ attendees (scanned) | Stat; compare across events/venues |
| Artist fees as % of revenue | total talent costs (fees + travel + hotel + rider) ÷ total revenue | Stat with a target band; bar across events |
| Secondary spend per head | (bar share + merch + cloakroom etc. received by promoter) ÷ attendees | Stat |
| Marketing cost per ticket (CAC) | paid marketing spend ÷ tickets sold (or ÷ tickets attributed to paid) | Stat; bar by channel |
| ROAS | revenue attributed to ads ÷ ad spend | Stat per campaign; table by platform (Meta/TikTok) |
| Budget variance | actual − budget per cost line | Table with red/green deltas |

- Because ticket CAC depends on ticket price, a ROAS target should come from the event's margin. Break-even ROAS = 1 ÷ contribution margin %. Using e-commerce averages is not appropriate.
- Revenue from bar deals depends on how each venue deal is set up (door split, bar %, hire fee). The data model needs a per-event "deal type" field.

### Gaps
- No public UK benchmarks found for promoter artist-fee % of revenue, bar spend per head at club nights, or typical club-night margins.
- No events/ticketing-specific Meta or TikTok ROAS or cost-per-purchase benchmark found.

---

## 3. Merch KPIs

### Takeaway
atVenu publishes strong 2025–2026 live-merch benchmarks. About **21% of attendees buy merch**, average spend is **~$10.24–$10.33 per head**, and small rooms (<500 cap) do best at **$11.86/head**. Most sales come from **the top 3 items (63%)**. These map directly onto merch KPIs for the hub. One caveat: the data is mostly US artist tours, not promoter-brand club nights.

### Cited Findings
- Definition: "Merch $/head = Merch sales ÷ attendance". "Share of fans buying = Fans who bought ÷ attendance". "Spend per buyer = Merch sales ÷ fans who bought". $/head = share buying × spend per buyer. — [atVenu: How to increase merch per caps](https://www.atvenu.com/post/how-to-increase-merch-per-caps-at-concerts)
- Average merch $/head: $8.79 (2023) → $9.90 (2024) → **$10.24 (2025)** → $10.33 (Jan–Sep 2026). — [atVenu Year in Review 2025](https://www.atvenu.com/year-in-review); [atVenu per-caps guide](https://www.atvenu.com/post/how-to-increase-merch-per-caps-at-concerts)
- Share of fans buying merch: **20% (2023), 21% (2024, 2025, Jan–Sep 2026)**. — [atVenu per-caps guide](https://www.atvenu.com/post/how-to-increase-merch-per-caps-at-concerts); [atVenu mid-year 2026](https://www.atvenu.com/post/mid-year-venue-merchandise-insights-how-fan-spending-is-evolving)
- $/head by capacity, 2025 vs 2024: **Under 500: $11.86 (+10%)**; 500–1.5K: $10.83 (+15%); 1.5K–3K: $10.28 (+17%); 3K–5K: $8.39 (−3%); 5K–10K: $8.95; 10K–15K: $10.62; 15K+: $10.75 (−9%). — [atVenu per-caps guide](https://www.atvenu.com/post/how-to-increase-merch-per-caps-at-concerts)
- An earlier atVenu 2025 update noted **EDM** among the genres with double-digit $/head gains in 2025. — [atVenu: Updated look at artist merch trends 2025](https://www.atvenu.com/post/an-updated-look-at-artist-merch-trends)
- Top 3 items = **63% of gross merch sales** (2025), up from 50% (2019). Longer product lines did not earn more per head. — [atVenu: How much merch to bring](https://www.atvenu.com/post/how-much-merch-to-bring-on-tour)
- T-shirts = 56% of items sold (2025). Just over half of tees sold were black (51.83%). — [atVenu per-caps guide](https://www.atvenu.com/post/how-to-increase-merch-per-caps-at-concerts); [atVenu: How much merch](https://www.atvenu.com/post/how-much-merch-to-bring-on-tour)
- Stock formulas: "Sold = count in + adds − comps − count out"; "Size share = units sold in one size ÷ all units sold of that item"; "Sell-through = Units sold ÷ (count in + adds)". Reorder by the size shares actually sold. — [atVenu: How much merch](https://www.atvenu.com/post/how-much-merch-to-bring-on-tour)
- Average nightly merch revenue for a single show (<1,500 cap) in 2024: $6,342 (artist tours). — [atVenu Year in Review](https://www.atvenu.com/year-in-review)
- atVenu's 2026 outlook: with purchase rates flat at 21%, growth will come from "more buying moments" rather than higher prices. — [atVenu mid-year 2026](https://www.atvenu.com/post/mid-year-venue-merchandise-insights-how-fan-spending-is-evolving)
- Venue-run merch can take 30–50% off the top (artist anecdote). — [Threads post](https://www.threads.com/@tittybats/post/DeHtsjyFWuz/generally-that-happens-because-venues-are-running-merch-and-artists-lose-off/)

### Inferences
**Merch KPI catalogue:**

| KPI | Formula | Visual |
|---|---|---|
| Merch attach rate (on-night) | on-night merch buyers (transactions) ÷ scanned attendees | Stat vs 21% atVenu reference line |
| Merch revenue per attendee ($/head → £/head) | on-night merch revenue ÷ attendees | Stat; bar across events |
| Spend per buyer | merch revenue ÷ buyers | Stat |
| Online vs on-night split | online store revenue ÷ total merch revenue | Donut or 100% stacked bar by month |
| Sell-through per SKU/size | units sold ÷ (count in + adds) | Table with conditional colour; bar per SKU |
| Margin per product | (price − unit cost − fees) ÷ price | Table; scatter of margin vs units sold |
| Stock on hand / weeks of cover | current units; units ÷ avg weekly sales | Table with low-stock alert |
| Top-3 concentration | revenue from top 3 SKUs ÷ total | Pareto chart |

- Use atVenu's figures as **directional reference lines only**. They come from US artist tours with an artist fanbase, whereas a promoter brand's club-night merch is likely to have a lower attach rate (unverified). Bass Jamz should set its own baseline over the first 3–5 events.
- atVenu's <500-cap figure ($11.86/head) is the nearest analogue for small club rooms.

### Gaps
- No UK- or promoter-brand-specific merch attach rate found. No electronic/bass-specific $/head figure was found (only the statement that EDM grew double digits).
- No Shopify music-merch conversion or AOV benchmark was retrieved.

---

## 4. Website / digital KPIs (visits, sources, click-through, email/SMS, Laylo)

### Takeaway
Searches found little benchmark data here. The KPI set should centre on a funnel (site/IG bio visits → event page → ticket click-out → purchase) and on growth of owned audiences (email/SMS/Laylo RSVPs). The brand will need to set its own baselines.

### Cited Findings
- Ticketing analytics should separate "page visits, orders and tickets sold" to diagnose reach versus conversion problems. Announcement-email engagement is one of the 48-hour early signals. — [Otayo](https://otayo.com/oculture-insight-can-you-tell-early-if-an-event-is-going-to-perform-well/)
- Eventbrite defines "page views" as the number of times an event page was loaded, an indicator of interest. — [Databox metric library](https://databox.com/metric-library/metrics/eventbrite/page-views)
- Before on-sale, promoters should know comparable events' pricing and their own past data on price sensitivity. — [Glistrr](https://www.glistrr.com/blog/what-event-organisers-should-track-before-tickets-go-on-sale)

### Inferences
| KPI | Formula | Visual |
|---|---|---|
| Website sessions / users | GA4 | Line chart, weekly, with event markers |
| Traffic by source | sessions by channel (organic social, paid social, email, direct, search, referral e.g. RA/Skiddle) | Stacked area or ranked bar |
| Ticket click-through rate | clicks on "Buy tickets" (outbound to Skiddle) ÷ event page views | Funnel step |
| Email list size and growth % | subscribers end − start ÷ start | Line + MoM % stat |
| Email open / click rate | per campaign | Table; sparkline |
| SMS list size / click rate | per campaign | Table |
| Laylo RSVPs / drop conversions | RSVPs per drop; RSVP → purchase % | Bar per drop |
| Owned-audience total | email + SMS + Laylo unique contacts | Headline stat (candidate North Star input) |

- Outbound clicks to Skiddle are only measurable on your own site via GA4 outbound-link events or UTM-tagged links. Skiddle tracking links (if available) would close the loop from click to purchase.

### Gaps
- No 2025–2026 benchmarks found for event/music email open/click rates, SMS, or Laylo RSVP→purchase conversion. Laylo-specific data was not searched successfully.

---

## 5. Social media KPIs and engagement benchmarks (Instagram, TikTok, 2025–2026)

### Takeaway
Published engagement benchmarks **disagree by an order of magnitude** because they use different denominators (followers vs reach vs views) and different samples. The hub must state which formula it uses and compare the brand against itself first. Rough reference points: Hootsuite 2026 (by followers, best content type) gives media & entertainment **Instagram 3.2%, Reels 2.7%, TikTok 1.8%**. Zernio 2026 (by views) gives typical **TikTok 7.4% and Instagram 2.3%**. Rival IQ/Socialinsider-style all-brand medians put Instagram at **~0.45–0.5%** by followers.

### Cited Findings
- Engagement rate formulas: by reach = engagements ÷ reach ×100 (best for content quality); by followers = engagements ÷ followers ×100 (used for industry benchmarks); by impressions = engagements ÷ impressions ×100 (for paid). — [Hootsuite, Oct 2026](https://blog.hootsuite.com/average-engagement-rate/)
- Hootsuite 2026 platform bands (by followers): **Instagram** low <2.5%, average 4.2%, good 5–7%, exceptional >7%. **TikTok** low <1%, average 1.5%, good 2.5–4%, exceptional >4%. Facebook average 2.9%; X 1.8%. — [Hootsuite](https://blog.hootsuite.com/average-engagement-rate/)
- Hootsuite 2026 **media & entertainment**: Instagram 3.2%, Instagram Reels 2.7%, TikTok 1.8%, Facebook 2.6%, X 1.7%, LinkedIn 3.4%. Media brands are below average, partly because "high posting volume spreads engagement thinner". — [Hootsuite](https://blog.hootsuite.com/average-engagement-rate/)
- Hootsuite: smaller accounts tend to post higher percentages, so compare against similar-sized accounts. — [Hootsuite](https://blog.hootsuite.com/average-engagement-rate/)
- Zernio 2026 (engagement as % of **views**, median customer, measured 2 weeks after posting): **TikTok typical 7.4%, top-25% 12.8%+**; **Instagram typical 2.3%, top-25% 4.4%+**. Posting more costs each post a little: TikTok −6.3%, Instagram −4.9%. — [Zernio TikTok benchmarks 2026](https://zernio.com/social-report/tiktok)
- 2026 social benchmark post (appears to be from a Socialinsider-style report; the original report was not verified): TikTok engagement up 49% YoY to **3.70%**, Instagram holds **0.48%**, Facebook 0.15%, X 0.12%. — [Instagram post summarising 2026 benchmark](https://www.instagram.com/p/DV-4qbAFkH_/)
- Instagram organic engagement **0.45% (down 24.1% YoY)** and TikTok **2.50%** (2026 compilation, varied sources). Reels account for >46% of time spent on Instagram. — [Madgicx, Jan 2026](https://madgicx.com/blog/industry-benchmarks-for-social-media)
- Hootsuite's 2025 report put a good cross-platform engagement rate at **1.4–2.8%**. — [Madgicx citing Hootsuite](https://madgicx.com/blog/industry-benchmarks-for-social-media)
- Rival IQ 2025 report (Feb 2025; 14 industries, 2,100 brands): every platform saw engagement fall. Facebook −36%, **Instagram −16%, TikTok −34%**, X −48%. On Instagram, carousels beat Reels for engagement. TikTok still outperforms every other platform. Rival IQ calls engagement rate per post "_the_ metric" because it controls for post volume and audience size. — [Rival IQ 2025 Benchmark Report](https://www.rivaliq.com/blog/social-media-industry-benchmark-report/)
- "A 1 to 3 percent engagement rate by reach is now solid for most. Small and mid-size accounts commonly see 4 to 8 percent." (2026) — [SocialBooster](https://socialbooster.io/articles/engagement-rate-benchmarks-2026)

### Inferences
| KPI | Formula | Visual |
|---|---|---|
| Followers (per platform) | count | Multi-line chart, weekly |
| Follower growth rate | (followers end − start) ÷ start ×100 per month | Stat + MoM bar |
| Engagement rate by reach (primary) | (likes + comments + shares + saves) ÷ reach ×100 | Line per platform with reference band |
| Engagement rate by followers (for benchmarking) | engagements ÷ followers ×100 | Stat vs Hootsuite M&E reference |
| Reach / impressions | platform native | Area chart |
| Video views and avg watch time / completion | platform native | Bar per post; top-10 table |
| Saves + shares per post | count, or ÷ reach | Bar; these are high-intent signals |
| Content output cadence | posts per week per platform vs plan | Calendar heatmap + "planned vs published" bar (links to tasks) |
| Social → ticket clicks | link-in-bio / story link clicks with UTM | Funnel step |

- Recommended dashboard references: Instagram ~3% (by followers, M&E, Hootsuite) or ~2.3% (by views, Zernio). TikTok ~1.8% (by followers) or ~7.4% (by views). Always label which denominator is in use.
- A social section should link content tasks (the work-management side of the hub) to post outcomes, so "content output cadence vs plan" is a natural shared KPI between tasks and analytics.

### Gaps
- No music-promoter or nightlife-specific engagement benchmark was found. "Media & entertainment" is the closest industry bucket.
- The Rival IQ per-industry figures are embedded in chart images and were not extractable as text. The Socialinsider 2026 figures were seen only via a secondary social post.

---

## 6. A&R / talent KPIs

### Takeaway
No published framework for promoter-side "artist draw" KPIs was found. These metrics have to be built from the brand's own ticket data (attribution by tracking link or by lineup comparison) combined with streaming/social audience data for artists.

### Cited Findings
- Comparing events with your own history becomes more powerful with more editions: "One event gives you data. Several events give you patterns." — [Otayo](https://otayo.com/oculture-insight-can-you-tell-early-if-an-event-is-going-to-perform-well/)
- Data providers exist for artist audience tracking: Spotify chart and stream data by artist (kworb) and RA artist profiles/upcoming dates. These were surfaced as structured data tools in search; this is capability evidence only, with no figures. — [kworb.net](https://kworb.net/); [Resident Advisor](https://ra.co/)

### Inferences
| KPI | Formula | Visual |
|---|---|---|
| Artist draw (attributed tickets) | tickets via artist-specific tracking link/code; or sales uplift in the 72h after artist announcement vs baseline velocity | Bar per artist; annotated velocity chart |
| Cost per head per artist | total artist cost (fee + travel + hotel + rider) ÷ attributed tickets (or ÷ total attendees for headliners) | Ranked table; scatter of fee vs draw |
| Headliner fee as % of gross | headliner cost ÷ gross revenue | Stat per event |
| Artist audience growth | Spotify monthly listeners / IG / TikTok followers over time | Sparkline per roster/pipeline artist |
| Pipeline stage counts | artists by stage: scouting → contacted → offer → confirmed → played → rebook | Kanban + funnel chart |
| Rebook score | post-event rating (crowd response, draw, professionalism) | 1–5 score in artist CRM |
| Emerging-artist share | % of lineup slots to emerging/local artists | Stat per quarter (ties to a growth/community OKR) |

### Gaps
- No industry benchmark found for promoter-measured artist draw or cost-per-head per artist.

---

## 7. Goal frameworks: OKRs vs SMART vs North Star for a small creative business

### Takeaway
Searches returned only secondary sources on OKRs. The well-known Google practice is quarterly OKRs graded 0–1, with a "sweet spot" of 0.6–0.7 for stretch goals. For a 4–10 person events team, a light hybrid fits best: **one North Star metric**, **2–3 company OKRs per quarter** (each with 2–4 measurable key results), and **SMART goals** for individual or department targets. Tasks link to key results, and KRs link to live KPIs.

### Cited Findings
- Google OKR grading: "The 'sweet spot' for an OKR grade is .6–.7; if someone consistently gets 1.0, their OKRs aren't ambitious enough. Low grades shouldn't be [punished]…" (secondary summary of Google's approach). — [iChrisTaylor: How Google sets goals](https://ichristaylor.com/digital-marketing/how-google-sets-goals-okrs/)
- Example measurable key results in the Google style: "Achieve a Net Promoter Score (NPS) of 70 or above by the end of the quarter", "Reduce customer support response time to less than 24 hours". — [JOP: OKR methodology Google](https://www.getjop.com/blog/okr-methodology-google)
- Quarterly OKR reviews assess progress, extract insights and realign. — [Peoplebox](https://www.peoplebox.ai/blog/quarterly-review-of-okrs/)
- Common OKR failure modes include overwhelm, missed goals and messy reviews. Simplifying is recommended. — [PeopleForce](https://peopleforce.io/blog/make-okrs-work-from-overwhelm-to-clarity)

### Inferences
**Recommended framework for Bass Jamz:**
- **North Star metric** (one number that captures delivered value and growth). Candidates:
  - (a) *Total paid attendees per quarter*. Simple, and it drives revenue, merch and brand.
  - (b) *Repeat attendees per quarter*. Captures community and loyalty.
  - (c) *Average sell-through %* across events. Normalises for venue size.
  - Recommendation: total paid attendees, with sell-through % as the health guardrail.
- **Quarterly company OKRs** (max 3), each with 2–4 KRs auto-fed by KPIs where possible. Examples:
  - O1 "Make every Bass Jamz night a sell-out." KR: average sell-through ≥85%; ≥2 of 4 events sold out; ≥35% of tickets sold before the final week (counters late buying).
  - O2 "Build an owned audience we don't rent from algorithms." KR: mailing list from N to N×1.3; Laylo RSVPs per drop ≥X; repeat attendee rate ≥30%.
  - O3 "Grow the brand beyond the home city." KR: run 1 test event in a new city at ≥60% sell-through; 15% of buyers from outside the home postcode area.
  - O4 "Make merch a real revenue line." KR: on-night attach rate ≥10%; £/head ≥£4; online merch revenue £X.
  - O5 "Social growth." KR: IG followers +20% QoQ; engagement-by-reach ≥4%; 3 Reels/TikToks per week published (cadence linked to tasks).
  - **Note:** the specific numbers above are illustrative placeholders, not researched benchmarks. Set them from the brand's own baselines.
- **SMART goals** for department or individual objectives, e.g. "Socials lead publishes 12 short-form videos by 31 March".
- **Linking**: Objective → Key Results (each bound to a KPI query with start, target and current values, auto-progress %) → Initiatives/Projects → Tasks (with due dates, owners, sector tags: Gigs, Social, A&R, Merch).
- **Cadence**: weekly 15-minute KPI check-in (dashboard review + confidence score per KR); monthly sector review; quarterly OKR grading (0–1, aim for 0.6–0.7 on stretch goals) + retro + set the next quarter; annual goals and North Star target.
- Grading features for the app: auto-grade = (current − start) ÷ (target − start), capped 0–1, plus a manual confidence score (on track / at risk / off track).

### Gaps
- The primary Google re:Work OKR guide, What Matters and Perdoo pages were not fetched. Grading guidance is from secondary summaries.
- No published case studies of OKR use by small event promoters were found.

---

## 8. Dashboard design for small teams: headline metrics and alerts

### Takeaway
Use a home dashboard of ~6–8 headline tiles focused on **upcoming events' pacing vs history**, plus revenue, owned audience, social and goal progress. Add rule-based alerts that compare live pacing against the brand's own past curves at the same days-to-event.

### Cited Findings
- Producers should monitor sales while there's still time to act. "The value is being able to make decisions while there is still time to change something." — [Otayo](https://otayo.com/oculture-insight-can-you-tell-early-if-an-event-is-going-to-perform-well/)
- Strong early demand also needs management: a category close to selling out, door staff and scanners, and whether marketing spend should continue. — [Otayo](https://otayo.com/oculture-insight-can-you-tell-early-if-an-event-is-going-to-perform-well/)
- Engagement dips often show before follower or conversion dips, acting as an "early warning system". — [Hootsuite](https://blog.hootsuite.com/average-engagement-rate/)

### Inferences
**Proposed home dashboard (6–8 headline items):**
1. **Next event pacing card**: % sold vs capacity, a delta vs the median of comparable past events at the same T-minus-N (e.g. "−18% vs usual"), days to go, and tickets to break-even.
2. **Upcoming events strip**: a mini pacing sparkline + sell-through ring for each announced event.
3. **Revenue this quarter**: tickets + merch + other vs target (bullet chart).
4. **North Star**: paid attendees this quarter vs goal.
5. **Owned audience**: email + SMS + Laylo total, with 30-day growth %.
6. **Social pulse**: total followers + 30-day engagement-by-reach vs the brand's own 90-day average.
7. **OKR progress**: 2–3 objective bars with KR traffic lights.
8. **Tasks due / overdue** by sector (links into the work-management side).

**Alert rules (configurable):**
- Pacing: "Event X is ≥20% behind the median of the last N comparable events at T-minus-D" (suppress or soften inside the final 7 days, given the late-buying pattern).
- Velocity drop: "7-day avg sales down ≥40% vs prior 7 days" (outside the launch week).
- Tier: "Tier Y ≥90% sold, so schedule the next release" / "Tier Y stalled: <5 sales in 72h".
- Break-even: "Event X has crossed break-even" (positive alert) / "T-minus-7 and <60% of break-even tickets sold".
- Sell-out risk/opportunity: "Projected sell-out ≥7 days before event, so consider price or capacity."
- Merch stock: "SKU/size sell-through ≥80% with N events remaining."
- Social: "Engagement-by-reach ≤50% of 90-day average for 2 weeks"; "Posting cadence below plan this week."
- Goals: "KR confidence set to off-track" / "KR progress <25% at mid-quarter."
- Delivery: in-app + email/Slack/WhatsApp digest. Weekly Monday summary email for the team.
- Charting: use the cumulative pacing curve with ghost lines of past events as the hero chart. Waterfall for event P&L. Funnel for page → checkout → purchase. Bullet charts for goal progress. Keep stat tiles to a value + delta + sparkline.

### Gaps
- No specific published research on dashboard design for small events teams was retrieved. These recommendations combine general dashboard practice with the cited ticketing guidance.
