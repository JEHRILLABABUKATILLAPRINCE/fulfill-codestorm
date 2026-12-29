# CodeStorm (IGDTUW x Serverpod) — Master Hackathon Plan

## Participant Details
- **Name:** Prince Kumar Jha (`aj5882646@gmail.com`)
- **Organization:** SUNSTAR
- **Hackathon:** CodeStorm — IGDTUW, Delhi (Official Serverpod Event)
- **Format:** Solo Participation | Open Innovation
- **Submission Requirement:** Live Project Deployed on **Serverpod Cloud**
- **Deadline:** 20 January 2027
- **Rewards:** ₹3,00,000 Prize Pool + Pre-Placement Interview (PPI) Opportunity

---

## Why Judges Pick Winners in Serverpod Hackathons
Since **Serverpod** is the official platform sponsor (`serverpod.dev/events`), judges evaluate how well the project uses **Serverpod's core strengths**:
1. **Real-Time Streaming / WebSockets:** Live multiplayer state, instant sync, real-time dashboards.
2. **Type-Safe Dart Backend + Managed PostgreSQL:** Clean YAML models, relational queries, persistent user data.
3. **Serverpod Future Calls:** Scheduled background tasks, streak reminders, automated health/productivity checks.
4. **Zero-Config Web Hosting on Serverpod Cloud:** Instant live URL (`*.serverpod.space` / Serverpod Cloud URL) where judges can test in 1 click without installing anything!

---

## Finalized Project: **Fulfill** — Living Study Village & PCMB Study Studio
- **One-Liner:** A distraction-free study workspace paired with a **10-seat Clash-style Living Study Village** powered by **Serverpod 4.2** real-time sync, PostgreSQL ORM, and automated inactivity siege rules.
- **Problem:** Plain study timers lack social accountability, while gamified apps often feel like noisy cartoons that distract from deep study.
- **Core Features Implemented:**
  - **Solo & 10-Seat Squad Village:** Invite up to 9 friends via a 6-character code (`1 King`, `1 Queen` when female scholars compete, `1 Minister`, `2–3 Sipahi`, `5 Villagers`).
  - **Dynamic Living Village & Town Hall Builder:** Houses dynamically grow for 1–10 members alongside the Grand Royal Mahal and upgradeable campus structures funded by verified study sessions.
  - **PCMB Study Studio & Daily Break Budget:** Focus timer, individual & shared squad quests, daily study targets, and restorative break budgets to prevent burnout.
  - **1-Day & 7-Day Inactivity Siege Engine:** Recurring Serverpod `FutureCall` (`siege_future_call.dart`) triggers siege warnings after 24h idle and detaches inactive members (or ends an abandoned village) after 7 days.
  - **Live Real-Time Sync:** Serverpod 4.2 REST + Server-Sent Events (SSE) + WebSocket streaming (`session.messages`) synced with PostgreSQL.

---

## Step-by-Step Execution Roadmap
- [x] **Step 0:** Workspace setup & CodeStorm hackathon rules verified
- [x] **Step 1:** Lock final project idea (**Fulfill**) & MVP feature list
- [x] **Step 2:** Initialize Serverpod 4.2 project (`crownquest/`) with PostgreSQL `.spy.yaml` models & migrations
- [x] **Step 3:** Build Serverpod Backend (`GameEngineService`, `VillageEndpoint`, `GameApiModule` REST + SSE, `SiegeFutureCall`, integration tests)
- [x] **Step 4:** Build Interactive Frontend UI (Clash-style Living Village, Town Hall 1–10 builder, Grand Royal Mahal, PCMB Study Studio) & wire live Serverpod REST + SSE sync
- [x] **Step 5:** Deploy live to **Serverpod Cloud** (`fulfill-study` -> https://fulfill-study.serverpod.space/) & verify PostgreSQL migrations + public HTTPS URL
- [x] **Step 6:** Multi-tab live SSE verification + added **Individual Scholar Profiles & Study Streaks**, **Direct Name/Profile Rename**, **Kick Out Member**, and **Live Village Chat** (`chat_message` PostgreSQL table + SSE)
- [x] **Step 7:** Add root `README.md` with live Serverpod Cloud URLs & architecture diagram
- [x] **Step 8:** Created 5-slide Pitch Deck ([`Fulfill_CodeStorm_Pitch_Deck.pptx`](Fulfill_CodeStorm_Pitch_Deck.pptx)) + 60-sec Demo Video Script & Unstop copy ([`PITCH_AND_DEMO_SCRIPT.md`](PITCH_AND_DEMO_SCRIPT.md))
- [ ] **Step 9 (Final):** Record 60-second live Demo Video following the script and submit links + PPT on Unstop (before 20 January 2027)
