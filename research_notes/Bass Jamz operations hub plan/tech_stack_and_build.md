# Technical approach for the Bass Jamz operations hub (stack, architecture, costs, roadmap, build vs buy)

Research date: 18 December 2026. All prices are in USD as listed on the vendors' pages on that date, unless stated otherwise. Converting to GBP is an inference: I used roughly £0.75–0.80 per $1 and did not check a live exchange rate. Vendors outside the UK may also add VAT. Supabase says it "applies sales tax, VAT, GST… where required by law" ([Supabase pricing](https://supabase.com/pricing)).

## 1. Stack options compared, with current pricing and total monthly running cost

### Takeaway
For a team of 4–10 people with one developer using AI assistance, the best fit is **Next.js (App Router) + Supabase Pro (Postgres, Auth, Storage, RLS, Edge Functions, pg_cron) + shadcn/ui**. It can be hosted on Vercel Pro or on a cheaper host. Supabase Pro is $25/month and includes auth for 100k MAU, 8 GB of disk, 100 GB of file storage and daily backups. Total running cost is about **$25–50/month (roughly £20–40)**. Off-the-shelf tools cost about $1,080–2,400 a year for 10 seats before integrations are added.

### Cited findings
**Supabase (checked 18 Dec 2026)**
- Free plan: $0. 500 MB database, 1 GB file storage, 5 GB egress, 50,000 MAU, limit of 2 active projects. **Free projects are paused after 1 week of inactivity.** Free has no automatic backups — [Supabase pricing (markdown)](https://supabase.com/pricing.md)
- Pro plan: from $25/month. 100,000 MAU (then $0.00325/MAU), 8 GB disk per project (then $0.125/GB), 250 GB egress, 100 GB file storage (then $0.0213/GB), email support, **daily backups kept 7 days**, 7-day log retention. Paid projects are not paused for inactivity — [Supabase pricing](https://supabase.com/pricing.md)
- Pro and Team include $10/month of compute credit, which covers one Micro instance (1 GB RAM). Each additional project costs about $10/month or more. Example given: 2 Micro projects = $35/month — [Supabase pricing](https://supabase.com/pricing.md)
- Edge Functions: 500,000 invocations on Free; 2 million on Pro, then $2 per million — [Supabase pricing](https://supabase.com/pricing.md)
- Add-ons: Point-in-Time Recovery is $100/month per 7 days of retention; custom domain is $10/month; branching is $0.01344 per branch-hour — [Supabase pricing](https://supabase.com/pricing.md)
- Team plan is $599/month and adds SOC2/ISO 27001, SSO and 14-day backups. A small team does not need it — [Supabase pricing](https://supabase.com/pricing.md)
- Pro has spend caps on by default, so a surprise bill is unlikely — [Supabase pricing FAQ](https://supabase.com/pricing)
- Supabase can be self-hosted for free with Docker or the CLI, which reduces lock-in — [Supabase pricing FAQ](https://supabase.com/pricing)

**Vercel (checked 18 Dec 2026)**
- Hobby is $0/month and Pro is $20/month, with usage credits and team collaboration. Enterprise is custom — [Vercel pricing](https://vercel.com/pricing)
- Cron jobs on Hobby can only run **once per day**, with ±59 minutes of precision. More frequent expressions fail at deploy. Pro allows once per minute with per-minute precision. Both plans allow 100 cron jobs per project. Vercel now calls Cron Jobs a "legacy feature" that will be migrated to "Schedules" (which add timezones and runtime-created schedules) — [Vercel cron usage & pricing](https://vercel.com/docs/cron-jobs/usage-and-pricing), last updated 5 Nov 2026

**Clerk (checked 18 Dec 2026)**
- Hobby is free for up to 50,000 monthly retained users (MRU) per app and 3 dashboard seats. Pro is $20/month billed annually or $25/month billed monthly, and adds MFA and branding removal. Business is $250–300/month (the page's summary and its structured data give different figures) — [Clerk pricing](https://clerk.com/pricing)
- Clerk's own FAQ says Supabase Auth, which includes 100K MAU on Pro, may be cheaper for low-revenue apps — [Clerk pricing FAQ](https://clerk.com/pricing)

**Resend email (checked 18 Dec 2026)**
- Free: $0, 3,000 emails/month, **100/day cap**. Pro: $20/month for 50,000/month with no daily cap. Scale: $90/month for 100k. Overage is $0.90 per 1,000 — [Resend pricing](https://resend.com/pricing)

**Off-the-shelf work-management tools (secondary sources, 2026)**
- ClickUp Core is $9/user/month and Business is $17/user/month, billed annually. Notion Plus is $10/seat and Business is $20/seat, billed annually ($12 / $24 monthly). monday.com Basic is $9, Standard $12 and Pro $19 per seat, with a minimum of 3 seats — [Handled Agency comparison](https://handledagency.co/resources/notion-vs-clickup-vs-monday/); [TaskRhino](https://www.taskrhino.ca/en-us/project-management-software/notion-vs-monday/)
- Annual cost for 10 people: monday.com $1,080 (Basic) or $1,440 (Standard); ClickUp $1,080 (Core) or $2,040 (Business); Notion $1,200 (Plus) or $2,400 (Business) — [WorkVib pricing 2026](https://workvib.com/blog/project-management-software-pricing-2026)
- Notion moved full Notion AI into the Business tier in 2025 — [StructFlows comparison](https://www.structflows.com/resources/project-management/clickup-vs-notion-vs-asana-vs-monday/)

**Low-code options**
- Retool charges per user with separate builder and end-user prices; end users are about $5–15/month depending on plan. "Retool's per-user pricing scales quickly" — [LowCode Agency Glide vs Retool 2026](https://www.lowcode.agency/blog/glide-vs-retool)
- Softr is generally cheaper than Retool and has a free plan, but handles "simple to moderately complex data scenarios." Retool is stronger at data integration — [JoinSecret Softr vs Retool](https://www.joinsecret.com/compare/softr-vs-retool)

### Inferences
- **Recommended stack**
  - **Next.js App Router + TypeScript, Supabase Pro, shadcn/ui + Tailwind, Recharts (through shadcn charts), dnd-kit, Schedule-X or FullCalendar.**
  - Supabase covers five needs in one product: Postgres, auth with roles, file storage, scheduled jobs (pg_cron) and server functions. That means fewer vendors and fewer secrets.
  - Postgres RLS lets permissions be enforced in the database rather than only in the UI.
- **Monthly running-cost estimate (production)**
  - Supabase Pro: $25
  - Hosting: Vercel Pro at $20/month (one seat), or $0 on a free tier of another host. Vercel Hobby's daily-only cron is not a problem if Supabase pg_cron does the scheduling.
  - Resend free tier: $0. 4–10 users getting reminders and digests will stay under 100 emails/day if reminders are batched.
  - Web push: $0. VAPID push is free.
  - LLM features: under $1–5/month (see section 8).
  - Domain: about £10–15/year (not sourced).
  - **Total ≈ $25–50/month (about £20–40/month), or about £240–480/year.** This is about the same as or less than 10 seats of Notion Business or ClickUp Business. It is also tailored and includes analytics, which those tools would need Zapier and Looker Studio for.
- **Neon + Drizzle + Clerk:**
  - A good developer experience, but it means three vendors (database, auth, storage such as S3 or R2) and you have to build file storage and scheduling yourself.
  - Clerk's free tier covers 4–10 users, but RLS-style row security needs more wiring. It is better suited to SaaS products than to a small internal tool.
- **Firebase:** NoSQL (Firestore) makes relational data — events↔artists↔tasks↔metrics — and analytics SQL harder. Postgres suits the snapshot and aggregate queries the dashboards need better.
- **Rails or Laravel:** mature and productive, but a separate server to host. The React ecosystem for Kanban, calendar and charts is richer in Next.js, and AI coding assistants handle Next.js + Supabase well. Only choose these if the developer already knows them.
- **Low-code (Softr+Airtable, Glide, Retool, Appsmith):**
  - Fastest route to an MVP.
  - It gets harder with event-relative task templates, scheduled API syncs (Skiddle, Shopify, GA4, Meta), time-series snapshots and web push.
  - Per-user pricing grows with the team, and you are locked into the platform.
  - It is a sensible "phase 0" if the team wants something within a week.

### Gaps
- I did not fetch Vercel's Hobby fair-use / commercial-use terms in this session. Vercel has historically limited Hobby to non-commercial use, which would make Pro ($20) needed for a business. Check before choosing Hobby.
- I did not fetch current official pricing pages for Retool, Softr, Glide, Appsmith, Neon, Firebase or Zapier. The low-code prices above are secondary and approximate.
- monday.com's per-seat prices differ slightly between secondary sources ($9 vs "Basic $1,080/yr for 10" agree; Standard $12 agrees).

## 2. Scheduled data sync patterns, time-series snapshots and OAuth token handling

### Takeaway
Use **Supabase pg_cron + pg_net to call Edge Functions on a schedule**, keep secrets in **Supabase Vault**, and write each pull into an append-only `metric_snapshot` table.

Inngest or Trigger.dev are only worth adding if retries and multi-step workflows become painful. Both have free tiers with about 50k executions/month.

### Cited findings
- **How Supabase scheduling works**
  - Supabase supports the `pg_cron` extension for recurring jobs and, combined with `pg_net`, can call Edge Functions on a schedule (for example every minute).
  - Supabase recommends storing the project URL and secret key in **Supabase Vault**, then sending the secret in headers. This needs `verify_jwt` disabled or `auth: 'secret'` set on the function.
  - Source: [Supabase docs — Scheduling Edge Functions](https://supabase.com/docs/guides/functions/schedule-functions), modified 22 Oct 2026
- Vercel Cron on Hobby is limited to daily runs; Pro allows per-minute — [Vercel cron docs](https://vercel.com/docs/cron-jobs/usage-and-pricing)
- **Inngest**
  - Free tier: $0, 50k executions, 5 concurrent steps, 500k events, 24-hour trace retention.
  - Pro: from $99/month for 1M executions.
  - Billing counts each step as an execution (a 5-step run counts as 6 executions).
  - Sources: [Agentpedia comparison, pricing as of 30 Nov 2026](https://agentpedia.codes/blog/temporal-vs-inngest-vs-trigger-dev-vs-restate-agents-2026); [Trigger.dev vs Inngest](https://trigger.dev/vs/inngest); [Inngest pricing](https://www.inngest.com/pricing)
- **Trigger.dev** bills per compute-second plus a per-run fee — [Trigger.dev vs Inngest](https://trigger.dev/vs/inngest). On GitHub it is Apache-2.0 with about 17k stars and is actively maintained (pushed 16 Dec 2026). Inngest's repo licence is listed as "Other", with about 6.1k stars — [GitHub trigger.dev](https://github.com/triggerdotdev/trigger.dev); [GitHub inngest](https://github.com/inngest/inngest)
- **Instagram tokens**
  - Short-lived Instagram User tokens expire in 1 hour and can be exchanged for **long-lived tokens that last 60 days**.
  - Long-lived tokens can be refreshed once they are at least 24 hours old and not yet expired. Each refresh gives another 60 days.
  - Sources: [Meta — Access Token](https://developers.facebook.com/documentation/instagram-platform/reference/access_token); [Meta — Refresh Access Token](https://developers.facebook.com/documentation/instagram-platform/reference/refresh_access_token)
- Instagram API with Instagram Login uses "Business Login" to access **professional account** data — [Meta — Business Login for Instagram](https://developers.facebook.com/documentation/instagram-platform/instagram-api-with-instagram-login/business-login)
- **Skiddle**
  - The public **Skiddle API is "read only" and "for non-commercial use only"**. A free API key requires an application.
  - Skiddle monitors requests and may rate-limit or block them.
  - There is a PHP SDK and a wiki on GitHub.
  - Source: [Skiddle API](https://www.skiddle.com/api/)

### Inferences
- **Sync architecture**
  - One Edge Function per source: `sync-skiddle`, `sync-shopify`, `sync-ga4`, `sync-instagram`, `sync-tiktok`.
  - Each is triggered by pg_cron: hourly for ticket sales in the 2 weeks before an event, otherwise daily.
  - Each run writes a `sync_run` log row (status, rows, error) and upserts into `metric_snapshot (source, metric_key, entity_type, entity_id, captured_at, value_numeric, dims jsonb)`.
  - Never overwrite snapshots. Daily totals and "sales velocity" are then simple SQL views. Postgres handles this at this scale without TimescaleDB.
- **OAuth tokens for Meta/Google/TikTok/Shopify**
  - Store them in a `integration_credential` table that holds only Vault secret IDs, or encrypted values readable only by `service_role`, with RLS denying all client access.
  - A weekly pg_cron job should refresh the Instagram long-lived token well before day 60.
  - GA4 can use a Google **service account** added as a Viewer on the GA4 property, which avoids user OAuth refresh entirely. This is standard GA4 Data API practice but was not verified in this session.
- **Skiddle sales data is the key risk.** The public API is an event-listings API, and its terms say non-commercial only. Plan for a **CSV/XLSX upload importer** for Skiddle promoter sales reports in the MVP. Ask Skiddle's promoter support whether there is a promoter reporting API or webhook, and whether internal dashboard use is allowed.
- Do not add Inngest or Trigger.dev in the MVP. pg_cron + Edge Functions + a `sync_run` log table is enough for fewer than 10 sources. Revisit if multi-step retries or fan-out are needed.

### Gaps
- I could not confirm whether Skiddle offers a promoter-facing sales/reporting API or a scheduled export, or what format a Skiddle promoter sales export uses.
- I did not research current TikTok API access (Display API / Business API insights scopes and approval process), Shopify Admin API rate limits, or GA4 Data API quotas in this session.
- I did not confirm Instagram insights metric names or deprecations for 2026.

## 3. Charting libraries and UI kit — current status

### Takeaway
Use **shadcn/ui** (MIT, about 131k stars, very active) with its Recharts-based chart components. **Recharts** (MIT, about 28k stars, active) is the default. Reach for **Apache ECharts** (Apache-2.0, about 68k stars) only for heavy or complex charts. **Tremor's** open-source repo has gone quiet (last push October 2025), so it is a riskier choice than it once was.

### Cited findings
GitHub data was retrieved on 18 Dec 2026:

| Library | Licence | Stars | Last push / notes | Source |
|---|---|---|---|---|
| shadcn/ui | MIT | ≈130,900 | pushed 17 Dec 2026; topics include radix-ui, base-ui, react-aria, tanstack | [GitHub shadcn-ui/ui](https://github.com/shadcn-ui/ui) |
| Recharts | MIT | ≈27,900 | pushed 18 Dec 2026 | [GitHub recharts/recharts](https://github.com/recharts/recharts) |
| Apache ECharts | Apache-2.0 | ≈68,000 | pushed 15 Dec 2026 | [GitHub apache/echarts](https://github.com/apache/echarts) |
| Nivo | MIT | ≈14,100 | last pushed 21 Jul 2026 (slower) | [GitHub plouc/nivo](https://github.com/plouc/nivo) |
| Tremor | Apache-2.0 | ≈3,800 | **last pushed 10 Oct 2025**; now "copy & paste React components" | [GitHub tremorlabs/tremor](https://github.com/tremorlabs/tremor) |

### Inferences
- shadcn/ui's "copy the source into your repo" model suits AI-assisted development: the assistant can read and edit the components directly.
- Recharts covers line, bar, area and pie charts plus sparklines for KPIs: ticket sales over time, merch revenue, follower growth.
- Avoid adding Tremor as a new dependency because its repo has had no activity for over a year. Its copy-paste components can still be used as design reference.

### Gaps
- I did not verify which Recharts major version shadcn/ui's chart component currently targets.

## 4. Task-management UI patterns and open-source reference apps (licences)

### Takeaway
Build the Kanban with **dnd-kit** (MIT) and the calendar with **Schedule-X** (MIT, modern) or **FullCalendar** (MIT core). Use **Frappe Gantt** (MIT) for a simple timeline. **Do not fork** Plane, Vikunja or Twenty into a custom product: the AGPL-3.0 or "Other" licences and very large codebases are wrong for a small team. Use them as UX references, or self-host one unmodified if the team wants to buy-not-build the task side.

### Cited findings
GitHub data was retrieved on 18 Dec 2026:

| Project | What it is | Licence | Stars | Activity | Source |
|---|---|---|---|---|---|
| Plane | Open-source Jira/Linear/Monday/ClickUp alternative (Django + React, Postgres, Redis); has gantt and kanban | **AGPL-3.0** | ≈64,400 | pushed 18 Dec 2026 | [GitHub makeplane/plane](https://github.com/makeplane/plane) |
| Focalboard | Self-hosted Trello/Notion/Asana alternative, now under mattermost-community | "Other" (NOASSERTION) | ≈26,600 | last push 18 May 2026 (slowing) | [GitHub focalboard](https://github.com/mattermost-community/focalboard) |
| Vikunja | "The task manager you actually own" (Go + Vue) | **AGPL-3.0** | ≈6,400 | pushed 18 Dec 2026 | [GitHub go-vikunja/vikunja](https://github.com/go-vikunja/vikunja) |
| Huly | All-in-one PM platform (Linear/Jira/Slack/Notion alternative) | **EPL-2.0** | ≈28,400 | pushed 9 Nov 2026 | [GitHub hcengineering/platform](https://github.com/hcengineering/platform) |
| Twenty | Open-source CRM (Salesforce alternative), NestJS + React + Postgres | "Other" (NOASSERTION) | ≈62,400 | pushed 18 Dec 2026 | [GitHub twentyhq/twenty](https://github.com/twentyhq/twenty) |
| Cal.com | Request for `calcom/cal.com` resolved to **`calcom/cal.diy`** ("Scheduling infrastructure for absolutely everyone"), MIT | MIT | ≈50,900 | pushed 13 Nov 2026 | [GitHub calcom/cal.diy](https://github.com/calcom/cal.diy) |
| Schedule-X | "Modern alternative to fullcalendar and react-big-calendar"; React/Vue/Svelte/Angular | MIT | ≈2,600 | pushed 14 Dec 2026 | [GitHub schedule-x](https://github.com/schedule-x/schedule-x) |
| FullCalendar | Full-sized drag & drop event calendar | MIT | ≈20,800 | pushed 17 Dec 2026 | [GitHub fullcalendar](https://github.com/fullcalendar/fullcalendar) |
| dnd-kit | Drag-and-drop toolkit for React | MIT | ≈17,900 | pushed 17 Dec 2026 | [GitHub dnd-kit](https://github.com/clauderic/dnd-kit) |
| Frappe Gantt | Open-source JS Gantt | MIT | ≈6,200 | pushed 17 Dec 2026 | [GitHub frappe/gantt](https://github.com/frappe/gantt) |

### Inferences
- **AGPL-3.0 (Plane, Vikunja):** if you modify the code and let users reach it over a network, you must release your modified source. That is manageable for an internal tool but adds a burden on every change, and the codebases are far bigger than needed.
- **Twenty's "Other" licence** usually means a mix of AGPL and commercial enterprise files. Treat it as not freely forkable without reading the LICENSE file.
- **Key UI patterns to implement**
  - **Views:** Kanban by status per section; list/table view with filters (section, assignee, event, due window); calendar view of events plus task due dates; "My week" view.
  - **Event timeline:** a per-event "run-of-show" timeline, with Gantt-style T-minus tasks grouped by phase (announce → on-sale → promo → advance → show day → settle).
  - **Templates:** apply an "Event template" to an event to generate dated tasks.
  - **Recurring tasks:** RRULE strings, for example weekly social content.
- **Cal.com:** the repo now resolves to `cal.diy` under MIT. It looks as though Cal.com has rebranded or split its open-source edition. This is only as observed via GitHub's redirect; confirm before relying on it. Cal.com is useful only for a booking or availability feature (for example artist or venue call scheduling), not core to the hub.
- **Schedule-X vs FullCalendar:** Schedule-X is lighter and more modern. FullCalendar is more mature; its timeline/resource views are a paid premium tier (not verified this session).

### Gaps
- The AppFlowy repo lookup was rate-limited, so its licence was not confirmed this session.
- I did not verify FullCalendar Premium or Schedule-X premium plugin prices.
- I did not read Focalboard's or Twenty's actual LICENSE files.

## 5. PWA on iOS/Android in 2025–2026: installation, web push and limits

### Takeaway
An installable PWA is viable for the team. **iOS/iPadOS 16.4+ supports standard Web Push and the Badging API for web apps added to the Home Screen**, and third-party browsers on iOS can add web apps to the Home Screen. Push on iOS only works **after the user installs to the Home Screen**, so onboarding must walk each team member through "Share → Add to Home Screen" and then a tap to grant permission.

### Cited findings
- **WebKit announcement (16 Feb 2023, updated 2 May 2023):**
  - With iOS and iPadOS 16.4, Home Screen web apps get **Web Push** through standard APIs (Push API, Notifications API, Service Workers).
  - Notifications integrate with **Focus** modes.
  - The **Badging API** lets an app show badge counts (for example, overdue tasks).
  - **Manifest ID** gives web apps a distinct identity.
  - **Third-party browsers** can now add web apps to the Home Screen.
  - Source: [WebKit — Web Push for Web Apps on iOS and iPadOS](https://webkit.org/blog/13878/web-push-for-web-apps-on-ios-and-ipados/)
- In Feb 2024 Apple announced it would remove Home Screen PWA support in the EU under the DMA. A community source says Apple then changed course in the official release — [Median.co](https://median.co/blog/apples-new-update-breaks-iphone-pwas-in-the-eu-how-does-this-affect-your-web-app); [dev.to comment](https://dev.to/kasi1999999/comment/2dhjh)
- iOS installation is done from Safari: open the URL, tap Share, then Add to Home Screen — [Promatics](https://www.promaticsindia.com/blog/ios-now-supports-progressive-web-apps-all-you-need-to-know)

### Inferences
- The EU DMA episode does not affect a UK team. The UK is not in the EU.
- **Practical limits to design around on iOS:**
  - Push needs installation and a user-gesture permission prompt.
  - Background sync and periodic background tasks are limited, so do not rely on the service worker for scheduled work. Servers must send the reminders.
  - Storage can be evicted.
- **Android/Chrome:** install prompts and push work without installation.
- **Backup channel:** email (Resend) for anything critical, such as an overdue-task digest. A Slack incoming webhook is also an option if the team uses Slack.
- **Implementation:**
  - Next.js with a manifest + service worker (for example the `serwist` library — not verified this session) and the `web-push` npm package with VAPID keys.
  - Store a `push_subscription` row per device.

### Gaps
- I found no authoritative primary source in this session for iOS 26-specific PWA changes (for example, whether "Add to Home Screen" now opens every site as a web app by default). Search results were low quality.
- I did not verify current iOS limits on notification actions or images, or declarative Web Push.

## 6. Notifications: email, web push, Slack and WhatsApp costs

### Takeaway
Email through **Resend free** (3,000/month, 100/day) plus **free web push** covers a 4–10 person team at $0. A Slack incoming webhook is free. **WhatsApp Business Cloud API is now charged per delivered message** — about $0.0034 per utility message in the US — and service messages are charged again from 1 Oct 2026, with 1,000 free per number. It is cheap but needs a Meta Business setup and pre-approved templates, so it belongs in a later phase.

### Cited findings
- Resend: Free has 3,000 emails/month with a 100/day cap; Pro is $20/month for 50k; open/click tracking is on every plan — [Resend pricing](https://resend.com/pricing)
- **WhatsApp pricing**
  - Since 1 July 2025 WhatsApp Business API charges **per delivered message** (template messages categorised as marketing, utility or authentication), not per conversation. Failed messages are free — [ChatMaxima](https://chatmaxima.com/blog/comprehensive-analysis-of-whatsapps-new-pricing-model-for-businesses-effective-july-1-2025/); [QueryGen](https://querygen.ai/blog/whatsapp-business-api-changes-2026)
  - From 1 Oct 2026, **service messages and utility templates sent inside the 24-hour window are charged per message**, with **1,000 free service messages per business phone number per month** — [DoubleMyLeads](https://doublemyleads.com/whatsapp-pricing-october-2026-service-messages); [Webepex](https://webepex.com/blog/whatsapp-service-message-pricing)
  - US rates for 2026: utility, authentication and service messages are $0.0034 each. Business Solution Providers typically add $0.003–0.010 per message — [MessageCentral](https://www.messagecentral.com/blog/whatsapp-business-api-pricing-usa)

### Inferences
- **Cost at Bass Jamz scale:** 10 staff × 2 utility alerts/day × 30 days = 600 messages. At US-equivalent rates that is about $2/month direct through the Cloud API. The UK rate will differ.
- The real cost of WhatsApp is setup effort: a Meta Business account, a dedicated phone number and template approval. Defer it to Phase 3.
- **Notification architecture:**
  - Use a `notification` table plus per-user preferences (channel × type).
  - A pg_cron job every 15 minutes finds tasks due soon or overdue.
  - It then fans out to web push, email digest, and optionally Slack.

### Gaps
- I did not obtain Meta's official **UK (GBP)** WhatsApp rate card. Check [developers.facebook.com WhatsApp pricing](https://developers.facebook.com/docs/whatsapp/pricing) before committing.
- I did not check Postmark pricing in this session.

## 7. Security and compliance (UK GDPR, RLS, audit log, backups)

### Takeaway
The hub should store **aggregate** ticket and merch metrics, not individual buyer records, wherever possible. This keeps most UK GDPR exposure inside Skiddle and Shopify, which are the controllers/processors for checkout. If buyer-level data (names, emails) is imported, apply data minimisation, retention limits, RLS restricted to a role, and an audit log. Bass Jamz likely needs to pay the ICO data protection fee, which is £40 for micro organisations according to older secondary sources.

### Cited findings
- ICO data protection fee: Tier 1 "micro organisations" are those with turnover ≤ £632,000 or ≤ 10 staff. The fee is **£40**. One source gives a maximum penalty for non-payment of £4,350. These are secondary sources and may be out of date — [IncorpUK](https://incorpuk.com/blog/guide-to-ico-registration/); [LinkedIn — Registering with the ICO](https://www.linkedin.com/pulse/registering-ico-new-system-james-longster)
- Supabase Pro keeps daily backups for 7 days. PITR is $100/month per 7 days of retention. Free has no backups — [Supabase pricing](https://supabase.com/pricing.md)
- Supabase Team ($599/month) adds SOC2/ISO 27001 reports, project-scoped access and 14-day backups — [Supabase pricing](https://supabase.com/pricing.md)
- Supabase recommends Vault for secrets used by scheduled functions — [Supabase docs](https://supabase.com/docs/guides/functions/schedule-functions)

### Inferences
- **RLS model**
  - Use a `membership(user_id, role)` table with roles such as owner, admin, section lead, member and viewer, plus optional `section_access`.
  - RLS policies on every table check `auth.uid()` against membership.
  - Finance and buyer-data tables should be visible to admins only.
  - The Supabase `service_role` key must only ever exist server-side or in Edge Functions.
- **Audit log:** a generic Postgres trigger writing `audit_log(table, row_id, action, old, new, actor, at)` for tasks, bookings/offers, finance and credentials.
- **Backups:**
  - Supabase Pro daily backups, plus a weekly `pg_dump` to separate storage (for example a GitHub Action pushing to an R2 or B2 bucket) for independence.
  - PITR ($100/month) is overkill at this scale.
- **Region:** choose a London (eu-west-2) or EU Supabase region for latency and UK GDPR transfer simplicity. That Supabase offers a London region was not verified this session.
- **GDPR hygiene:**
  - Update the privacy notice and Record of Processing to mention the hub.
  - Sign the processor DPAs for Supabase, Vercel, Resend and the LLM provider.
  - Do not send personal data to the LLM; only aggregates.
  - Set retention rules, for example deleting buyer-level CSV rows after 24 months.
  - Turn on MFA for admins.

### Gaps
- I did not verify the current ICO fee amounts (they may have risen since the secondary sources were written) on ico.org.uk.
- I did not verify Supabase, Vercel or Resend DPA / UK IDTA status, or which regions are offered.
- I did not review ICO guidance specific to event/ticketing data.

## 8. Cheap AI features and their cost

### Takeaway
Current Claude prices make AI features almost free at this scale. Claude Haiku 5.5 is $0.10 per million input tokens and $0.50 per million output tokens; Claude Sonnet 5.5 is $2/$10. A weekly metrics summary, task-list generation from an event brief, and caption drafting would cost **well under $5/month**.

### Cited findings
- Anthropic model pricing (Anthropic's model table, cached 3 Nov 2026):
  - **Claude Haiku 5.5** (`claude-haiku-5-5`): $0.10 input / $0.50 output per MTok, for prompts up to 100K tokens.
  - **Claude Sonnet 5.5** (`claude-sonnet-5-5`): $2 / $10.
  - **Claude Opus 5.5** (`claude-opus-5-5`): $4 / $20.
  - All have a 1M context window.
  - Batch API processing runs at 50% cost.
  - Source: [Anthropic pricing docs](https://platform.claude.com/docs/en/about-claude/pricing). Figures were taken from Anthropic's Claude API skill reference table dated 2026-11-03; re-check the live page.

### Inferences
- **Cost examples:**
  - Weekly metric summary: about 20k input + 2k output tokens. That is about $0.003 per run on Haiku 5.5 or $0.06 on Sonnet 5.5, so roughly $0.25/month even on Sonnet.
  - "Generate task list from event brief": about 5k in + 3k out ≈ $0.04 on Sonnet 5.5.
  - Captions: fractions of a cent each.
- **Worthwhile AI features (cheap and high value):**
  1. A Monday-morning digest covering tickets sold vs target per event, sales velocity, merch, socials and overdue tasks. Run by pg_cron and emailed or pushed.
  2. Event brief → draft task list. Combine an existing template with event-specific extras, using structured JSON output into `task` rows that need human approval.
  3. Draft social captions or announcement copy in Bass Jamz's tone of voice, from event details.
  4. CSV import helper that maps unknown column headers to the schema.
  5. "Ask the data", limited to read-only SQL views (later phase).
- Keep the API key server-side (an Edge Function secret) and send only aggregates, not personal data.

### Gaps
- I did not compare OpenAI or Gemini pricing in this session.

## 9. Build vs buy, and when custom makes sense

### Takeaway
Buying (Notion, ClickUp or monday.com plus Looker Studio and Zapier) gets task management working in days and costs about **$1,080–2,400/year for 10 seats**, before Zapier. It is weak on event-relative templates linked to ticket-sales analytics, and on combining Skiddle, Shopify, GA4 and social metrics in one view. A custom hub costs about **£240–480/year to run** plus build time (about 4–6 weeks for an MVP). It makes sense when the team wants one place combining events, tasks and live metrics, and someone can maintain it.

### Cited findings
- Notion Plus is $10/seat and Business $20/seat (annual). ClickUp Core is $9 and Business $17. monday.com Basic is $9, Standard $12 and Pro $19, with a minimum of 3 seats — [Handled Agency](https://handledagency.co/resources/notion-vs-clickup-vs-monday/)
- 10 people for 1 year: monday.com $1,080–1,440; ClickUp $1,080–2,040; Notion $1,200–2,400 — [WorkVib](https://workvib.com/blog/project-management-software-pricing-2026)
- ClickUp Brain AI is included on paid plans with monthly AI credits. Notion AI credits are included on Business — [WorkVib](https://workvib.com/blog/project-management-software-pricing-2026)
- Low-code per-user pricing (Retool) "scales quickly" — [LowCode Agency](https://www.lowcode.agency/blog/glide-vs-retool)

### Inferences
- **Buy if:**
  - The main need is task tracking and calendars.
  - Analytics can live in a separate Looker Studio dashboard. GA4 has a native connector; Skiddle and Shopify would need CSV uploads to Google Sheets or a paid connector.
  - Nobody is available to maintain code.
- **Build if:**
  - The team wants event-centric automation (create an event → auto-generate 40 dated tasks across sections).
  - The team wants sales-vs-target per event next to task progress, a single mobile app with push, and ownership of its data.
  - Someone, even with AI assistance, can spend about 2–4 hours/month on maintenance.
- **Hybrid option:** run Notion or ClickUp for tasks now and build only the analytics hub (snapshots + dashboards) first. This is a low-risk path if build capacity is uncertain.
- **Ongoing costs of building:** dependency upgrades, API changes (Meta and TikTok change often), and bus-factor risk. Mitigate with a README, an infra-as-code style Supabase migrations folder, and a simple stack.

### Gaps
- I did not fetch current Zapier and Make pricing.
- I did not fetch the official pricing pages for Notion, ClickUp or monday.com. Figures come from 2026 secondary comparisons.

## 10. Data model outline and phased roadmap with effort estimates

### Takeaway
The model has a relational core of **Event ↔ Venue ↔ Artist ↔ Booking/Offer**, a **Task / TaskTemplate** engine with offsets relative to an event date, **Goals/KeyResults** linked to metrics, and an append-only **MetricSnapshot** store. It fits comfortably in Supabase Postgres. A solo developer with AI assistance can realistically ship an MVP in **4–6 weeks** (part-time to full-time), then add phases over about 3–4 months.

### Cited findings
- Supabase provides Postgres, Auth, Storage, Edge Functions and scheduling within one $25/month plan — [Supabase pricing](https://supabase.com/pricing.md); [Supabase scheduling docs](https://supabase.com/docs/guides/functions/schedule-functions)
- Reference open-source tools such as Plane already combine boards, gantt, kanban and work management on Postgres, showing the pattern is standard — [GitHub makeplane/plane](https://github.com/makeplane/plane)

### Inferences

**Data model outline (Postgres tables; all have `id uuid`, `created_at`, `updated_at`, `created_by`)**

**People & access**
- `profile` (user_id → auth.users, name, avatar, phone)
- `role` enum (owner/admin/lead/member/viewer)
- `membership` (user_id, role)
- `section_member` (section_id, user_id, role_override)

**Sections**
- `section`: gigs/events, social, A&R/artists, merch, marketing, finance, with slug, colour and icon.

**Gigs and A&R**
- `venue` (name, city, capacity, contacts jsonb, notes)
- `artist` (name, type DJ/MC/live, agency, agent_contact, fee_range, socials jsonb, spotify_id, status: scouting/approached/booked/roster, tags)
- `event` (name, venue_id, date_start, doors, curfew, status: idea/hold/confirmed/on-sale/sold-out/done/cancelled, capacity, ticket_target, budget, skiddle_event_id, shopify_collection_id, brief text)
- `booking` / `offer` (event_id, artist_id, slot_time, fee, currency, deal_type flat/vs/door, status offered/accepted/contracted/paid, rider_url, travel jsonb, contract_asset_id)

**Tasks**
- `task` (section_id, event_id?, artist_id?, campaign_id?, title, description, status, priority, assignee_id, due_at, start_at, rrule?, parent_task_id?, template_item_id?, sort_order, completed_at)
- `task_comment`
- `task_checklist_item`
- `task_template` (name, section_id, applies_to: event)
- `task_template_item` (template_id, title, section_id, default_assignee_role, **offset_days** relative to the event date, e.g. −42 announce, −28 on-sale, −1 advance, +3 settlement; offset_anchor: event_date / on_sale_date; depends_on_item_id)
- A server function `apply_template(event_id, template_id)` creates dated tasks. If the event date moves, recalculate open tasks.

**Goals**
- `goal` (period, title, section_id, owner_id)
- `key_result` (goal_id, title, metric_key?, target_value, start_value, current_value, unit, auto_from_metric boolean)

**Metrics**
- `metric_source` (skiddle/shopify/ga4/instagram/tiktok/csv)
- `integration_credential` (source, vault_secret_id, expires_at, status)
- `sync_run` (source, started_at, finished_at, status, rows, error)
- `metric_snapshot` (source, metric_key, entity_type, entity_id, captured_at, value numeric, dims jsonb), indexed on (metric_key, entity_id, captured_at)
- `csv_import` (asset_id, source, mapping jsonb, status)

**Merch**
- `product` / `sku` (shopify_id, name, variant, price, stock)
- Sales are stored as snapshots or `order_line` aggregates.

**Marketing / social**
- `campaign` (event_id?, name, channel, budget, start/end, UTM)
- `content_post` (campaign_id?, event_id?, platform, scheduled_at, status draft/approved/scheduled/posted, caption, asset_ids, post_url, metrics via snapshots)

**Assets and system tables**
- `asset` (storage_path, bucket, mime, size, linked entity type/id, tags), backed by Supabase Storage with RLS-protected buckets.
- `notification`, `notification_pref`, `push_subscription`, `audit_log`.

**Phased roadmap (solo developer with AI coding assistance; estimates are inferences)**

**Phase 0 – Setup (week 1, ~3–5 days)**
- Next.js + Supabase project, auth (magic link / Google), roles and RLS scaffolding, shadcn layout, section nav, PWA manifest, CI deploy.
- Write the schema as Supabase migrations from day 1.

**Phase 1 – MVP (weeks 2–6)**
- Events / venues / artists CRUD.
- Tasks: list, Kanban (dnd-kit) and calendar (Schedule-X/FullCalendar).
- **Event templates with relative offsets.** This is the killer feature.
- "My tasks" view and a daily email digest (Resend + pg_cron).
- File uploads on events and artists.
- **CSV import for Skiddle sales**, plus a basic dashboard of tickets sold vs target per event (Recharts).
- Mobile-responsive layout.
- Estimate: about 80–140 hours.

**Phase 2 – Integrations & analytics (weeks 7–10)**
- Shopify sync (orders/products → snapshots).
- GA4 sync (sessions, users, conversions by source).
- Instagram insights sync with a token refresh job.
- Overview dashboard with KPI cards and trends.
- Goals/OKRs with key results tied automatically to metric keys.
- Web push notifications (iOS Home Screen install flow).
- Estimate: about 60–100 hours.

**Phase 3 – Comms & automation (weeks 11–14)**
- Recurring tasks (RRULE).
- Content calendar for the social section (content_post plus approvals).
- Booking/offer pipeline board for A&R.
- Slack webhook notifications.
- AI features: weekly digest narrative, brief → task-list draft, caption drafts.
- Audit log UI.
- Optionally TikTok sync and WhatsApp utility alerts.
- Estimate: about 50–90 hours.

**Phase 4 – Hardening (ongoing)**
- Finance section (budgets vs actuals per event, settlement sheets).
- Event P&L.
- Off-site backups.
- Error monitoring (e.g. Sentry free tier, not verified).
- Usage review and maintenance runbook.

**Effort caveat:** these are rough estimates based on typical CRUD and dashboard complexity, not sourced benchmarks. The main schedule risks are third-party API approvals: Meta app review, TikTok API access, and whether Skiddle provides any sales data API at all.

### Gaps
- I found no sourced benchmark of build hours for a comparable internal tool. Effort figures are judgement-based.
- I did not verify the Meta app-review timeline or TikTok API approval requirements for 2026.
