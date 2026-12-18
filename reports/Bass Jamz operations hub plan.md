# Run every Bass Jamz night from one hub

Bass Jamz should build its hub around **the event as the central record**, not around a generic task list. Each gig should generate its own dated tasks across every sector from reusable templates keyed to the event date. It should carry its own budget, break-even point and artist payment deadlines, and it should show live ticket pacing against the brand's own past nights. Goals and analytics then sit on top of that event spine. The research points this way for two reasons. The UK late-night sector is contracting fast, with **nightclubs down more than 35% since 2020** ([NTIA](https://ntia.co.uk/28-of-businesses-gone-75000-jobs-lost-ntia-warns-government-is-allowing-its-160bn-night-time-economy-collapse/)). And promoters' recurring failures come from scattered information: settlement errors, missed payment dates, and no history to negotiate with. The biggest technical constraint is Skiddle. It has **no promoter sales API, no webhooks and no Zapier integration**. Its public API is a read-only, non-commercial event-listings feed ([Skiddle API](https://www.skiddle.com/api/)), so sales data must arrive through CSV exports or Skiddle's scheduled email reports. That makes the import pipeline the MVP's critical path. The recommended build is **Next.js + Supabase Pro + shadcn/ui**. It costs about **£35–40 a month** to run. One developer working with AI assistance could ship the MVP in roughly 6–7 weeks and the full four-phase plan in about 15 weeks (an estimated 235–390 hours). Buying instead means paying **$1,080–2,400 a year for 10 seats** of Notion, ClickUp or monday.com ([WorkVib](https://workvib.com/blog/project-management-software-pricing-2026)), and those tools still would not handle Skiddle pacing, break-even or settlement. Social publishing, fan messaging and rep tracking should stay in tools that already do them well (Buffer or Metricool, Laylo, Skiddle). The hub should link to them rather than rebuild them.

## A shrinking night economy makes each event's margin the thing to protect

The commercial backdrop sets the hub's priorities. NTIA/NIQ data for 2025 shows late-night venues down 4.1% in a single year. The late-night economy is **28.2% smaller than before COVID**, and real-terms night-time spending is 10% below 2019 ([NTIA, Feb 2026](https://ntia.co.uk/28-of-businesses-gone-75000-jobs-lost-ntia-warns-government-is-allowing-its-160bn-night-time-economy-collapse/)). A further **net 350 night-time venues closed in H1 2026** ([Institute of Licensing](https://instituteoflicensing.org/network-news/britains-night-time-economy-shrinks-by-350-venues-in-six-months-new-data-shows/)). The Music Venue Trust puts the average grassroots venue margin at about **0.5%** ([The Telegraph](https://www.telegraph.co.uk/business/2025/12/26/rise-of-the-supertour-leaves-small-venues-struggling/)). One working UK promoter quoted in the PRS Foundation's 2025 Early Career Promoter Guide describes "a decline in casual ticket sales and the need for higher ticket prices to cover rising costs". The guide's bluntest warning is that "you realise you've sold out an event and still lost money" ([PRS Foundation ECP Guide](https://prsfoundation.com/wp-content/uploads/2025/11/ECPF-ToolKit-19-Nov-HowTo_A4_MagFormat.pdf)). For Bass Jamz, then, analytics should mainly help the team decide, while there is still time to act, whether a night will cover its costs.

The operational pain is consistent across sources. Promoters lose time switching between calendar, email, spreadsheets and ticketing dashboards. They make **settlement errors from re-keying ticketing reports into P&Ls**. They hit disputes because "numbers lived in someone's personal spreadsheet". And they have **no historical context when negotiating**, because past show data is buried in old emails ([Prism.fm](https://prism.fm/blog/venue-insights/what-to-look-for-in-music-promoter-tools/), a vendor source). Agents judge promoters on their track record and **on paying on time**. "Being late in paying them will be a black mark against your name" ([PRS ECP Guide](https://prsfoundation.com/wp-content/uploads/2025/11/ECPF-ToolKit-19-Nov-HowTo_A4_MagFormat.pdf)). Each of these problems has a direct software answer: one event record, payment-due reminders generated from the deal, settlement calculated from imported sales, and a running history of every artist's draw and profitability.

### The event lifecycle is regular enough to automate

The strongest single feature finding is that a club event's lifecycle follows **documented lead times**. That means a template can turn "we've confirmed a date" into a dated work plan across every sector. The usual sequence runs: concept and venue hold, budget and break-even, artist offer, contract and deposit, announce, presale and general sale, marketing pushes, production advance and day sheet, show night, settlement and payment, then post-event content and review. The PRS guide gives the anchors. Artist fees are typically **50% on confirmation and 50% on the night or one week after**. Advancing takes **two to three weeks for grassroots shows** and up to three months for larger or international bookings. The venue's technician is introduced to the artist's team two to four weeks out ([PRS ECP Guide](https://prsfoundation.com/wp-content/uploads/2025/11/ECPF-ToolKit-19-Nov-HowTo_A4_MagFormat.pdf)). A UK grassroots marketing plan runs **eight weeks** for a new event, with a less intensive run for an established night. It reveals support acts in weeks 4–5 and spends a £20–50 paid boost about 2–3 weeks out ([GigXchange](https://gigxchange.app/blog/event-promotion)). Social cadence typically rises from 3–4 posts a week early on to 1–2 a day in the final weeks ([Sociallyin](https://sociallyin.com/resources/social-media-strategy-for-events/)).

The table below is a starting "headliner club night" template built from those sources. Every row becomes a task, with an owner role and a section, dated automatically from the event date. When the date moves, the open tasks move with it.

| Offset from event (T) | Task | Sector | Basis |
|---|---|---|---|
| T−12 to −10 wks | Venue hold; budget and break-even; headliner offer | Gigs / Finance | PRS ECP Guide |
| On confirmation | Pay 50% artist deposit; log cancellation deadline | Finance | PRS ECP Guide |
| T−10 to −8 wks | Artwork brief (artist sign-off); Skiddle listing, pixels, rep scheme; presale signup page | Marketing / Social | PRS; Laylo; Skiddle help |
| T−8 wks | Announce, presale, then general sale tier 1 | Marketing | GigXchange; PRS |
| T−6 to −4 wks | Lineup drip, tier changes, rep push, paid ads test phase | Social / Marketing | GigXchange; TickPick |
| T−4 wks | Pacing check against comparable past nights | Analytics | GigXchange; Otayo |
| T−3 to −2 wks | Start advance: rider, tech, travel, guest list; intro venue tech; paid boost | Gigs | PRS ECP Guide |
| T−1 wk | Day sheet out; final-tier push; last-week ad budget; reminders | Gigs / Marketing | PRS; TickPick |
| T−0 | Settlement on the night; live content; merch stand float | Finance / Social / Merch | PRS ECP Guide |
| T+2 days | Photo gallery delivered; thank-you post tagging artists | Content | PRS; nightlife vendors |
| T+7 days | Pay artist balance; highlight reel; sponsor recap | Finance / Content | PRS ECP Guide |
| T+14 days | Aftermovie; post-event review and artist rating | Content / A&R | PRS; synthesis |

A residency night, an international headliner (with a three-month advance) and a festival takeover each need their own template. The data model should treat templates as editable data, not code.

## The MVP must ship the event engine before the dashboards

The feature research across all five areas comes down to one design rule. **Build the shared building blocks once and reuse them in every section.** Those blocks are: dated items tied to an event, an approval workflow, an asset library with rights tags, a registry of tracking links and promo codes, and per-item metrics. Then link out to existing tools that already handle the job: Skiddle for tickets and reps, Buffer or Metricool for publishing, Laylo or Mailchimp for fan messaging, Ads Manager for spend, Shopify for online merch, and Drive for raw files. This matters because a 4–10 person team cannot maintain clones of six SaaS products.

### Gigs and finance carry the highest-value features

The event record should hold the venue, date, capacity, status (idea → hold → confirmed → on-sale → sold-out → done) and Skiddle event ID. It should also link to every booking, task, budget line, file and metric. The **per-event budget** is the feature most directly tied to survival. The PRS guide's worked 200-capacity example lists venue hire, box office, sound engineer, **PRS at 4.2% of ticket income**, cancellation insurance at 2–3%, liability insurance, security, staff, advertising, print, catering, support fee and a **5–10% contingency**, for **total costs of £1,340**. Pessimistic sales of 150 at £20 give £3,000 gross and £2,500 net of VAT. On a versus deal the headliner takes the greater of a £750 guarantee or 80% of the £1,160 left after costs, which is £928 ([PRS ECP Guide](https://prsfoundation.com/wp-content/uploads/2025/11/ECPF-ToolKit-19-Nov-HowTo_A4_MagFormat.pdf)). Running those figures through a break-even formula shows why the hub should do the maths. Costs plus the guarantee come to £2,090. Divided by £16.67 net per ticket, that means the night needs **about 126 tickets, 63% of capacity, just to cover the guarantee**. That threshold belongs as a horizontal line on the event's pacing chart.

Bookings need fields that generic task tools lack. These are the fee and its **"++" extras** (agents quote "fee ++", meaning plus rider, accommodation and travel), deal type (flat or versus), deposit and balance due dates, latest cancellation date, guest-list allocation and set time ([PRS ECP Guide](https://prsfoundation.com/wp-content/uploads/2025/11/ECPF-ToolKit-19-Nov-HowTo_A4_MagFormat.pdf)). Saving a booking should automatically create the deposit and balance payment tasks, so late payment, the reputational risk agents flag most, cannot slip. Later phases add a **shareable day sheet** generated from the advance fields; one UK operator built reusable day-sheet templates precisely to "cut down emails". They also add a **two-column settlement** (offer against actual) that can be sent on the night. Professional tools separate an internal settlement from the artist-facing one ([Prism.fm](https://prism.fm/blog/venue-insights/what-to-look-for-in-music-promoter-tools/)).

### A&R becomes a decision tool once it remembers who drew a crowd

An artist record needs the name or alias, sub-genre, role (resident, support, headliner, emerging), agent and agency, fee range and "++" terms, rider, socials and links, and a status pipeline (scouting → approached → offer → confirmed → played → rebook). The PRS guide tells promoters to "keep updating your artist database" with genre, demographic, cost and contact. What turns this from a contacts list into an A&R tool is **performance history**: tickets sold for each night the artist played, the settlement P&L, and a post-event rebook rating. That covers the reporting need vendors identify: "which agents bring the best margin, and which artists they've lost money on twice" ([Prism.fm](https://prism.fm/blog/venue-insights/what-to-look-for-in-music-promoter-tools/)). External audience data is now harder to get. Spotify **removed artist `followers` and `popularity` from its Web API in February 2026** for Development Mode apps ([Spotify migration guide](https://developer.spotify.com/documentation/web-api/tutorials/february-2026-migration-guide); [TechCrunch](https://techcrunch.com/2026/02/06/spotify-changes-developer-mode-api-to-require-premium-accounts-limits-test-users/)). Artist growth tracking therefore means either manual entry or a paid aggregator, with Soundcharts' API reported from about $50 a month ([themusic.tech](https://themusic.tech/company/soundcharts)). That belongs in a later phase.

### Social and marketing: plan, approve and track in the hub, publish elsewhere

Small-team schedulers already handle publishing well and cheaply. Buffer Team costs about $10–12 per channel per month with unlimited users and approvals, and Metricool Advanced starts around $53 a month with approvals and strong analytics ([SSBCrack, Nov 2026](https://news.ssbcrack.com/best-social-media-scheduling-tools-for-small-teams/)). Rebuilding publishing would mean maintaining integrations with every platform's API for no gain. The hub's social section should instead be a **cross-event content calendar**. Each post slot carries an event link, platform, owner, due date, status (idea → draft → design → awaiting approval → approved → scheduled → posted), linked assets, a caption bank, and the final post URL with its metrics. Campaign templates should generate post slots backwards from the event date, just as gig templates generate tasks. Laylo's advice is to create a signup "drop" at every key moment because **lineup reveals and presales convert best** ([Laylo](https://laylo.com/blog/how-festivals-and-events-use-laylo-to-dominate-ticket-sales)). That suggests a light **drops and presale-code log** per event, not a fan CRM. Fan personal data should stay in Laylo or Mailchimp.

Paid ads deserve their own small tracker, because the working rules are specific and easy to forget. Set a **maximum cost per ticket of about 15–20% of face value**, which works out at roughly £2.25–5 for a £15–25 Bass Jamz ticket. Keep around a fifth of the budget for the final week, because "most tickets sell in the last stretch". And judge spend on your own tracking links rather than Meta's reporting, which over-credits itself (in one example, **60 reported sales against 38 tracked**) ([TickPick, Oct 2026](https://www.tickpick.com/blog/organizer/meta-ads-for-events)). A small events brand cannot feed Meta's purchase optimisation at first. A recurring night, though, builds enough pixel history to switch to it by roughly the fifth or sixth show ([TickPick](https://www.tickpick.com/blog/organizer/meta-ads-for-events)). That makes a **tracking-link and campaign-tag registry**, one unique link per channel, ad, rep and partner, the thread connecting marketing, reps and analytics. Skiddle supports campaign tags that attribute sales and show the stats in the Promotion Centre ([Skiddle help](https://help.promotioncentre.co.uk/en/articles/9363281-how-do-i-use-campaign-tags)).

### Merch, reps, partnerships and content reuse the same machinery

Merch needs product and SKU records (supplier, unit cost, price, margin), a design-approval step that reuses the social approval engine, and a **stock ledger by size and location** (online stock or the stand at event X), with post-event reconciliation. atVenu's formulas give the logic: "Sold = count in + adds − comps − count out", and sell-through = units sold ÷ (count in + adds). Its benchmarks also argue for a narrow range, since the **top three items made 63% of gross merch sales in 2025** ([atVenu](https://www.atvenu.com/post/how-much-merch-to-bring-on-tour)). The research consensus is a hybrid model: print-on-demand for online and untested designs, and small bulk runs of proven core items for the stand ([Printful](https://www.printful.com/blog/print-on-demand-vs-bulk-printing), a vendor source).

Skiddle already runs the rep mechanics. Reps get personal links, can rep a whole brand at once, and earn cash or **points at 10 per £1 of ticket face value**, with rewards issued automatically ([Skiddle help](https://help.skiddle.com/en/articles/6912231-how-to-become-a-rep); [Promotion Centre help](https://help.promotioncentre.co.uk/en/articles/9362839-how-can-reps-earn-points-and-how-are-they-calculated)). Word of mouth dominates this audience: Skiddle cites Fixr data that **97% of 18–24-year-olds hear about events from friends** ([Skiddle blog](https://promotioncentre.co.uk/blog/how-reps-and-referrals-help-drive-higher-sales/)). The hub should therefore manage the people side: a rep roster, per-event targets, asset packs, flyering tasks, and a **season-long leaderboard built from imported rep stats**. It should not try to track referrals itself. Partnerships (mostly drinks brands, such as WKD's 2026 Leeds takeover run with a student promoter ([Grocery Gazette](https://www.grocerygazette.co.uk/2026/05/11/wkd-brings-new-campaign-to-life-with-leeds-nightlife-takeover/))) need a pipeline, a deliverables checklist tied to the campaign timeline, and an auto-assembled post-event recap. That recap is a strong argument for one tool, because it reuses ticket, post and photo data the hub already holds. Content production needs a per-event brief, crew booking, a delivery checklist (nightlife vendors advertise same-night selects and a **full gallery within 48 hours** ([Noctilux](https://noctilux.pages.dev/services/), a vendor claim)), and **rights tags on every asset**. Standard videography agreements default to the creator keeping ownership and granting only a limited licence ([LegalZoom](https://www.legalzoom.com/articles/videography-services-agreement-how-to-guide)), and aftermovie soundtracks need clearing before release.

### Priority matrix

| Section | Feature | Priority | Reason |
|---|---|---|---|
| Core | Event record linking venue, bookings, tasks, files, metrics | **MVP** | Fixes scattered information, the top pain point |
| Core | Tasks: list, Kanban, calendar, "My week", comments, checklists, sector tags | **MVP** | Basic work management |
| Core | Event templates with T-minus offsets that re-date when the event moves | **MVP** | The feature generic tools don't do |
| Core | Daily or overdue email digest | **MVP** | Adoption; low cost |
| Gigs / Finance | Booking record with "++", deal type, deposit, balance and cancellation dates that auto-create payment tasks | **MVP** | Paying on time is the main reputational risk |
| Gigs / Finance | Per-event budget with break-even tickets and versus-deal payout calculator | **MVP** | "Sold out and still lost money" |
| Analytics | Skiddle CSV importer plus pacing chart against target and break-even | **MVP** | Main revenue risk; no API |
| Analytics | Historical import of past Skiddle exports to build comparison curves | **MVP** | Makes pacing meaningful from day one |
| Analytics | GA4, Shopify, POS and Instagram syncs; KPI overview | Phase 2 | Free, solid APIs |
| Goals | North Star plus quarterly OKRs with key results auto-fed by metrics | Phase 2 | Needs metrics first |
| Analytics | Rule-based alerts (pacing, velocity, tier, break-even, stock) | Phase 2 | Needs history and syncs |
| Merch | Products, SKUs, stock ledger by size and location, reconciliation | Phase 2 | Revenue line; simple ledger |
| Core | Installable PWA with web push | Phase 2 | On-night mobile use |
| Social | Content calendar with approvals, caption bank, links to scheduler | Phase 3 | Reuses task engine |
| Marketing | Campaign templates, tracking-link registry, paid-ads tracker, drops log | Phase 3 | Attribution backbone |
| A&R | Artist pipeline board and performance history and rebook score | Phase 3 | Negotiating with data |
| Gigs | Day-sheet generator (share link or PDF); settlement sheet (internal and external) | Phase 3 | Cuts advancing emails; fewer settlement errors |
| Reps | Rep roster, targets, asset packs, imported leaderboard | Phase 3 | Skiddle does the tracking |
| AI | Weekly narrative digest, brief → draft task list, caption drafts | Phase 3 | Under $5/month |
| Partnerships | Partner pipeline, deliverables, auto sponsor recap | Phase 4 | Value grows with data |
| Content | Shoot briefs, crew, delivery checklist, rights-tagged asset index | Phase 4 | Useful, not urgent |
| A&R | Soundcharts or Chartmetric artist growth enrichment | Phase 4 / optional | Paid; Spotify fields gone |
| Skip | Native social publishing, SMS or email sending, fan CRM, rep tracking, ticketing | Never | Specialist tools do it better |

## Pacing against your own history beats any industry benchmark

The most important analytics finding is that **no published "normal" ticket sales curve exists for club events**. Otayo's analysis warns against rules like "we should have sold 50% by now". It says the most useful benchmark is "your own previous ones" ([Otayo](https://otayo.com/oculture-insight-can-you-tell-early-if-an-event-is-going-to-perform-well/)). The available heuristics conflict sharply. One UK plan expects **20–30% of target sold at four weeks out and 50–60% at one week** ([GigXchange](https://gigxchange.app/blog/event-promotion)). Meanwhile a UK grassroots brand reports that **70–90% of sales now land in the final 48 hours** ([RADIATE Music](https://www.instagram.com/p/DRPah8zDAXd/), an anecdotal post). Both may be true for different nights. That is exactly why the hub's **hero chart should be a cumulative pacing curve**: days to event on the x-axis counting down, percentage of capacity on the y-axis, the live event drawn over faint "ghost" lines of comparable past Bass Jamz nights, plus a horizontal break-even line. Importing old Skiddle exports in the MVP lets this work from the first week. Until three to five comparable events exist, the GigXchange figures can serve as placeholders.

The ticketing KPIs worth computing are: sell-through (sold ÷ sellable capacity); sales velocity (seven-day rolling tickets per day, annotated with announcements, as Otayo recommends); share sold in the **first 48 hours after on-sale** as an early signal; final-week share, to measure whether early-bird incentives counter late buying; tier progression, to flag a stalled tier; average ticket price; sales by campaign tag or rep; buyer geography by postcode area; and repeat-attendee rate once buyer-level data allows. Skiddle's Ticket Sales Breakdown already includes sales by ticket type, by period and **by demographic, including age and location** ([Promotion Centre blog](https://promotioncentre.co.uk/blog/skiddle-experts-customer-data-and-analytics/)). Otayo's diagnostic split is worth building in: high page views with low purchases is a conversion problem, while low views with high conversion is a reach problem.

Financial KPIs follow from the budget model. They are break-even tickets, profit per head, artist costs as a share of revenue, marketing cost per ticket, and budget variance by line. Merch KPIs can use atVenu's reference lines, labelled clearly as US artist-tour data. About **21% of attendees buy merch**, average spend was **$10.24 per head in 2025**, and rooms under 500 capacity did best at **$11.86 per head** ([atVenu](https://www.atvenu.com/post/how-to-increase-merch-per-caps-at-concerts)). A promoter brand's club-night attach rate will probably be lower, so Bass Jamz should set its own baseline over its first few events. Social KPIs need one rule: **always label the denominator**. Benchmarks differ by an order of magnitude depending on whether engagement is divided by followers, reach or views. Hootsuite's 2026 media-and-entertainment figures by followers are **Instagram 3.2%, Reels 2.7% and TikTok 1.8%** ([Hootsuite](https://blog.hootsuite.com/average-engagement-rate/)). Zernio's 2026 figures by views are **TikTok 7.4% and Instagram 2.3%** ([Zernio](https://zernio.com/social-report/tiktok)). Rival IQ recorded engagement falling on every platform in its 2025 report ([Rival IQ](https://www.rivaliq.com/blog/social-media-industry-benchmark-report/)). Engagement by reach should be the primary internal metric, and "content published against plan" links the social calendar to its outcomes.

### Home dashboard and alerts

The home screen should show six to eight items. These are: the next event's pacing card (percentage sold, the gap against the median of comparable nights at the same days-out, days to go, tickets to break-even); a strip of upcoming events with sparklines; revenue this quarter against target; the North Star; owned audience (email, SMS and Laylo); a social pulse; OKR progress with traffic lights; and overdue tasks by sector. Alert rules should be configurable. Typical rules: an event running 20% or more behind comparables (softened inside the final week, given late buying); a 40% drop in seven-day velocity; a tier 90% sold, so the next release needs scheduling; break-even crossed; ad budget more than 80% spent before the final week; a merch size more than 80% sold through. The thresholds are design choices, not sourced benchmarks, and should be tuned after the first season.

### A light goals framework fits a ten-person team

The research supports a hybrid over full OKR machinery. Use **one North Star metric**, recommended as total paid attendees per quarter with average sell-through as the guardrail. Add **two or three company OKRs per quarter**, each with two to four key results fed automatically from live metrics. Use SMART goals for individuals. Google-style grading treats **0.6–0.7 as the "sweet spot"** for stretch goals; consistently scoring 1.0 means targets are too soft ([iChrisTaylor](https://ichristaylor.com/digital-marketing/how-google-sets-goals-okrs/)). The hub can auto-grade each key result as (current − start) ÷ (target − start), add a manual confidence flag, and link key results to the tasks that move them. Suitable objectives would be "make every night a sell-out", "build an owned audience", "grow beyond the home city" and "make merch a real revenue line". Their numeric targets must come from Bass Jamz's own baselines, not from the research.

## Skiddle's missing sales API decides the integration plan

Skiddle's only public API is **read-only, non-commercial and limited to events, venues and artists**. Its GitHub repository was **archived in April 2024** ([Skiddle web-api wiki](https://github.com/Skiddle/web-api/wiki)). Promoter sales data lives only in the Promotion Centre. There, the Ticket Sales Breakdown and View Orders can be **exported as CSV**, and ticket reports are emailed by default **at 9am and 4pm daily** ([Promotion Centre blog](https://promotioncentre.co.uk/blog/skiddle-experts-customer-data-and-analytics/)). The practical pipeline is a column-mapping CSV importer that deduplicates by Order ID and stores tier-by-day aggregate snapshots. Optionally, it can add a dedicated inbox that parses the scheduled report emails, once someone confirms whether they carry CSV attachments. A third-party tool (Cotlet) reads Promotion Centre data by driving a signed-in browser session ([Glama listing](https://glama.ai/mcp/servers/cotlet-connect/skiddle-mcp)). That is effectively screen-scraping: fragile, and possibly against Skiddle's terms. It should be a last resort, used only after asking Skiddle directly. For contrast, Billetto offers an official API with orders and webhooks (same source). This is a fact worth knowing if Skiddle's answer is unhelpful, but switching ticketing platforms is a business decision far beyond this project.

Attribution comes from the parts Skiddle does support. Per-event **Google Analytics, Google Ads, Meta, Snapchat and TikTok pixels** fire page-view, checkout and purchase events ([Skiddle help](https://help.promotioncentre.co.uk/en/articles/9362852-tracking-pixels)). Skiddle also sends purchases server-side through Meta's Conversions API, and its own testing found browser-pixel reporting running **10–30% below actual purchases** ([Skiddle blog](https://promotioncentre.co.uk/blog/an-update-to-facebook-api-conversions/)). Campaign tags and rep stats need CSV or manual entry. Buyer data carries UK GDPR obligations. Promoters may market only to opted-in customers ([Promotion Centre blog](https://promotioncentre.co.uk/blog/skiddle-experts-customer-data-and-analytics/)), and View Orders exports contain all customer data and must be filtered by the promoter ([Skiddle help](https://help.promotioncentre.co.uk/en/articles/9362785-customer-marketing-report)). So the hub should **store aggregates by default** (counts, revenue, tier, postcode district, age band) and keep any buyer-level rows behind admin-only access with a retention limit.

| Data source | Verdict | Phase | Notes |
|---|---|---|---|
| Skiddle sales and orders | **Semi-automate: CSV import (+ email-report parsing)** | MVP | No promoter API or webhooks; 9am/4pm reports |
| Skiddle public events API | Automate (gig list only), after confirming non-commercial terms | Phase 2 | Read-only listings; key required ([Skiddle API](https://www.skiddle.com/api/)) |
| Skiddle attribution | Indirect via GA4/Meta pixels; CSV for campaign tags and reps | Phase 2–3 | Pixels set per event |
| Shopify | **Automate via API** (order webhooks + nightly reconciliation) | Phase 2 | Webhooks don't count against rate limits ([Shopify.dev](https://shopify.dev/docs/apps/build/apis/graphql-admin/rate-limits)) |
| SumUp / Zettle (on-night POS) | **Automate via API**; tag sales to an event by time window | Phase 2 | SumUp transaction history with `changes_since` ([SumUp](https://developer.sumup.com/api/transactions/list/)); Zettle Purchase API ([Zettle](https://developer.zettle.com/docs/api/purchase/overview)) |
| Square | Automate via API (Orders/Payments); confirm UK reporting | Phase 2 | [Square](https://developer.squareup.com/docs/commerce) |
| Bandcamp / Big Cartel / print-on-demand | CSV import until APIs are verified | Phase 2 | Not verified this research cycle |
| GA4 (website) | **Automate via API** with a service account | Phase 2 | About 200k tokens a day, ample ([OWOX](https://www.owox.com/blog/articles/google-analytics-api-comparison)) |
| Plausible (alternative) | Automate via Stats API v2 | Phase 2 | [Plausible](https://plausible.io/docs/stats-api) |
| Instagram / Facebook | **Automate via API**: own account, Standard Access, no App Review | Phase 2 | [Meta](https://developers.facebook.com/documentation/instagram-platform/overview); [onlysocial](https://onlysocial.io/instagram-app-review/) |
| Meta Ads Insights | Automate via API (not verified this cycle); manual weekly spend as fallback | Phase 3 | Verify `ads_read` access |
| TikTok | Automate if Business API access is granted; otherwise manual or via Metricool | Phase 3–4 | Gated; 24–48h lag ([TikTok API](https://business-api.tiktok.com/portal/docs/get-post-data-of-a-tiktok-account/v1.3)) |
| X | **Manual** follower count | — | Pay-per-use only since Feb 2026 ([Blotato](https://www.blotato.com/blog/twitter-api-pricing)) |
| YouTube | Automate via Data/Analytics API (not verified this cycle) | Phase 3 | Verify quotas |
| Spotify | Metadata only; followers and popularity manual | Phase 3 | Fields removed Feb 2026 |
| Soundcharts / Chartmetric | Automate if budget allows (~$50 / ~$350+ a month) | Phase 4 | [themusic.tech](https://themusic.tech/company/chartmetric) |
| Beatport / Resident Advisor | **Manual** (links and notes) | — | No open API ([Sonovault](https://sonovault.now/beatport-api)) |
| Laylo | Manual or CSV for RSVP counts; API only pushes signups in | Phase 3 | One GraphQL mutation ([Laylo docs](https://docs.laylo.com/en/articles/6520155-apis-and-integrations)) |
| Mailchimp / Klaviyo | Automate via reporting APIs (not verified this cycle) | Phase 3 | Verify before building |
| Metricool (if adopted) | Use its API as a single social-stats source | Phase 3 | Advanced plan or above only ([Metricool](https://help.metricool.com/api-access-export-your-metricool-data-to-other-tools-and-automate-tasks-x8ln5)) |
| Google Calendar | One-way ICS feed from the hub | Phase 2 | Hub stays the source of truth |
| Email / web push / Slack | Automate (Resend, VAPID, webhook) | MVP–Phase 3 | Free at this scale |
| WhatsApp Business | Automate later; UK utility template ≈ £0.016 | Phase 4 | Setup effort is the real cost ([whautomate](https://whautomate.com/whatsapp-business-api-pricing-uk)) |

Two cross-cutting rules follow. Meta renamed or retired core metrics twice in about a year: `impressions` and `plays` gave way to **`views`** from April 2025 ([Sked Social](https://help.skedsocial.com/whats-changing-in-your-facebook-and-instagram-insights)). So every snapshot should be stored with its metric name and API version, and old and new series should never be spliced together. And Instagram tokens last **60 days** and must be refreshed ([Meta](https://developers.facebook.com/documentation/instagram-platform/reference/access_token)), so a scheduled refresh job is part of the integration, not an afterthought.

## The build plan: Next.js, Supabase and four phases

### Stack

The recommended stack is **Next.js (App Router, TypeScript) on Supabase Pro**. Supabase supplies Postgres, authentication, file storage, row-level security, Edge Functions and scheduled jobs in one product. UI components come from **shadcn/ui** with its Recharts-based charts, Kanban uses dnd-kit, and the calendar uses Schedule-X or FullCalendar. Supabase Pro costs **$25 a month** and includes 100,000 monthly active users, 8 GB of database, 100 GB of storage and **daily backups kept for seven days**. Spend caps are on by default. The free tier pauses inactive projects and has no backups, so it is unsuitable for production ([Supabase pricing](https://supabase.com/pricing)). Scheduled syncs run as **pg_cron + pg_net calling Edge Functions**, with secrets in Supabase Vault ([Supabase docs](https://supabase.com/docs/guides/functions/schedule-functions)). That avoids Vercel Hobby's limit of **one cron run per day** ([Vercel](https://vercel.com/docs/cron-jobs/usage-and-pricing)). shadcn/ui (about 131k GitHub stars, MIT) and Recharts (about 28k, MIT) are both actively maintained. Tremor's repository has been quiet since October 2025 and is best avoided as a dependency ([GitHub](https://github.com/tremorlabs/tremor)). Open-source project tools such as Plane are **AGPL-3.0** and far larger than needed ([GitHub](https://github.com/makeplane/plane)). They are useful as UX references, not as a base to fork.

The app should be an installable PWA. iOS 16.4+ supports **standard Web Push and badge counts for Home Screen web apps** ([WebKit](https://webkit.org/blog/13878/web-push-for-web-apps-on-ios-and-ipados/)). Push only works after "Share → Add to Home Screen", so onboarding must walk each team member through it, with email as the fallback for anything critical. Alternatives were considered and rejected. Neon + Drizzle + Clerk means three vendors and hand-built storage and scheduling. Firebase's NoSQL model fits relational event↔artist↔task data poorly. Rails or Laravel only make sense if the developer already knows them. Low-code tools (Softr, Glide, Retool) are fastest to a prototype but struggle with date-offset templates and scheduled API syncs, and Retool's per-user pricing "scales quickly" ([LowCode Agency](https://www.lowcode.agency/blog/glide-vs-retool)).

### Data model

| Domain | Tables | Fields that matter most |
|---|---|---|
| Access | `profile`, `membership(role)`, `section_member` | Roles owner, admin, lead, member, viewer; finance and buyer data admin-only via RLS |
| Sections | `section` | Gigs, Social, A&R, Merch, Marketing, Finance, Partnerships, each with colour and icon |
| Gigs | `venue`, `event` | Capacity, sellable capacity, status, `skiddle_event_id`, ticket target, on-sale date |
| A&R | `artist`, `booking` | Fee, "++" extras, deal type, deposit % and due, balance due, cancellation deadline, guest list, set time, rebook score |
| Finance | `budget_line`, `ticket_tier`, `settlement` | Fixed vs % of gross (PRS 4.2%, contingency), VAT toggle, budget vs actual, internal and external views |
| Work | `task`, `task_comment`, `task_checklist_item`, `task_template`, `task_template_item` | `offset_days`, anchor (event date or on-sale date), default owner role, dependencies; `apply_template()` re-dates open tasks |
| Goals | `goal`, `key_result` | Period, start, target and current values, `metric_key`, auto-progress, confidence |
| Metrics | `metric_source`, `integration_credential`, `sync_run`, `metric_snapshot`, `csv_import` | Append-only snapshots `(source, metric_key, entity, captured_at, value, dims, api_version)` |
| Marketing | `campaign`, `content_post`, `tracking_link`, `drop`, `ad_spend` | Status workflow, scheduler link, post URL, UTM/tag, promo code, cost-per-ticket ceiling |
| Merch | `product`, `sku`, `stock_movement` | Supplier, unit cost, location (online or event), count in/out, comps |
| People | `rep`, `partner`, `partner_deliverable`, `crew_booking` | Rep status and stats import; sponsor deliverables; rights terms |
| System | `asset`, `notification`, `notification_pref`, `push_subscription`, `audit_log` | Rights tags on assets; audit trigger on bookings, finance and credentials |

The snapshot table is the analytics backbone. Raw pulls are never overwritten, so daily totals, velocity and pacing curves become plain SQL views. Postgres handles this at Bass Jamz's scale without a time-series add-on.

### Phases and effort

The estimates below assume **one developer working with AI coding assistance**. They are judgement-based. The research found no sourced benchmark for a comparable internal tool. Compared with a straight CRUD-first order, this plan moves the booking payment dates, budget and break-even into the MVP, because the promoter research ranks them above dashboards for commercial survival.

| Phase | Timing | Scope | Est. hours | Done when |
|---|---|---|---|---|
| 0. Foundations | Week 1 | Repo, Supabase project in a UK/EU region, auth (magic link or Google), roles and RLS, section navigation, PWA shell, migrations, CI deploy | 25–40 | The team can log in on phone and desktop |
| 1. MVP: the event engine | Weeks 2–7 | Events, venues, artists, bookings with auto payment tasks; tasks (list, Kanban, calendar, My week); **event templates with offsets**; budget and break-even; **Skiddle CSV importer + historical backfill + pacing chart**; file attachments; daily digest email | 100–160 | The next real event is run entirely from the hub |
| 2. Analytics and goals | Weeks 8–11 | GA4, Shopify, SumUp or Zettle, Instagram/Facebook syncs with token refresh; KPI overview; OKRs; alerts; merch stock ledger; web push; ICS feed | 60–100 | Monday review happens on the dashboard |
| 3. Marketing and A&R depth | Weeks 12–15 | Content calendar and approvals; campaign templates; tracking-link registry; ads tracker; drops log; A&R pipeline and performance history; reps; day sheets; settlement; AI digest, brief-to-tasks and captions | 50–90 | Each event's campaign and advance live in the hub |
| 4. Expansion (ongoing) | Month 4+ | Partnerships and sponsor recaps; content production tracker; TikTok/Meta Ads/YouTube; optional Soundcharts; Slack or WhatsApp alerts; "ask the data"; off-site backups and error monitoring | As needed | Driven by usage review |

The full plan totals roughly **235–390 hours across about 15 weeks**. Maintenance afterwards is estimated at **2–4 hours a month**, mostly API changes and dependency upgrades.

### Running costs

| Item | Monthly cost | Notes |
|---|---|---|
| Supabase Pro | $25 (~£20) | Database, auth, storage, functions, backups ([Supabase](https://supabase.com/pricing)) |
| Vercel Pro hosting | $20 (~£16) | Hobby may bar commercial use, so check the terms ([Vercel](https://vercel.com/pricing)) |
| Resend email | $0 | Free tier: 3,000 a month with a 100-a-day cap; Pro $20 if exceeded ([Resend](https://resend.com/pricing)) |
| Web push | $0 | VAPID |
| Claude API for AI features | <$5 | Haiku 5.5 at $0.10/$0.50 per million tokens, so a weekly digest costs ~$0.003 per run ([Anthropic](https://platform.claude.com/docs/en/about-claude/pricing)) |
| **Core total** | **≈ $45–50 (≈ £35–40)** | Floor of ~$25 if hosted for free |
| Optional: social scheduler | ~$50–67 | Buffer Team or Metricool Advanced for 5 channels ([SSBCrack](https://news.ssbcrack.com/best-social-media-scheduling-tools-for-small-teams/)) |
| Optional: Laylo Pro | $25 + messaging | Fan drops and presales ([Laylo](https://laylo.com/pricing)) |
| Optional: Soundcharts API | from ~$50 | Artist growth data |
| ICO data protection fee | £40 a year | Micro-organisation tier per secondary sources; verify on ico.org.uk ([IncorpUK](https://incorpuk.com/blog/guide-to-ico-registration/)) |

Dollar-to-pound conversions use about £0.75–0.80 per $1 and are approximate.

### Build versus buy

| Option | Annual cost | What it covers | What it misses for Bass Jamz |
|---|---|---|---|
| Notion / ClickUp / monday.com (10 seats) | $1,080–2,400 ([WorkVib](https://workvib.com/blog/project-management-software-pricing-2026)) | Tasks, boards, calendars, generic templates | No Skiddle pacing, break-even, settlement or event-relative re-dating; analytics need Zapier and Looker Studio |
| Prism.fm (promoter software) | Quote only | Holds, offers, settlements, reporting | Ticketing integrations are Eventbrite, See Tickets, Etix and Tixr, **not Skiddle**; marketing rated 2/10 ([ManageMyArtists](https://managemyartists.com/reviews/prism/)) |
| Stagent / Gigtools (agency tools) | €49–849 a month ([Stagent](https://stagent.com/pricing)) | Contracts, invoices, itineraries | Built for representing artists, not booking them |
| Daysheets | $0–249 a month ([Daysheets](https://www.daysheets.com/pricing)) | Advancing, itineraries, guest lists | Tour-centric; one slice of the job |
| Low-code (Softr+Airtable, Retool) | Per-user, rising with team size | Fast prototype | Scheduled syncs, offsets, push and snapshots get awkward; platform lock-in |
| **Custom hub (recommended)** | **≈ £400–480 running** + 235–390 build hours | Everything above, tied to Skiddle data | Needs a named builder and maintainer |
| Hybrid fallback | PM seats + ~£240/yr | Tasks in Notion or ClickUp now; build analytics hub first | Two tools; templates stay manual |

The steelman case for buying is real. A Notion workspace could be useful within days and costs nothing to maintain. It fits best if nobody can own the codebase. But the three features that most distinguish this brief are templates re-dated from the event date, Skiddle pacing against break-even, and one recap built from all sources. Off-the-shelf tools would cover these only through manual workarounds, and no promoter-grade product integrates Skiddle. The recommendation is to build, provided a maintainer is named before work starts. Otherwise, take the hybrid path.

### Risks

| Risk | Impact | Mitigation |
|---|---|---|
| Skiddle data stays manual | Pacing is only as fresh as the last upload | Make import a 30-second drag-and-drop; parse scheduled report emails; ask Skiddle for a partner feed |
| Team doesn't adopt it | Hub becomes another stale tool | Run the next real event entirely in the MVP; daily digest; mobile-first; retire the spreadsheets it replaces |
| Bus factor and maintenance | App rots when the builder leaves | Simple stack, migrations in git, README and runbook, weekly `pg_dump` off-site |
| Platform API churn (Meta, TikTok, Spotify) | Broken syncs and broken charts | Snapshots keyed by metric and API version; `sync_run` failure alerts; manual-entry fallback per metric |
| Access gating (TikTok Business API, Meta Ads) | Delayed integrations | Keep them out of the MVP; Metricool export or manual weekly entry as a bridge |
| UK GDPR exposure from buyer data | Regulatory and reputational | Aggregates by default; PII admin-only with 24-month retention; DPAs with vendors; no PII sent to the LLM; MFA for admins |
| Scope creep into rebuilding SaaS | Never finishes | The "Never" row of the priority matrix is a hard boundary |

### Open questions to resolve before building

Skiddle's answers will shape the integration work more than anything else, so the team should put these questions to its Skiddle account manager first.

| Question for Skiddle | Why it matters |
|---|---|
| Is there a promoter or partner reporting API, or webhooks for orders, available on request? | Could replace CSV import entirely |
| Can the scheduled 9am/4pm reports carry a CSV attachment, and go to a dedicated address? | Enables hands-free email ingestion |
| What is the exact column specification for Ticket Sales Breakdown, View Orders and the newer Ticket Sales Report in the current Promotion Centre? | Importer stability |
| Can past events' sales be exported with order timestamps? | Builds historical pacing curves |
| Can door-scan or check-in data be exported? | Attendance %, merch per head, no-show rate |
| Can rep stats and campaign-tag stats be exported? | Rep leaderboard and attribution |
| Does using the public events API key for an internal dashboard breach the "non-commercial" terms? | Auto-populating the gig list |
| Is browser automation of the Promotion Centre permitted? | Rules the scraping option in or out |
| When are ticket funds paid out to promoters? | Cash-flow view across upcoming events |

Internally, Bass Jamz needs to settle several things. Who builds the hub, and who maintains it afterwards. Which merch store and on-night POS it uses (Shopify? SumUp, Zettle or Square?), and whether it already pays for Buffer, Metricool or Laylo. How many events it runs a year and at which venues. Whether venue deals include bar or door splits, since the research found no sourced UK norms for these but the budget model needs them. And how many past Skiddle exports it can still retrieve to seed the history.

## Conclusion

The hub's value comes from **connecting** functions that already exist in separate tools, not from inventing new ones. A booking that writes its own payment reminders, a template that writes six weeks of cross-team tasks, and a pacing curve that shows the night falling below break-even while there is still time to act: no off-the-shelf tool delivers all three for a Skiddle promoter. That gap is narrow enough for a small team to fill in about one quarter of build time. Skiddle's lack of a sales API makes data entry the weak point. That raises the importance of historical backfill: Bass Jamz's own past events, not industry benchmarks, will make the pacing alerts trustworthy. So the most valuable first steps are to ask Skiddle the questions above and to export every past event's sales before writing any code.

Over time, the dataset matters more than the software. Each night adds another pacing curve, another artist's draw and another settlement. After a season, the hub becomes a negotiating asset with agents and a track record to show partners. In a contracting market, a small independent promoter has little else to compete with against larger rivals.
