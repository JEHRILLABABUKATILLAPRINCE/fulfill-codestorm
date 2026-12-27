# Fulfill — Study Workspace & 10-Seat Study Village

**Official Submission for CodeStorm Hackathon (IGDTUW, Delhi x Serverpod)**
- **Author:** Prince Kumar Jha (`aj5882646@gmail.com` | SUNSTAR)
- **Stack:** Serverpod 4.2 (Dart 3.14) • Managed PostgreSQL • Real-Time Streams & SSE • Serverpod FutureCalls • Monotonic Web Client

---

## Overview

**Fulfill** balances a distraction-free, monotonic **Deep-Work Study Workspace** with a **10-Seat Study Village** accountability system:
1. **Study Workspace Core:** Pomodoro & Deep-Work Focus Timer (`25m`, `45m`, `60m`, `90m`), Subject Task Planner (*DSA*, *Systems*, *DBMS*, *Math*, *Project*), Individual Daily Study Target, and Daily Break Hours Budget (with mild `-10% XP` burnout reminder if breaks are skipped, and slight Stability decay if over-resting past break budget).
2. **Solo Room or 10-Member Study Village:**
   - **Solo Mode (1 Seat):** Private study room & personal campus progression.
   - **Multiplayer Village (Up to 10 Seats):** Invite up to 9 study partners via a 6-character Room Code, share a **Common Village Goal**, and track live peer focus status.
3. **10-Position Village Hierarchy (Healthy Study Competition):**
   - Everyone starts as **`Villager`**.
   - Ranked live by verified study XP & tasks across 10 seats:
     - **#1 Top Scholar:** **`King`** (or **`Queen`** if female)
     - **Queen Seat in Mixed Group:** When #1 is male `King` and an active female scholar is in the room, the top female scholar holds **`Queen`**!
     - **Next Highest:** **1 `Minister`** + **2–3 `Sipahi`**
     - **Seats #6 – #10:** **5 `Villagers`**
4. **Village Growth & 1-Day / 7-Day Accountability (`SiegeFutureCall`):**
   - Study coins upgrade 5 campus districts (*Central Hall*, *Study Library*, *Commons Treasury*, *Perimeter Wall*, *Sipahi Post*).
   - **24 Hours Inactive:** Triggers Siege Warning (`-38 Stability`).
   - **7 Days Inactive:** Detaches inactive members from the room, or ends an abandoned Village.

---

## Deploying Live to Serverpod Cloud (Public Link for Unstop)

```bash
cd /home/antigravity/codestorm/crownquest/crownquest_server
serverpod cloud launch
```
