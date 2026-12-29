# Fulfill — 60-Second Demo Video Script & Unstop Submission Kit

> **Hackathon:** CodeStorm (IGDTUW × Serverpod)  
> **Live App URL:** https://fulfill-study.serverpod.space/  
> **GitHub Repo:** https://github.com/JEHRILLABABUKATILLAPRINCE/fulfill-codestorm  
> **Pitch Deck:** [`Fulfill_CodeStorm_Pitch_Deck.pptx`](Fulfill_CodeStorm_Pitch_Deck.pptx)  
> **Participant:** Prince Kumar Jha (`aj5882646@gmail.com` · SUNSTAR)

---

## Part 1: 60-Second Demo Video Script (Shot-by-Shot)

**Pre-Recording Setup (15 seconds before hitting Record):**
1. Open **2 side-by-side Chrome windows** (or 1 main + 1 narrow tab) both on `https://fulfill-study.serverpod.space/` (hard-refreshed with `Ctrl + Shift + R`).
2. In Tab 2, click **Profile & Room → Join a Friend's Live Village** using Tab 1's 6-character Invite Code so both tabs show the same live Village synced via **Serverpod SSE**.
3. Record at `1080p` using OBS / Loom / Windows Game Bar (`Win + Alt + R`).

| Time | On-Screen Action | Spoken Voiceover (Clean English — ~130 words) |
| :--- | :--- | :--- |
| **0:00 – 0:12** | Show **1. Village** tab. Click a scholar's house to open their **Scholar Profile** (Streak, Post, Head Aura). Click **💧 Water → ⚡ Electricity → 🔥 Fire** in the Head Element Aura bar below the canvas. | *"Hi, I'm Prince, and this is **Fulfill** — a distraction-free PCMB Study Studio paired with a 10-seat Living Study Village, deployed live on **Serverpod Cloud**. Every scholar's real study hours grow an animated elemental aura above their head — Fire, Water, or Electricity — scaling from under 6 hours up to a 14-hour max halo."* |
| **0:12 – 0:26** | Switch to **2. Study Studio**. Select **`1h · 100pt`** mode, click **Start Session**, then click **🔒 Enter Deep Focus Lock**. Show the fullscreen DND overlay, the **100 pts/hr** proportional meter, and quickly switch tabs once to show the **Tab-Switch Guard** auto-pausing. Exit Focus Lock. | *"Unlike timers that are easy to cheat, Fulfill enforces fair proportional scoring — 100 points per completed hour, so stopping after 2 minutes only gives 3 points. And our fullscreen Deep Focus Lock mutes all distractions and auto-pauses if you switch tabs."* |
| **0:26 – 0:40** | Switch to **5. Village Chat** in both side-by-side tabs. Send a message (or photo) from Tab 1 — watch it appear **instantly in Tab 2 via Serverpod SSE**. Click **Turn Chat OFF** as Village Admin to show Focus Lock mode. | *"Squadmates coordinate live in `#village-hall` with text, compressed study photos, and 30-second voice notes — persisted in PostgreSQL and synced instantly across tabs via Serverpod Server-Sent Events. The Village Founder gets server-enforced Admin controls to lock chat during focus hours or kick inactive members."* |
| **0:40 – 0:52** | Switch to **3. Boss Raid** and click **Solo Strike** or **Watch Village Raid** so the squad attacks the Forest Boss together. Briefly show **4. Posts** (10-seat Darbar hierarchy). | *"Verified study blocks earn Boss Strike Points. Squads battle the Forest Boss together to level up their Town Hall and climb the 10-seat hierarchy from Villager to King or Queen."* |
| **0:52 – 1:00** | Switch to **6. Profile & Room**, click **Simulate 1-Day Idle** (siege warning), and end on the live URL `fulfill-study.serverpod.space`. | *"Under the hood, a recurring Serverpod `FutureCall` enforces 1-day siege warnings and 7-day inactivity detaches. Try Fulfill live right now on Serverpod Cloud — thank you!"* |

---

## Part 2: Ready-to-Paste Unstop Submission Copy

### Project Title
`Fulfill — Living Study Village & PCMB Study Studio`

### Short Tagline (1-Liner)
`A calm, anti-cheat PCMB Study Studio paired with a real-time 10-seat Clash-style Living Study Village powered by Serverpod 4.2 & PostgreSQL.`

### Problem Statement
Plain study timers have zero social accountability, making it effortless for students to quit after 5 minutes. Meanwhile, gamified apps often look like noisy cartoons that break deep focus, allow users to game points by starting and immediately stopping timers, and turn group study chats into off-topic distractions.

### Solution
**Fulfill** pairs a distraction-free **PCMB Study Studio** with a live **10-seat Living Study Village** hosted on **Serverpod Cloud**:
- **Fair 100 pts/hr Proportional Scoring:** Tracks real elapsed study seconds (stopping after 2 minutes awards only `+3 pts` and `0` Boss Strikes; completing a full 60-minute hour awards `+100 Study Points` & `+2 Boss Strikes`).
- **Deep Focus Lock (Zero-Distraction Continuous Mode):** Fullscreen Do-Not-Disturb overlay with a **Tab-Switch Distraction Guard** (auto-pauses timer if you leave the tab), ambient soundscapes (Soft Rain / Forest Wind), inline revision notes, and Continuous Auto-Flow across study hours.
- **10-Seat Living Village & Customizable Head Element Auras:** Solo (1-seat) or Squad (10-seat) villages with dynamic Darbar hierarchy (`King`, `Queen`, `Minister`, `Sipahi`, `Villager`) and animated Fire / Water / Electricity head auras that grow from `<6h` up to a `14h MAX` radiant halo (or can be removed anytime).
- **Live Multi-Tab Village Chat + Admin Controls:** Real-time `#village-hall` messaging with text, compressed study photos (lightbox), and 30-second voice notes persisted in PostgreSQL and streamed via Serverpod SSE. The Village Founder has server-enforced Admin controls to **Kick** members or toggle **Chat ON/OFF (Focus Mode)**.
- **Automated 1-Day & 7-Day Inactivity Siege Engine:** A recurring Serverpod `FutureCall` (`SiegeFutureCall`) evaluates inactivity every 15 minutes — triggering Boss Siege warnings after 24h idle and detaching slackers after 7 days.

### How We Used Serverpod 4.2
- **Managed PostgreSQL ORM (`.spy.yaml`):** 5 relational tables (`village`, `village_member`, `quest_mission`, `activity_event`, `chat_message`) with automated Serverpod migrations.
- **Real-Time Pub/Sub (`session.messages` + SSE & WebSockets):** Instant multi-tab synchronization for chat, presence, ranks, head auras, admin actions, and Boss combat.
- **Recurring Background Jobs (`FutureCall`):** `SiegeFutureCall` runs every 15 minutes to enforce study accountability automatically.
- **Zero-Config Hosting on Serverpod Cloud:** Full Dart backend + Relic `SpaRoute` frontend deployed live with HTTPS at `https://fulfill-study.serverpod.space/`.

### Links to Paste in Unstop
- **Live Serverpod Cloud Deployment:** `https://fulfill-study.serverpod.space/`
- **GitHub Repository:** `https://github.com/JEHRILLABABUKATILLAPRINCE/fulfill-codestorm`
- **Pitch Deck (PPTX):** `Fulfill_CodeStorm_Pitch_Deck.pptx` (in repo root)
