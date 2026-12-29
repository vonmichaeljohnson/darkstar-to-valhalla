# XiHeadless recovery audit (read-only)

**Date:** 2026-12-29  
**Audience:** Sarthax + Von — recovery / port planning only. No code ports in this PR.

## Sources

| Tree | URL / path | Role |
|---|---|---|
| JasonPulse upstream | https://github.com/JasonPulse/xiheadless (`main` @ `cab0468`, 2026-12-22) | LSB-targeted headless bot; WAR / RMT / Bazaar brains + full fleet grind stack |
| Sarthax DSP fork | `sarthax/xiheadless-dsp` (expected private) | DSP-era headless MCP used for Valhalla smoke tests (`AGENTS.md`) |
| Valhalla references | `AGENTS.md`, issues `#76`–`#82`, `tools/tests/chocobo-racing-integration/stack.sh` | Confirm DSP fork exists and hosts the LSB↔DSP packet audit |

JasonPulse README states the client targets a private **LandSandBoat** server. Crypto/nav comments cite LSB `blowfish.cpp` / `zlib.cpp` / `CNavMesh`. Brains discovered via `BrainRegistry` (name → `IBrain`); capabilities are injected interfaces (`ICombat`, `IBazaar`, `IAuctionHouse`, …).

## Access limitation

This environment **could not read** `sarthax/xiheadless-dsp`:

- GitHub API / `git ls-remote` → **404 Not Found** (private or renamed).
- `RequestAccess` for `https://github.com/sarthax/xiheadless-dsp` → refused (“not accessible to your owner / cannot be used for workers”).
- No matching environment or listed repo under the run owner.

**Consequence:** the gap table below is “JasonPulse work a DSP fork should evaluate,” not a byte-diff against Sarthax’s tip. Items marked **DSP-compatible** are protocol/behavior estimates against public DSP (`darkstar-to-valhalla` `packet_system.cpp` and related). Re-run a real `git log JasonPulse/main ^sarthax/xiheadless-dsp` once the private clone is mounted.

Local operator path cited in Valhalla tooling (not available here):  
`/d/Claude/FFXI-Tools/headless-research/xiheadless-dsp-chocobo` (`stack.sh`).

## Recent JasonPulse themes (since mid-2026)

Repo created 2026-06-24. Roughly **215** commits since 2026-06. Clusters (overlapping subjects counted in multiple themes):

| Theme | ~Commits | What landed |
|---|---|---|
| Job kits / casters | ~50 | Per-job kits (PLD/COR/DNC/RUN/…), BLU/NIN/SMN/PUP wiring, WHM/BLM/BRD/BST/DRK/RNG/COR fight loops |
| Party grind / fleet | ~37 | `PartyBrain`, `PartyFinder`, `FleetSchedule`, puller roles, camp-from-spawn, formation/recruit fixes |
| Gil / AH / vendors | ~27 | Reserve gil, sell outgrown gear, vendor coverage (Selbina/Bastok/Buburimu), AH bid filters, bazaar pricing |
| Travel | ~17 | Chocobo mount legs, Sneak+Invisible, Survival Guide party form-up, GM warp fallback, travel powders |
| Skill-up | ~11 | Con floors/dropback, weapon-in-hand skill checks, effective-level zone plans |
| Combat reliability | ~10 | Rest-gate, add-awareness, HP from `0x061`, shoot loops, ack-after-validate |
| Recovery / relogin | ~8 | Server-silence watchdog, AUTO-RELOGIN, revive-near-hunt, startup server-down = skip |
| Build / fleet ops | ~10 | SDK container publish, multi-arch images, Redis log collector, OOM/.cctor fixes |

Canonical early brains still present: **`WarBrain`**, **`RmtBrain`** (storefront + delivery gil), **`BazaarBrain`**.

## Gap candidates (port evaluation)

Compat column meanings:

- **DSP-compatible** — likely portable with adapter work; core C2S/S2C exists on DSP-era servers.
- **LSB-only** — needs LSB content, opcodes, modern jobs, or GM/API surface DSP lacks.
- **Mixed** — shared core + LSB-specific edges; toggle or shim required.

