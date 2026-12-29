# Triage — Sarthax open issues & draft PRs (2026-12-29)

Fork work targets `vonmichaeljohnson/darkstar-to-valhalla` → `main` only.
Upstream (`sarthax/darkstar-to-valhalla`) is read-only reference. Each fix PR cites `Helps sarthax#N` (or the complementary draft).

## Ranking criteria

1. Concrete code I can finish and verify offline (`luac5.1 -p` where Lua, SQL import sanity, C++ compile where practical).
2. Prefer `ready`, `status:active`, or **P0**.
3. Lowest risk / smallest blast radius.
4. Skip: pure research/docs, >Lv90 / Adoulin+, and work that needs a live server to decide values.

## Ranked work list (do in order)

| Rank | Upstream | Kind | Why now | Notes |
|------|----------|------|---------|-------|
| 1 | **#60** | P0 bug | Narrow C++ fail-closed guard in `gardenutils::DebugCommand`; offline synthetic tests | No draft PR yet. Confirmed still broken on current main. |
| 2 | **#51** (draft PR) | Bug | 13-line null/`MAX_CONTAINER_ID` guard on packet `0x03A` | Complement draft PR #51; port + verify on fork. |
| 3 | **#83** | Audit / docs+assert | Confirm Valhalla uses DSP `CHOCOBO_LICENSE=138`, Airship 8/9; document remap | Mostly confirmation; headless already remaps. Small docs/comment PR if gaps found. |
| 4 | **#111** | `ready` | Portable race HMAC / Linux map build qualification | Build on closed drafts #107–#110; remaining gap is Linux/OpenSSL path qualification, not redesign. |
| 5 | **#112** | `ready` | Bound uncertain gil/ticket betting mutations | Draft #113 closed into later racing candidates; check remaining gaps vs `betting_mutation.lua` already on main before coding. |
| 6 | **#95** / draft **#96** | `ready` + draft | AH-TXN-1C direct-return consumer (offline, fail-closed) | Complements drafts #91–#94 stack; **no gameplay wiring**; stay inside owned files. |
| 7 | AH drafts **#91–#105** remainder | Drafts | Only fill gaps not already in those drafts (pagination #91, txn #92/#94, safety #98, etc.) | Do **not** compete with open drafts; #88 deferred; #101 needs owner decision first. |
| 8 | Racing epic **#87** residual | `ready` (partially shipped) | Phase 1 merged (#107); later phases have closed drafts | Only remaining offline-verifiable gaps after #111/#112. |
| 9 | Raising **#55** / draft **#106** | Draft open | Handkerchief mechanic already implemented in draft | Complement only if draft leaves a clear offline gap; do not re-port. |

## Skipped (this pass)

| Item | Reason |
|------|--------|
| Trust **#63–#75** (drafts #65/#67/#69/#71/#73/#75) | Research / docs / offline policy contracts — not gameplay fill; high doc volume, low Valhalla gameplay payoff for this pass. |
| Headless proto **#76–#82** | Packet audit / bot-side; needs headless client decisions; many are document-or-fix with live bot. |
| **#56/#58/#59** | Design / feasibility research. |
| **#61/#62** | Research. |
| **#84** | Deferred DNC / modern LSB semantics. |
| **#85** / draft **#86**, draft **#117** | Docs / recon only. |
| **#88** | Explicitly deferred; not ready for assignment. |
| **#101** | Architectural owner decision required before code. |
| Slice trackers **#1–#47** (assault, salvage, voidwatch, run-geo, mog tablets, heroines, homepoint, sunbreeze, etc.) | Mostly already **in main**; remaining work is live qualification / DAT ids / navmesh — cannot decide offline. |
| Anything Adoulin+ / >90 | Out of Valhalla scope. |

## Upstream draft PR inventory (open drafts, reference only)

| Draft | Title | Complements |
|-------|-------|-------------|
| #51 | validate inventory sort container IDs | Rank 2 |
| #65/#67/#69/#71/#73/#75 | Trust research series | Skipped |
| #86 | slice documentation recon | Skipped |
| #91 | AH seven-slot pagination (#89) | Rank 7 |
| #92 | AH managed SQL txn (#90) | Rank 7 |
| #94 | AH cancel txn (#93) | Rank 7 |
| #96 | AH cancel consumer (#95) | Rank 6 |
| #97–#105 | AH integration / buy / gil / RC / legacy safety | Rank 7; #103↔#101 decision |
| #106 | Chocobo raising handkerchief (#55) | Rank 9 |
| #117 | housekeeping recon docs | Skipped |

Closed/merged racing drafts #107–#116 are history for #87/#111/#112 — use as approach reference, do not re-open competing stacks.

## Verification tools available here

- Lua syntax: `luac5.1 -p` when installed; otherwise structural review.
- SQL: `tools/check_sql_id_collisions.py`, `tools/sqlcheck.py`.
- C++: `g++` available; full map-server link may be incomplete in this environment — prefer focused translation-unit checks / offline harnesses.
- No live MariaDB, client DATs, or navmesh.

## Known ID collisions (do not reuse)

Pool IDs already used include: **6695, 6996–6998, 7028, 7029, 7058, 7060**. Always re-check against `main` and every open fork/upstream PR before allocating new pool/group/drop IDs.

## Progress (fork PRs)

| Rank | Upstream | Fork PR | Status |
|------|----------|---------|--------|
| — | triage | #176 | TRIAGE.md landed |
| 1 | #60 | #177 | **Open.** Negatives except `-1` rejected; C++ harness exercises real `garden_debug_select.h` (pots unchanged on refuse). |
| 2 | #51 | #178 | **Closed** — duplicates Sarthax draft #51 (comment-only delta). |
| 3 | #83 | #180 | **Open.** MountID 0 → KI 138 only; MountID ≥ 1 keep `3072+MountID`. |
| 4 | #111 | #184 | Linux HMAC probe; also upstream as sarthax#275. |
| 5 | #112 | #186 | **Closed** — receipt only; code already on `main`. |
| 6–7 | AH #88–#101 | — | **No fork PR.** Full draft stack #91–#105 covers offline work; #88 deferred; #101 needs owner decision. Do not rewrite drafts. |
| 8 | #87 racing residual | — | **No fork PR.** Closed drafts #107–#116 are already ancestors of `main`. Remaining PHASE3C items (chocobucks, grandstand, city gates) are DAT/capture/live-blocked. Linux build uses `gensources.sh` → `sources.am` from vcxproj (not legacy `src/map/Makefile.in`). |
| 9 | #55 / draft #106 | #185 | **Closed** — tree identical to draft #106. Handkerchief stays with Sarthax draft; guild-shop Lost Chick owners remain DAT-blocked. |
