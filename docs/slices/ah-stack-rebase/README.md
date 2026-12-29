# AH draft stack rebased onto current main (fork helper)

**Branch:** `cursor/ah-stack-rebased-f1a9` (vonmichaeljohnson fork only)  
**Base:** `03aa232c2a` (`origin/main` == `sarthax/main`)  
**Intent:** Give Sarthax linear tips he can `reset --hard` / cherry-pick onto his draft branches. **Do not merge this PR into main as a product landing** — it is a conflict-resolution helper.

## How this was built

1. Cherry-pick each draft’s non-merge commits onto current main, in stack order.
2. `#92` and `#94` are prerequisites of `#96` (included before `#96`).
3. `#97`’s merge commit `8668f07829` was replayed as a linear commit that applies only the ledger↔pagination wiring (`packet_system.cpp` delta vs `#91`).
4. `src/map/map.cpp` / `map.h` conflicts: **keep main’s chocobo racing + `chocobo_playback::TraceOutgoing`**, and **keep AH config/init** from the drafts (union).
5. Hygiene folded into the tips that needed it:
   - At the `#96` wiring commit: close the `ah_listing_limit` brace before `ah_cancel_ledger` (was missing after conflict-union).
   - At the `#100` tip: drop duplicate `ah_cancel_ledger` member/default/handler.
   - After `#105`: restore `#104` `listingAllowed` control flow (option B overlap).

## Build verification

```
bash gensources.sh && ./autogen.sh && ./configure && make -j"$(nproc)" dsgame
```

Result: **dsgame linked successfully** at the final tip (autotools; this tree has no CMake). Each listed tip also compiles `src/map/map.cpp` standalone.

## Per-PR table

| Sarthax PR | Draft head | Conflict vs main / prior | Resolution | Tip on this branch |
|---|---|---|---|---|
| **#91** pagination | `codex/89-ah-pagination-candidate` | `src/map/map.cpp` (+ `map.h`): AH defaults/readers vs main’s chocobo_racing init/shutdown/config and `chocobo_playback::TraceOutgoing` | Union: keep racing + playback; add `ah_readonly_pages` / `ah_poc_writable` / `ah_trace` / listing limit | `a01aca8b58` |
| **#92** txn-1a *(prereq of #96)* | `codex/90-ah-txn-1a-managed-sql` | none | clean cherry-pick | `91cd7c3cef` |
| **#94** txn-1b *(prereq of #96)* | `codex/93-ah-cancel-txn` | none | clean cherry-pick (excludes merge of #92) | `c4dd611039` |
| **#96** cancel-consumer | `codex/95-ah-cancel-consumer` | `map.cpp` / `map.h`: `ah_cancel_ledger` + `ah_cancel::initIntegration` vs racing; conflict-union had omitted `}` on `ah_listing_limit` | Union + **close `ah_listing_limit` brace** before `ah_cancel_ledger` reader | `9d081df263` |
| **#97** integration | `codex/ah-integration-1` | merge of #91 into #96 | Linear replay of merge wiring + docs/tests | `913cff400d` |
| **#98** safe-1 | `codex/ah-safe-1` | none | clean | `11113ad97a` |
| **#99** exp-1 | `codex/ah-exp-1` | none | clean | `133a4bed94` |
| **#100** buy-1 | `codex/ah-buy-1` | `map.cpp` / `map.h`: `ah_purchase_ledger`; union re-added a second `ah_cancel_ledger` | Union + **drop duplicate `ah_cancel_ledger`** (tip includes fix commit) | `9db2e80beb` |
| **#102** buy-2 | `codex/ah-buy-2` | none | clean | `c4986c26f3` |
| **#103** gil-1 | `codex/ah-gil-1` | none | clean | `5901faf8af` |
| **#104** rc-1 | `codex/ah-rc-1` | none | clean | `14425b34da` |
| **#105** legacy-safety (option B) | `codex/ah-legacy-safety` | `packet_system.cpp` overlaps RC listing safety | Kept #104 `listingAllowed`; dropped naive-union `listed>=7` / duplicate history packet | `8c5a8e7b35` |

## How Sarthax can use this

Example: refresh draft `#91` onto current main:

```bash
git fetch <fork> cursor/ah-stack-rebased-f1a9
git checkout codex/89-ah-pagination-candidate
git reset --hard a01aca8b58   # tip for #91 on the helper
```

For `#96`, reset to `9d081df263` (includes #92+#94+#96 with the brace fix). For `#97`, reset to `913cff400d`. For the full stack through RC, use `14425b34da`. Option B `#105` remains a **parallel** adoption path; stacking it on RC is mostly redundant — see table.

## Also: ROADMAP.md conflict between #86 and #106

Not part of the AH stack, but reported for the same conflict pass.

Both drafts edit `docs/slices/chocobo-raising-core/ROADMAP.md`:

| Draft | Adds |
|---|---|
| **#86** (`codex/85-slice-documentation-recon`) | Top-of-file **Current reconciliation (2026-12-11)** callout; bottom sections **Upstream reference update (2026-12-11)** and **Local closeout receipt (2026-12-12)** |
| **#106** (`feature/chocobo-raising-core`) | Bottom section **Crying handkerchief (2026-12-16)** |

**Keep both:** retain #86’s top callout and dated closeout/upstream sections **and** #106’s handkerchief section. Do not drop either; they document different workstreams (recon/closeout vs handkerchief mechanic).
