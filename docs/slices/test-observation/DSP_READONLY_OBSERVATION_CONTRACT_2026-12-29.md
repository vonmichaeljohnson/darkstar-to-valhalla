# Read-only DSP test observation and correlation contract

**Issue:** [sarthax#56](https://github.com/sarthax/darkstar-to-valhalla/issues/56)  
**Date:** 2026-12-29  
**Status:** design / source audit only — **no runtime instrumentation authorized**  
**Downstream:** [#58](https://github.com/sarthax/darkstar-to-valhalla/issues/58) oracle matrix · [#59](https://github.com/sarthax/darkstar-to-valhalla/issues/59) fingerprint  
**Cross-repo:** `xiheadless-dsp#104/#105` · `FFXI-Mission-Toolkit#1197/#1198/#1211`

Pinned tree for citations: fork `main` at the tip this PR lands on. Re-verify line numbers after merge if adjacent churn lands first.

---

## Why

A client packet acknowledgement cannot always prove quest flags, persisted inventory/missions, mob AI decisions, or server-side state transitions. Disposable-server headless tests need a **least-privilege, read-only** way to correlate what the client saw with what the map process believes — without mutating world state, opening production DB write paths, or leaking secrets.

## Non-goals

- No new map-server subsystem, packet opcode, or SQL observer.
- No production deployment; disposable development characters only.
- No credentials, session keys, or raw conf serialization in evidence.
- No gameplay behavior changes. Implementation requires a separate reviewed issue after #56/#58.

---

## 1. Client-verifiable vs server-authoritative assertions

| Assertion class | Client can prove (packets / UI) | Needs server authority | Notes |
|---|---|---|---|
| Zone entry / CS start | Partial: `0x0A`, `0x32`/`0x34`, `0x52` | CS *outcome* flags, event-arg meaning | Client sees CSID; persistence is server-side |
| Quest accepted/complete | Partial: `0x56` quest/mission log | `m_questLog` + `chars.quests` after relog | Log may lag; TOAU packing quirks |
| Mission current ID | Partial: `0x56` | `m_missionLog[].current` + `chars.missions` | Same packet family |
| Key item grant | Partial: `0x55` | `keys.tables[]` + `chars.keyitems` | Bit meaning needs sourced KI id |
| Inventory add/remove | Strong: `0x20` / `0x1E` / `0x1D` / `0x1C` | Persistence after logout (`char_inventory`) | Finish proves sync, not durability |
| Char vars / script progress | Weak / none | `char_vars` via `getVar` / `GetVar` | No dedicated client mirror packet |
| Mob claim owner | Partial: `0x0E` owner @ `0x2C` | `battleutils::ClaimMob` + enmity | Packet shows id; AI timing is server |
| Damage / death | Partial: `0x28`, `0x29`, HP in `0x0E` | `TakePhysicalDamage`, `onMobDeath` side effects | Death visible; rewards often need server |
| Mob AI decision | Weak | `GetMobAction`, `mobskilldiag` locals | Client sees animation after the fact |
| Build / env fingerprint | None from gameplay packets | `GIT_VER`, `CLIENT_VER`, schema markers | Feeds #59 |

---

## 2. Prefer existing diagnostics (no duplicate subsystem)

### GM command surface

`CCommandHandler::call` (`src/map/commandhandler.cpp`) loads `scripts/commands/<name>.lua` and enforces `cmdprops.permission` vs `PChar->m_GMlevel`. Any human-driven observation must stay inside this permission model for production chars; disposable test chars may hold elevated GM only on local maps.

| Command | Path | Read API |
|---|---|---|
| `!checkquest` | `scripts/commands/checkquest.lua` | `targ:getQuestStatus` |
| `!checkmission` | `scripts/commands/checkmission.lua` | `targ:getCurrentMission` |
| `!checkvar` | `scripts/commands/checkvar.lua` | `targ:getVar` / `GetServerVariable` |
| `!checklocalvar` | `scripts/commands/checklocalvar.lua` | `targ:getLocalVar` |
| `!hasitem` | `scripts/commands/hasitem.lua` | `targ:hasItem` |
| `!haskeyitem` | `scripts/commands/haskeyitem.lua` | `targ:hasKeyItem` |
| `!getid` | `scripts/commands/getid.lua` | cursor target id |
| `!getmobaction` | `scripts/commands/getmobaction.lua` | `GetMobAction` |
| `!mobskilldiag` | `scripts/commands/mobskilldiag.lua` | HP%/TP/pool/MOBMODs (print only) |
| `!checknav` | `scripts/commands/checknav.lua` | navmesh position (no mutate) |
| `!logpos` | `scripts/commands/logpos.lua` | CSV to **map console** via Lua `print` |

### Console macros

`ShowInfo` / `ShowDebug` / `ShowWarning` / `ShowError` / `ShowScript` (`src/common/showmsg.h`) are acceptable *sinks* for structured lines (same pattern as `!logpos`), not a mandate for a new service.

### Authority load/save (observe after, do not wrap as write API)

- `charutils::LoadChar` / `LoadInventory` — `src/map/utils/charutils.cpp`
- `SaveQuestsList` / `SaveMissionsList` — same file (mutations; evidence may record *post-save* getters only)

---

## 3. Exact getters (source-backed)

| Domain | Memory | Persist | C++ | Lua |
|---|---|---|---|---|
| Quests | `CCharEntity::m_questLog[]` | `chars.quests` | bit tests in quest status path | `player:getQuestStatus(log, id)` → 0/1/2 (`lua_baseentity.cpp` `getQuestStatus`) |
| Missions | `m_missionLog[]` | `chars.missions` | `m_missionLog[id].current` | `getCurrentMission`, `hasCompletedMission` |
| Key items | `PChar->keys.tables[]` | `chars.keyitems` | `charutils::hasKeyItem` / `seenKeyItem` | `hasKeyItem`, `seenKeyItem` |
| Inventory | `PChar->getStorage(loc)` | `char_inventory` | `charutils::HasItem` | `hasItem`, `getFreeSlotsCount`, `getStorageItem` |
| Char vars | DB-backed | `char_vars` | `charutils::GetVar` | `getVar` |
| Local vars | entity map | none | `CBaseEntity::GetLocalVar` | `getLocalVar` |
| Zone | `loc` | `chars.pos_*` | `getZone()` | `getZoneID`, `getZoneName` |

There is no first-class Lua `getMissionStatus`; combine `getCurrentMission` + `hasCompletedMission` + optional `getVar`.

---

## 4. Combat observation hooks (read-only tap points)

| Hook | Path | Role |
|---|---|---|
| `battleutils::ClaimMob` | `src/map/utils/battleutils.cpp` | Sets `mob->m_OwnerID`, status update mask |
| Claim on wire | `src/map/packets/entity_update.cpp` | `0x0E` writes owner id |
| `TakePhysicalDamage` | `battleutils.cpp` | Authoritative damage pipeline |
| `luautils::OnMobDeath` | `src/map/luautils.cpp` | Zone `onMobDeath` / `onMobDeathEx` |
| Engage / fight / despawn | `OnMobEngaged`, `OnMobFight`, `OnMobDespawn` | Timing side-effect points |
| Action / message packets | `packets/action.cpp` (`0x28`), `message_basic.cpp` (`0x29`) | Headless-visible combat |

**Constraint:** instrumenting these with mutating side effects is out of scope. #58 may classify which assertions are provable from existing GM prints / post-hoc getters only.

---

## 5. Correlation envelope (design sketch)

Align field names with Headless `#105` / Toolkit `#1198` once those schemas are readable. Private `sarthax/xiheadless-dsp` was **not** mountable in the environment that authored this doc (`docs/xiheadless-recovery.md`); treat Headless as schema owner and re-sync names on review.

```json
{
  "execution_id": "uuid",
  "server_build_sha": "from GIT_VER",
  "client_ver": "from version.info CLIENT_VER",
  "ts_utc": "ISO-8601",
  "char": { "id": 0, "name": "dev_only", "zone_id": 0 },
  "entity": { "id": null, "type": "npc|mob|none" },
  "scenario": "npc_quest|inventory|combat",
  "observed": {},
  "provenance": {
    "source": "gm_command|packet|lua_getter|console_log",
    "symbol": "CLuaBaseEntity::getQuestStatus",
    "path": "src/map/lua/lua_baseentity.cpp"
  },
  "authority": "client_partial|server_required"
}
```

### Scenario examples

**NPC / quest**

```json
{
  "quest_log": 0,
  "quest_id": 12,
  "quest_status": 1,
  "csid": null,
  "packets_seen": ["0x34", "0x56"],
  "server_getQuestStatus": 1
}
```

**Inventory**

```json
{
  "item_id": 4096,
  "has_item_server": true,
  "packets_seen": ["0x20", "0x1D"],
  "relogin_has_item": null
}
```

**Combat**

```json
{
  "mob_id": 0,
  "claim_owner_id": 0,
  "packet_owner_id": 0,
  "mob_dead": true,
  "packets_seen": ["0x0E", "0x28", "0x29"],
  "onMobDeath_side_effects": "server_required"
}
```

IDs in examples are **placeholders for schema shape only** — replace with sourced quest/item/mob ids before any live run. Never invent production ids in harness fixtures.

---

## 6. Security and disclosure

| Secret / PII | Where | Rule |
|---|---|---|
| MySQL password / host | `conf/map_darkstar.conf`, `login_darkstar.conf`, `search_server.conf` | Never serialize conf |
| Account password hash | `accounts.password` | Never |
| Session key | `accounts_sessions.session_key` (lobby write / map read) | Never — takeover risk |
| Real player login / email | `accounts.login`, `accounts.email` | Dev chars only; redact otherwise |
| Packet crypto material | map session / blowfish path | Never |
| Raw SQL in ShowSQL logs | console | Strip from exported evidence |

**Access sketch:** disposable GM-capable chars on a local map process; no production hooks; prefer existing `!check*` / console LOGPOS-style lines over opening DB sockets to harnesses.

**Performance sketch:** event-driven snapshots on known transitions (quest save, inventory finish, mob death) beat polling every tick; bound payload size; sample combat at claim/death, not every `TakePhysicalDamage` call.

---

## 7. Headless-visible packet types (high level)

| Type | Source class | Partially proves |
|---|---|---|
| `0x0A` | `zone_in.cpp` | Zone enter |
| `0x0E` | `entity_update.cpp` | Entity / HP / claim owner |
| `0x1C`–`0x20` | inventory_* | Bag size / finish / modify / item |
| `0x28` / `0x29` | action / message_basic | Combat |
| `0x32` / `0x34` / `0x52` | event / release | CS start / release |
| `0x55` | `key_items.cpp` | Key item tables |
| `0x56` | `quest_mission_log.cpp` | Quest/mission log |
| `0x61` | `char_stats.cpp` | Char stats |

Protocol deltas vs LSB-targeted bots: see `docs/xiheadless-recovery.md`.

---

## 8. Fingerprint feed (#59) — allowlist candidates only

| Source | Path | Safe? |
|---|---|---|
| Git hash | `get_git_revision()` reads `GIT_VER` — `src/common/kernel.cpp` | Yes (hash only) |
| Binary constants | `version.h` / `map_versionscreen` | Yes (often stale `1.0.0`) |
| Client lock string | `version.info` `CLIENT_VER` | Yes (string, not secret) |
| Global SQL schema version table | **none** in main `sql/` | Gap — #59 must define allowlist |
| Per-slice markers | e.g. chocobo-racing `circuit_schema_version` | Optional, named slices only |

**Never** put conf credentials or session keys in a fingerprint.

---

## 9. Non-invasive PoC and rollback

1. Restrict to disposable GM-capable test chars on a local map process.
2. Drive scenarios with XiHeadless; capture packet types above.
3. Correlate with existing `!checkquest` / `!hasitem` / `!haskeyitem` / `!checkvar` / `!mobskilldiag` (or equivalent Lua getters from a reviewed harness).
4. Optionally tee console via `!logpos`-style `print` / `ShowInfo` lines keyed by `execution_id` — **read-only**.
5. Record `GIT_VER` + `CLIENT_VER` into the evidence envelope (#59).

**Rollback:** delete harness scripts / log tee; no schema, conf, or `packet_system` changes — live world unchanged.

**Blocked until review:** mutating probes, DB observer with write grants, production hooks in `TakePhysicalDamage` / `OnMobDeath`.

---

## 10. Ownership handoff

| Artifact | Owner |
|---|---|
| This observation contract | `darkstar-to-valhalla#56` |
| Client-vs-server oracle matrix | `#58` (blocked on #56 safety review) |
| Revision/env fingerprint allowlist | `#59` (blocked on #56/#58) |
| Observed-evidence schema / execution id | `xiheadless-dsp#105` |
| Oracle provenance & coverage | `FFXI-Mission-Toolkit#1198` |
| Toolkit fingerprint consumer | `FFXI-Mission-Toolkit#1211` |

---

## Gaps (do not invent)

- Private `sarthax/xiheadless-dsp` observed-evidence schema not readable here.
- No global DSP SQL schema-version table; #59 must define its own allowlist.
- Exact Headless parser field offsets beyond server `this->type` assignments not audited in this doc.
- Whether GM `PrintToPlayer` traffic is visible to the headless client as chat packets was **not** verified live (no MariaDB / client in this worker role).
