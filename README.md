# Fulfill — Living Study Village & PCMB Study Studio

> **Official CodeStorm (IGDTUW × Serverpod) Hackathon Entry**  
> **Live Deployment (Serverpod Cloud):** https://fulfill-study.serverpod.space/  
> **Author:** Prince Kumar Jha (`aj5882646@gmail.com` · SUNSTAR)

---

## What is Fulfill?

**Fulfill** combines a distraction-free **PCMB Study Studio** with a **10-seat Clash-style Living Study Village**, powered end-to-end by **Serverpod 4.2** and managed **PostgreSQL** on **Serverpod Cloud**.

Plain study timers lack social accountability, while noisy gamified apps break deep focus. Fulfill keeps the study workspace calm and structured while turning every verified study block into live village growth, individual daily streaks, cooperative Boss Raids, and real-time squad communication.

---

## Core Features

- **Solo & 10-Seat Multiplayer Study Villages:** Create a 1-seat Solo Village or a 10-seat Squad Village with a 6-character shareable invite code.
- **Dynamic 10-Position Hierarchy (`Posts`):**
  - `1 King` (or `Queen` if female #1), `1 Queen` (top female scholar when a male holds King), `1 Minister`, `2–3 Sipahi`, and `5 Villagers`.
  - Houses on the interactive 2D Village canvas dynamically grow and style themselves by rank — from **Woodland Thatch Homes** up to the **Grand Royal Mahal**.
- **Individual Scholar Profiles & Study Streaks:**
  - Every resident has an individual profile displaying **Study Streak (days)**, **Focus Bio Tag**, **Village Level**, **Boss Damage**, **Today's Study Minutes**, and **Completed Missions**.
  - Edit your display name, gender/royal path, study bio tag, and village name live from the **Profile & Room** tab (or the quick **Edit Name & Profile** button).
- **Live Village Chat (`#village-hall`) with Photo & Voice Notes:**
  - Real-time squad messaging with **text, compressed study photos (click-to-zoom lightbox), and 30-second voice notes**, persisted in PostgreSQL (`chat_message`) and pushed instantly to all connected browsers via **Serverpod Server-Sent Events (SSE)** + unread notifications & quick Pomodoro status chips.
- **Village Admin (Founder) Controls:**
  - The member who creates a Village is automatically assigned as **Village Admin** (`founderMemberId`), enforced on the Serverpod backend and PostgreSQL.
  - **Admin-Only Kick Out:** Only the Village Admin can kick residents out from the **Posts** leaderboard, **Scholar Profile Inspector**, or **Chat Roster** — instantly freeing a house plot and recalculating ranks live.
  - **Admin-Only Chat ON / OFF (Focus Lock):** The Village Admin can toggle Village Chat **OFF** during intense exam/study blocks (pausing member chat while allowing Admin announcements) and turn it back **ON** anytime.
- **Customizable Study-Hours Head Element Aura (0h → 6h → 14h MAX):**
  - Every resident displays an animated elemental aura above their head on the 2D Village & Boss Raid canvases: `< 6h` shows a small flame/element, `6h–14h` grows progressively stronger, and `14h` locks at **MAX Fixed** with a radiant halo.
  - Each scholar can customize their element (**🔥 Fire**, **💧 Water**, **⚡ Electricity**) or **✕ Remove** it anytime, synced live via PostgreSQL & SSE.
- **PCMB Study Studio, Fair 100 pts/hr Scoring & Deep Focus Lock:**
  - **Fair Proportional Study Points (`100 pts / hour`):** Tracks real elapsed focus seconds — turning the timer on for 2 minutes and stopping early only awards proportional points (`~3 pts`, `0` Boss Strikes), never full `100 pts`. Completing a full 60-minute hour awards `+100 Study Points` & `+2 Boss Strikes`.
  - **Deep Focus Lock (Zero-Distraction Continuous Study Mode):** Fullscreen Do-Not-Disturb overlay with **Tab-Switch Distraction Guard** (auto-pauses timer if you switch tabs), **Continuous Auto-Flow** across study hours, ambient soundscapes (Soft Rain / Forest Wind), and inline formula notes.
- **1-Day & 7-Day Inactivity Siege Engine:**
  - Recurring Serverpod `FutureCall` (`SiegeFutureCall`) evaluates inactivity every 15 minutes: 24h idle triggers a Boss Siege warning; 7 days idle resets streaks and detaches slackers (or ends an abandoned village). Includes one-click Judge Simulation buttons in **Profile & Room**.

---

## Serverpod 4.2 Architecture

```
Browser / Multi-Tab Clients
        │
        ├── GET  /                       (Serverpod Relic SpaRoute -> Living Village Web App)
        ├── POST /api/game/*             (Create, Join, Profile, Kick, Chat, Mission, Complete, Break, Plan, Upgrade, Simulate)
        ├── GET  /api/game/events/:id    (Live Server-Sent Events bridged to session.messages)
        └── RPC/WS VillageEndpoint       (Type-safe Serverpod Endpoints + watchVillage stream)
                        │
                        ▼
           Serverpod 4.2 (Dart Backend)
            ├── GameEngineService        (Ranking, Streaks, Boss Raid, Kick Out, Chat, Siege)
            ├── SiegeFutureCall          (Recurring 15-min inactivity sweep)
            └── Managed PostgreSQL       (village, village_member, quest_mission, activity_event, chat_message)
```

### Key Server Files
- [`lib/server.dart`](crownquest/crownquest_server/lib/server.dart) — Routes, `SpaRoute`, cloud storage, and recurring `SiegeFutureCall`.
- [`lib/src/services/game_engine_service.dart`](crownquest/crownquest_server/lib/src/services/game_engine_service.dart) — Core domain logic (10-seat Darbar hierarchy, streaks, profile editing, kick out, chat, boss combat, inactivity engine).
- [`lib/src/web/routes/game_api_route.dart`](crownquest/crownquest_server/lib/src/web/routes/game_api_route.dart) — REST API + live SSE stream (`session.messages`).
- [`lib/src/endpoints/village_endpoint.dart`](crownquest/crownquest_server/lib/src/endpoints/village_endpoint.dart) — Type-safe Serverpod RPC & WebSocket streaming endpoints.
- [`lib/src/models/`](crownquest/crownquest_server/lib/src/models/) — `.spy.yaml` PostgreSQL schema models (`village`, `village_member`, `quest_mission`, `activity_event`, `chat_message`, `village_snapshot`).
- [`web/game/index.html`](crownquest/crownquest_server/web/game/index.html) — Self-contained interactive 2D Living Village, PCMB Study Studio, Boss Raid Arena, Live Chat, and Profile UI.

---

## Live Links (Serverpod Cloud)

| Surface | URL |
| :--- | :--- |
| **Web App (Primary)** | https://fulfill-study.serverpod.space/ |
| **Health Endpoint** | https://fulfill-study.serverpod.space/api/game/health |
| **API Server** | https://fulfill-study.api.serverpod.space/ |
| **Serverpod Insights** | https://fulfill-study.insights.serverpod.space/ |

---

## Running & Deploying

```bash
# Install dependencies & analyze server
cd crownquest/crownquest_server
dart pub get
dart analyze

# Deploy updates to Serverpod Cloud
scloud deploy
```
