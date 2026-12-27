# CrownQuest: Darbar & Siege — Game Design & Serverpod 4.2 Architecture

> **Official CodeStorm (IGDTUW x Serverpod) Hackathon Entry**
> **Author:** Prince Kumar Jha (`aj5882646@gmail.com` | SUNSTAR)

---

## 1. Complete Game Mechanics (10-Player Royal Court Edition)

### A. Conflict Zone & Modes (`Solo` vs `10-Player Village`)
- Every **Study Room = A Fortified Village (गढ़ / ग्राम)** inside the **Conflict Zone**.
- **Solo Mode (1 Player):** Build, upgrade, and rule your own personal stronghold while defending against the Siege Warlord.
- **Multiplayer Squad Village (Capacity: Up to 10 Players):**
  - Invite up to 9 comrades (10 total positions) using a 6-character **Darbar Invite Code** (e.g., `DRB-7K9`).
  - Players choose their **Name** and **Gender / Royal Title (`Male` / `Female`)** when entering the Village.

### B. The 10-Position Royal Darbar Hierarchy (Live Healthy Competition!)
Everyone begins as a **Villager**, and live rankings dynamically assign the **10 Royal Positions** based on verified study XP & missions completed:

| Position(s) | Royal Title | Role & Dynamic Rule |
| :--- | :--- | :--- |
| **Seat #1 (Sovereign Throne)** | **King (महाराजा)** *or* **Queen (महारानी)** | Awarded to the **#1 Top Contributor** in the Village (titled `Queen` if female, `King` if male). Grants **1.25x Treasury Gold Bonus**! |
| **Royal Consort / Co-Ruler Rule** | **Queen (महारानी)** | If Seat #1 is held by a male `King` and there is a female warrior in the Village's top court (or top female contributor), she claims the **Queen** throne alongside the Royal Court! |
| **Seat #2 (or #3 with Queen)** | **Minister / Wazir (महामंत्री)** | Chief strategist of the Village — second highest XP earner. Grants **1.15x XP Aura**. |
| **Remaining Top-5 Court Seats** | **Sipahi (सिपाही — Royal Guards)** | 3 Sipahis normally (Seats #3–#5), or 2–4 Sipahis depending on Queen presence — frontline defenders who reduce Siege Boss damage! |
| **Seats #6 – #10 (5 Seats)** | **Villagers (ग्रामवासी)** | The 5 base citizen seats working their way up into the Royal Guard & Darbar! |

> **Total Capacity = 10 Seats:** `1 King + 1 Minister + 3 Sipahi + 5 Villagers = 10` (or `1 King + 1 Queen + 1 Minister + 2 Sipahi + 5 Villagers = 10` when a female contender claims the Queen seat!).

### C. Village Growth, Treasury Earnings & Inactivity Siege Boss
- **Study = Prosperity:** Completing focus sprints & individual missions upgrades **5 Stronghold Structures**:
  1. **Raj-Darbar (Royal Hall)** — Unlocks higher Village Levels & Treasury capacity
  2. **Takshashila Sanctum (Study Library)** — Boosts XP per minute studied
  3. **Koshagar (Royal Treasury)** — Multiplies daily Gold coin generation
  4. **Prakara & Watchtowers (Ramparts)** — Raises max Village Shield & Defense HP
  5. **Sipahi Barracks** — Strengthens defense against overnight Boss raids
- **Rest / Idle Decay:** Extended unscheduled idleness causes Defense Shield HP to slowly erode.
- **1-Day & 7-Day Inactivity Siege Rule ("Kaal-Senapati" Siege Boss):**
  - **24 Hours Without Tasks:** Siege Warlord launches an assault! Village enters `UNDER SIEGE`, losing wall HP and flagging inactive players at risk of detachment.
  - **7 Days Without Tasks:** Inactive member is **detached (exiled)** from the Village; if the entire Village abandons study (or Solo player goes 7 days inactive), the Siege Boss **razes/ends the Village**!

### D. Daily Break Budget & Burnout Balance
- Each student sets a **Daily Break Budget** (e.g., `90 mins` or `2 hours` per day).
- Taking restorative breaks within budget heals Stamina.
- **Skipping Break Time:** Applies a mild **Burnout Debuff** (`-10% XP efficiency` subtle reminder) — encouraging sustainable habits without punishing flow state harshly.

### E. Dual Quest System
1. **Common Village Abhiyan (Shared Multiplayer Quest):** Collective raid target for the whole 10-player Village (e.g., *"Accumulate 1,200 Focus Minutes & 25 Missions to fortify Level 3 Ramparts & repel Kaal-Senapati"*).
2. **Individual Student Missions (Solo & Multiplayer):** Personal daily study targets set by each student (e.g., *"Complete Graph Algorithms Lecture + 4 Problems — 50 mins"*).

---

## 2. Full-Stack Serverpod 4.2 Architecture

- **Backend:** **Serverpod 4.2 (Dart 3.14)** with Managed PostgreSQL ORM, REST/Web API routes, Real-time WebSocket / Streaming updates, and `FutureCall` background siege scheduler.
- **Frontend:** Bespoke, zero-AI-slop **Tactical Strategy RPG Web App** served directly by Serverpod's built-in `webServer` (so `https://<project>.serverpod.space` opens the playable game instantaneously with sub-second load time!) + companion Flutter shell.
- **Aesthetic Direction:** Hand-painted Indian sandstone highland stronghold (`Northgard` / `Banner Saga` / `Supergiant` inspired), Obsidian-Basalt & Forged Antique Brass palette (`#121311`, `#1B1D19`, `#D4A853`, `#C84B31`, `#4A8C6F`), `Cinzel` + `Plus Jakarta Sans` + `JetBrains Mono` typography, synthesized tactical sound cues (horn, anvil upgrade, coin clink, crown fanfare), and zero purple/neon AI clichés.
