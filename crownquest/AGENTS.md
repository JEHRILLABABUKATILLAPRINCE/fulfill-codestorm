# CrownQuest: Darbar & Siege — Flutter & Serverpod 4.2 Project

**CrownQuest: Darbar & Siege** is a tactical strategy-RPG productivity & study stronghold application built for **CodeStorm (IGDTUW x Serverpod)**.

## Architecture Overview
- **Backend (`crownquest_server`)**: Serverpod 4.2 (Dart 3.14) with Managed PostgreSQL ORM (`Village`, `VillageMember`, `QuestMission`, `ActivityEvent`), Real-Time Streaming (`VillageEndpoint.watchVillage` & `/api/game/events/:id` SSE), and `SiegeFutureCall` recurring scheduler enforcing 24h Siege Warnings and 7-Day Inactivity Detachment / Village Wipeout.
- **Tactical RPG Web Client (`crownquest_server/web/game`)**: Zero-AI-slop tactical strategy RPG interface served directly by Serverpod's Relic `webServer` via `SpaRoute` at `/` (port `8082` locally, root URL on Serverpod Cloud).
- **10-Seat Royal Darbar Hierarchy**: Supports Solo mode (`1` player) and Multiplayer Squad mode (up to `10` players: `1 King`, optional `1 Queen` when a female contender is active in the court, `1 Minister`, `2–3 Sipahi` Royal Guards, and `5 Villagers`).

## Serverpod Runner & MCP Workflow

The server and Flutter app run under the Serverpod runner, a background process per server package. The user attaches to it with `serverpod start`. If nothing is running, start it with `serverpod runner start` in `crownquest_server`, or launch the server directly with `dart run bin/main.dart --apply-migrations`.

ALWAYS use the MCP server when available for:
- `create_migration` and `apply_migrations` for database schema updates.
- `create_repair_migration` if the database has drifted out of sync with migrations.
- `tail_server_logs`, `tail_runner_logs`, and `tail_flutter_logs`.
- `hot_reload` / `hot_restart` and `spawn_flutter_app`.

NEVER edit generated code (`crownquest_server/lib/src/generated/` or `crownquest_client/`). Edit `.spy.yaml` models, endpoints, services, or `lib/server.dart`, then run `serverpod generate`.

## Checklist After Changes
1. `dart analyze` (CLI)
2. `dart format` (CLI)
3. `serverpod create-migration` (if `.spy.yaml` table definitions changed)
4. `dart test` in `crownquest_server` (uses embedded PostgreSQL automatically; no Docker required)