| # | Candidate | Compat | Why |
|---|---|---|---|
| 1 | Capability interfaces + `BrainRegistry` pattern | DSP-compatible | Structural; no LSB opcodes |
| 2 | `WarBrain` + shared combat/roam/rest routines | DSP-compatible | Classic melee loop; verify con/claim vs DSP |
| 3 | `BazaarBrain` + `Capabilities/Bazaar.cs` | DSP-compatible | Personal bazaar packets exist on DSP; re-verify sizes |
| 4 | `RmtBrain` + delivery-box mail + storefront | Mixed | Delivery box is shared; storefront/`IGilGrant` HTTP may be fleet-specific |
| 5 | Auction House buy/sell/bid filters | Mixed | AH exists on DSP; listing/history quirks differ (see Valhalla AH drafts) |
| 6 | Vendor sell path + nearest-vendor tables | Mixed | `0x084`/`0x085` shared; vendor NPC ids/paths are content-specific |
| 7 | Inventory dump/move/stack helpers | DSP-compatible | Align with DSP guards (`0x028`/`0x029`/`0x03A`); see also open `#51`/`#76`–`#81` |
| 8 | Party invite/accept/leave (`0x06E`/`0x074`/`0x06F`) | DSP-compatible | Present on DSP; sync/`0x077` kind 6 is LSB-leaning (`#79`) |
| 9 | Party fleet grind (`PartyFinder`, camps, puller kits) | Mixed | Logic portable; Survival Guide form-up and spawn-point datasets are LSB/content |
| 10 | Chocobo travel (mount + license KI) | Mixed | Mount packets may work; **KI ids drift** (DSP `CHOCOBO_LICENSE=138` vs LSB companion range) — never copy LSB KI ids |
| 11 | Survival Guide teleports | LSB-only | Generated `SurvivalGuides.cs`; not a DSP retail feature set |
| 12 | GM grant (`GmGrant.cs`, `!addspell`, KI grants, warps) | LSB-only | Depends on LSB/GM chat commands and spell ids |
| 13 | BLU set-spells + kit | Mixed | DSP has BLU; **packet size** bot 168 B vs DSP 164 B (`#77`) |
| 14 | NIN Utsusemi (scroll + Shihei) | DSP-compatible | Classic NIN; prefer NPC/AH paths that exist on target |
| 15 | SMN avatar GM-grant + Blood Pact kit | Mixed | Avatars exist; GM `!addspell` path is LSB ops |
| 16 | SCH / GEO / RUN brains | LSB-only | Jobs / abilities post-DSP era for Valhalla’s ≤90 mandate unless explicitly in scope |
| 17 | Synth result listener | Mixed | Bot waits on **`0x06F`**; DSP sends **`0x70`** (`#78`) — must toggle |
| 18 | Tell packet `0x0B6` name/msg offsets | Mixed | DSP `@5/@20` vs LSB `@6/@21` (`#76`) — must toggle |
| 19 | Group status effects `0x076` length | Mixed | DSP length varies with party size (`#80`) |
| 20 | Server-silence watchdog + AUTO-RELOGIN | DSP-compatible | Session policy; independent of LSB |
| 21 | Skill-up / con dropback planner | DSP-compatible | Uses level/skill math; zone tables need DSP zone graph |
| 22 | Navmesh DotRecast loader | Mixed | Format often shared; Y/Z negation per LSB `ToFFXIPos` — verify DSP meshes |
| 23 | Fleet K8s / Redis log collector / multi-arch image | DSP-compatible | Ops only; no protocol |
| 24 | `0x0E8` heal mode byte | Mixed | DSP toggles heal and ignores mode (`#81`); LSB may pass mode |
| 25 | Level Sync via `0x077` ChangeKind 6 | LSB-only | No DSP equivalent (`#79`) |

Open Valhalla headless-proto issues **`#76`–`#82`** already encode several LSB↔DSP packet deltas discovered against `sarthax/xiheadless-dsp`; treat them as the authoritative in-tree checklist when the private fork is available.

## Proposed LSB/DSP toggle design

Goal: one XiHeadless tree, two server profiles, no `#ifdef` soup in brains.

### 1. Config surface

```text
XIBOT_SERVER_FLAVOR=dsp|lsb          # required
XIBOT_PROTOCOL_PROFILE=dsp-era|lsb   # optional override; default from flavor
```

Ship `res/profiles/dsp.json` and `res/profiles/lsb.json`:

- opcode aliases (e.g. synth result `0x70` vs `0x06F`)
- C2S field offsets (tell `0x0B6`, BLU `0x102` size, shop qty width)
- feature flags: `survival_guides`, `level_sync_0x077_kind6`, `gm_grant_chat`, `jobs.sch_geo_run`
- key-item / spell id tables **per profile** (never share LSB KI ids into DSP)

### 2. Capability adapters

Keep brain code against interfaces. Swap implementations at `CapabilitySet` construction:

| Interface | DSP adapter | LSB adapter |
|---|---|---|
| `IPacketCodec` / parsers | DSP offsets + sizes | LSB offsets + sizes |
| `ITravel` | zonelines + chocobo if enabled | + Survival Guides |
| `IGmOps` | no-op or Valhalla-approved hooks | `GmGrant` chat commands |
| `IJobContent` | ≤90 jobs / spell lists | full modern jobs |
| `ISynth` | listen `0x70` | listen `0x06F` |

Brains (`War`/`Rmt`/`Bazaar`/party) stay flavor-agnostic; they call interfaces only.

### 3. Generation

Generate `ServerOpcodes.*.cs` and id tables from profile JSON in CI (`tools/gen_*.py`), same pattern as today’s `ServerOpcodes.generated.cs` / `SurvivalGuides.cs`, but **gated** so DSP builds do not embed Survival Guide or SCH/GEO/RUN data.

### 4. Tests

- Per-profile golden packet fixtures (tell, synth, BLU set, party vitals).
- Brain unit tests run twice under both profiles where behavior should match.
- Explicit “LSB-only brain” tests skipped on `XIBOT_SERVER_FLAVOR=dsp`.

## Recommended port order (once DSP fork is readable)

1. Diff `JasonPulse/main` vs `sarthax/xiheadless-dsp` tip; drop rows already present.
2. Land **profile toggle + packet offset tables** for `#76`–`#81` (unblocks every later brain).
3. Port / harden **War + Bazaar + inventory/AH helpers** (highest DSP smoke value).
4. Port **recovery/relogin watchdog** (ops stability).
5. Port **party formation** without Survival Guides (zoneline rendezvous first).
6. Evaluate **Rmt** only if gil-seller simulation is desired on Valhalla.
7. Defer SCH/GEO/RUN, Survival Guides, and GM-grant kits until an explicit LSB-content decision.

## Re-audit checklist (operator)

- [ ] Grant this agent (or a worker env) read access to `sarthax/xiheadless-dsp` (or confirm the canonical private URL).
- [ ] `git log --oneline JasonPulse/main ^dsp-fork` → refresh the gap table with true absences.
- [ ] Attach the private `lsb_vs_dsp_packet_audit.md` (cited by `#82`) under `docs/` or link it from this file.
- [ ] Decide whether Valhalla smoke stays DSP-only or dual-flavor.
