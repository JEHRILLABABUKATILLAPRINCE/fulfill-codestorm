# Fulfill — CodeStorm (IGDTUW) Serverpod Cloud Deployment & Pitch Guide

## 1. Getting a Public Internet Link (`https://...`) via Serverpod Cloud

Kyunki Unstop par **`Project Submission (Deployed on serverpod)`** stage mein public internet deployment link submit karna hai:

```bash
cd /home/antigravity/codestorm/crownquest/crownquest_server
serverpod cloud launch
```
- Browser sign-in link aayega -> apne Serverpod Cloud free-trial account se login karo.
- Project ID **`fulfill`** (ya `fulfill-study`) choose karo aur PostgreSQL database enabled rakho.
- Serverpod Cloud tumhara public HTTPS link generate kar dega jo duniya mein kisi bhi phone/laptop par khulega!

---

## 2. 5-Slide Pitch Deck Blueprint for Fulfill

1. **Title:** **Fulfill** — *Monotonic Study Workspace Meets 10-Seat Village Accountability* (Built on Serverpod 4.2 + PostgreSQL).
2. **Problem:** Study timers lack social accountability, while gamified apps look like noisy cartoons that distract from actual studying.
3. **Solution (`Fulfill`):**
   - Clean, distraction-free **Monotonic Study Workspace** (Focus Timer, Syllabus Tasks, Daily Study & Break Hours Budget).
   - **10-Seat Study Village:** Solo (1 seat) or Squad (10 seats: `1 King`, `1 Queen` when female scholars compete, `1 Minister`, `2–3 Sipahi`, `5 Villagers`).
   - **High-Stakes Consistency:** Study hours upgrade the 5 Campus Districts; **1 day** idle triggers Siege decay, **7 days** detaches slackers or ends the Village.
4. **Serverpod 4.2 Architecture:** Type-safe `.spy.yaml` PostgreSQL ORM + `session.messages` Real-Time Streams/SSE + `SiegeFutureCall` recurring inactivity scheduler + Relic `SpaRoute`.
5. **Live Demo Flow (60 Seconds):** Start Focus / Complete DSA Task -> Watch live promotion from `#4 Sipahi` to `#1 King` -> Upgrade *Central Hall* on the architectural Village SVG -> Test 1-Day & 7-Day Inactivity Rules.
