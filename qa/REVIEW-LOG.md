# QA Review Log — vonmichaeljohnson/darkstar-to-valhalla → sarthax/darkstar-to-valhalla

Reference: LSB `ee1f794` (`ee1f794dd35b3c721d4706fcfdf95dd07fe4675d`).
Reviewer: QA cloud agent (review-only). Date: 2026-12-29.

Legend: **PASS** = ready to upstream to sarthax `main`; **FAIL** = do not upstream; **READY** = PASS but `gh pr create` lacked permission.

---

## 2026-12-29

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #157 | `cursor/mobskills-15-0a32` | `58d54540b3d8d26c30dbea054590c271a6b2f8a6` | **PASS / READY** |
| #159 | `cursor/mobskills-16-0a32` | `95ea8d5d66f0250eae0a280b06c7b436076e4850` | **FAIL** |
| #108 | `fix/nm-scripts-2` | `3aadc36f970545fc9e60b66c48f0c12a05520219` | **FAIL** |
| #112 | `fix/nm-scripts-5` | `8d0a7b41c81ca010db184d82fec252804010a253` | **FAIL** |
| #114 | `fix/nm-scripts-6` | `7273988b1cb5db66dd7fd1af295ee51c7aced4d7` | **FAIL** |
| #126 | `fix/nm-scripts-7` | `37dfe319d741b641271d3101a95f2ccbf29140c6` | **FAIL** |
| #127 | `fix/nm-scripts-8` | `793bff0d90f9aeecea7bbff15686345bfee48ea8` | **FAIL** |
| #131 | `fix/nm-scripts-11` | `bcf81cfb54612dcd32956aa659c54d841aa65060` | **FAIL** |
| #193 | `cursor/helm-newton-coords-ec45` | `4d4dcbe4cd18795c01a4dadad262daf70ecdfd9c` | **PASS / READY** |
| #201 | `cursor/helm-abyssea-npc-scripts-ec45` | `6a72a5135bcb9e2537c57d9fd91221e0eb3cd4f2` | **FAIL** |
| upstream #170 | `feat/fishing-and-helm-lv90-gaps` | `92bf0a1f18e5015c3179f3f5b18ef0befacdc779` | **PASS** (already open as sarthax#170; update re-reviewed) |
| #203 | `cursor/fix-instance-zoneout-crash-f1a9` | `1655a979ee894b259901d8dd8c37cf95680f079e` | **PASS / READY** |

### Notes (PASS)

- **#157**: SQL anim/aoe/radius/prepare/knockback match LSB for 819/820/1339/1698/1794/2104; luac OK; merge-tree clean vs `valhalla/main` + all 166 open von upstream heads. PR body still mentions 2157/2186/2221 but those are not in the diff (doc only).
- **#193**: `coordinates[12]` matches LSB Newton points; merge-tree clean (complements upstream #274).
- **#170 update** (`92bf0a1f`): Abyssea excav/logging drops + fishing gaps in `sql/*.sql`; NPC ids present in `npc_list`; luac OK; merge-tree clean. Already upstreamed.
- **#203**: Matches LSB #6404 pattern (no eager `delete` in `DecreaseZoneCounter`; `ZoneServer` still reaps Failed/Completed+empty). Wipe-time uses `get_server_start_time()+elapsed` (DSP Lua convention). Regression test PASS. Full map compile not run here.

### Notes (FAIL) — see final report for exact fixes

- **#159 (-0a32)**: Duplicates open upstream #278; trebuchet fTP/shadows wrong; mucus_spread edits shared live skill 1317.
- **#108/#112/#127 (-489e NM)**: Cannot open vs `main` without duplicating open stacked parents (WS quests / other NM batches); #112 Forger `MOD_DMG 7500` wrong for Valhalla `/100` scale (should be `75`).
- **#114/#126/#131 (-489e NM)**: Claim stacked on upstream #165 but do not contain it; merge-tree **CONFLICT** on `Garuda_Prime` / `Titan_Prime`.
- **#201 (-ec45)**: TextIDs left as `TODO(ID needs Claude lookup)` — must be resolved, not placeholders.

### Other open fork PRs

No prior `qa/REVIEW-LOG.md` existed, so every open fork PR is technically “newer than last review note.” This round covered the listed priority targets only (cost cap). Remaining open fork PRs are **UNREVIEWED** and need later rounds.

### Upstream create attempts (2026-12-29)

`gh pr create -R sarthax/darkstar-to-valhalla --base main --head vonmichaeljohnson:<branch>` → **Resource not accessible by integration** for #157, #193, #203. Listed as READY for Von to open.


## 2026-12-29 (round 2)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #205 | `cursor/helm-mining-coords-oldton-gusgen-ec45` | `1593c07f581bcc591183045c354d0f514e9e53f4` | **PASS / READY** |
| #206 | `cursor/helm-mining-coords-yughott-ec45` | `bfb740ca854054f14241ed49208813b51d202724` | **PASS / READY** |
| #159 | `cursor/mobskills-16-0a32` | `72d1af7334b801325afcc50075e9ee027cfcacad` | **PASS / READY** (kickback re-review) |
| #204 | `cursor/mobskills-23-0a32` | `84468de9749fb412a59988a9212f3681dcf6b37d` | **PASS / READY** (new; no prior log entry) |
| #108 | `fix/nm-scripts-2` | `3aadc36f970545fc9e60b66c48f0c12a05520219` | **SKIP** (no new commits since FAIL) |
| #112 | `fix/nm-scripts-5` | `8d0a7b41c81ca010db184d82fec252804010a253` | **SKIP** (no new commits) |
| #114 | `fix/nm-scripts-6` | `7273988b1cb5db66dd7fd1af295ee51c7aced4d7` | **SKIP** (no new commits) |
| #126 | `fix/nm-scripts-7` | `37dfe319d741b641271d3101a95f2ccbf29140c6` | **SKIP** (no new commits) |
| #127 | `fix/nm-scripts-8` | `793bff0d90f9aeecea7bbff15686345bfee48ea8` | **SKIP** (no new commits) |
| #131 | `fix/nm-scripts-11` | `bcf81cfb54612dcd32956aa659c54d841aa65060` | **SKIP** (no new commits) |
| #201 | — | — | closed; skipped |

### Notes (PASS)

- **#205 / #206**: Oldton/Gusgen/Yughott relocate coords match LSB ee1f794 helm `data.lua` exactly; luac OK; merge-tree clean vs main, each other, #193, and upstream #274.
- **#159 kickback**: Stacked on upstream #278 (ancestor). Unique tip enables 2551/2552/2576/2578; Fistule spreads use separate scripts (1317/1319 untouched); colossal_slam matches LSB; trebuchet 1.6/1-shadow fixed on #278 base. merge-tree clean.
- **#204**: petro_gaze SQL matches LSB (anim 183, cone 10, ready 3000); Tavnazia gate removed (LSB always allows); Ophanim/Amun/Blazing_Eruca lists enabled; incinerate already live in SQL. merge-tree clean.

### Still FAIL from round 1 (unchanged heads)

- NM kickbacks #108/#112/#114/#126/#127/#131 — no new commits after 4:20 PM kickbacks.


## 2026-12-29 (round 3)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #207 | `cursor/helm-mining-coords-halvung-ec45` | `14b9b7d84df16ec2bdb1591c2b7ce33a0b3395cf` | **PASS / READY** (stacked; contains #274) |
| #209 | `cursor/helm-mining-coords-gustaberg-s-ec45` | `d92213f5f4aaa8721cda3ee66a5934fe081740c5` | **PASS / READY** |
| #210 | `cursor/helm-mining-coords-palb-zeruhn-ifrit-ec45` | `9865fb248aa27e0178462fd3c361fa78bf83dcda` | **PASS / READY** |
| #211 | `cursor/helm-mining-drops-newton-ec45` | `599bdee707e80870c9289393b2e9eb7011ec15bf` | **PASS / READY** |
| #108 | `fix/nm-scripts-2` | `28f341ad2aa74588bf95bc1d5bb34f66951ce6c6` | **PASS / READY** (kickback; base `fix/nm-scripts-9` / upstream #255) |
| #112 | `fix/nm-scripts-5` | `43f2e6f4ea9e733990f8f2782425c72e6270bfef` | **PASS / READY** (kickback; Forger MOD_DMG=75) |
| #114 | `fix/nm-scripts-6` | `1b0a9d1e6bdcbc54e8dc32e83d59640adf75e7e3` | **PASS / READY** (kickback; Cloister dropped) |
| #126 | `fix/nm-scripts-7` | `acc3d26020def03db6ae4ac355903fb67c8aeb6a` | **FAIL** (still based on `feat/quests-ws-2`; WS files present) |
| #127 | `fix/nm-scripts-8` | `ae13ea31a6770537d7b2cd97d7f1dc733d227060` | **PASS / READY** (kickback; cut from main) |
| #131 | `fix/nm-scripts-11` | `c44d0c101945bbd64f89c9d67c0c311e35004810` | **FAIL** (still carries Cloister Prime diffs; duplicates open #165/#149) |

### Notes

- **#207**: Contains upstream #274 head `617b9f04`; Halvung `coordinates[62]` 15 pts match LSB; merge-tree clean vs main + all open von upstream PRs; pairwise clean vs other HELM coord PRs.
- **#209/#210/#211**: LSB coord/drop tables match; merge-tree clean; luac OK. #211 Newton `extracted[12]` weights sum 10000 incl. Red Rock 769 / Aluminum 678.
- **#131**: Commit claims Cloister drop for #100/#165, but tip still diffs all 6 Cloister Prime scripts vs main (duplicates open #165/#149). Rebase unique NM-11 scripts onto clean `main` without Cloister commits.
- **#126**: Cloister conflict fixed, but GitHub base remains `feat/quests-ws-2` and diff vs main still includes `ws_quest.lua` / WS NPC / slice SQL — duplicate of open quests-ws PRs. Fix: rebase unique NM-7 commits onto `main` (or stack parent that is already on the open upstream path without WS).


## 2026-12-29 (round 4)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #126 | `fix/nm-scripts-7` | `291d5d816f355024de990be982ac132773cd607e` | **PASS / READY** (rebuilt off main) |
| #131 | `fix/nm-scripts-11` | `44d1f7720e9c096f14fc000e5a584aae0d651fc6` | **PASS / READY** (rebuilt off main) |
| #212 | `cursor/nm-scripts-12-489e` | `fae0f4823d2e9053adfe1f77fd12acfad24da933` | **PASS / READY** (new) |

### Notes

- **#126**: Base `main`; no WS/Cloister. Micholas pool 7201 / Odontotyrannus 7028; keep-row 7029; Bukki list 787; luac OK; merge-tree clean vs main + 181 open von upstream heads; pairwise clean vs #131/#212 and READY NM peers. UDMG/immunity/cmb fills on unique NM pools; Graoully.lua deferred to #140.
- **#131**: Base `main`; zero Cloister paths. Keeper pool 7029 cmbDmgMult 150; keep-rows 7028/7201; luac OK; merge-tree clean; pairwise clean.
- **#212**: 30 new Lua scripts only; MOD_UDMG* -100 (LSB /10000→DSP /100); skills 710/324/322 cited in `mob_skills.sql`; JobSpecialMix defaults; luac OK; merge-tree clean.
- Other previously logged fork PRs: heads unchanged → no re-review. Never-logged open PRs left for later rounds (cost cap).


## 2026-12-29 (round 5)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #213 | `cursor/nm-scripts-13-489e` | `084eb5b0775457fff640b4d8c474cc433dc93f4a` | **PASS / READY** |

### Notes

- **cmbDmgMult**: 9 rows only; each was schema-default **100** → 150 (Climbpix/Namtar/Peallaidh/Tros/Meww/Jody) or 200 (Bune/Onryo/Doman). No non-default Valhalla values overwritten. Roc pool **3376** left at deliberate **125** (also in nyzul slice).
- **Exclusivity**: spawn/group audit — each edited pool only serves that NM name (Jody: two same-name spawns; Peallaidh field 3109 only — Nyzul `Peallaidh_NI` 5359 untouched). No slice collisions on the 9 pools.
- Lua: quest/regime/title hooks retained; Dalham absent (clears #161); luac OK; merge-tree clean vs main + all open von upstream heads.


## 2026-12-30 (round 6)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #222 | `cursor/quests-lost-book-c11b` | `3cbf49a8975b6501f9978343c8a616b2e9178f91` | **PASS** |
| #223 | `cursor/missions-addons-deadends-b181` | `54ae6802ed19929bd3a091c8ef69f757f2046a63` | **PASS** |
| #224 | `cursor/fix-spells-ws-7-f24d` | `2858e868088c78c476c63ecafa975162a29b0c7d` | **FAIL** |
| #225 | `cursor/mobskills-24-0a32` | `d588296dd01bab403af17096a7e2acb8d1d77199` | **PASS** |
| #226 | `cursor/nm-scripts-14-489e` | `d1d06881094e79debe43ceb07102dfa0456a5063` | **FAIL** |
| #126 | `fix/nm-scripts-7` | `e7532ed0e93a38fa6bce64dd60cc66d8ee0a8699` | **FAIL** |
| #150 | `cursor/mobskills-14-0a32` | `b1f13c39aad10b4e1d665cf0be2bb5318c327ebf` | **PASS** |
| #159 | `cursor/mobskills-16-0a32` | `46592fd619577886c484d5090fcb35636a3c170c` | **PASS** (unique tip; stack parent #165 still FAIL) |
| #165 | `cursor/mobskills-18-0a32` | `8602991bd02b12f05cb294cc9eb9b874cbe5b7f6` | **FAIL** |
| #187 | `cursor/mobskills-20-0a32` | `1589b87139ac3cdaef30468623f256b3014fcadd` | **FAIL** |

### FAIL details

- **#224**: merge-tree add/add vs open upstream **#195/#196** on overlapping BLU scripts. Also `auroral_drape.lua` uses `EFFECT_BLINDNESS` — LSB ee1f794 effectTable is `xi.effect.BIND` power 25.
- **#226**: merge-tree add/add vs open **#296/#255/#233/#232** — `Eldhrimnir.lua` / `Water_Leaper.lua` drop `wsQuest.onAnnalsNmDeath` present on those tips.
- **#126**: Micholas correctly on **7201** (no 6997 collision with #137) but `sql/mob_pools.sql` Mamool **6996** spellList `2` conflicts with open upstream **#165/#149** (spellList `0`); duplicate **6695** keep-row ownership.
- **#165**: `sql/mob_skills.sql` trebuchet **1636** `distance=10.0` — LSB range **30** (main aoe=2 convention uses range). ecliptic_meteor **2586** `distance=10.0` — LSB range **9**.
- **#187**: `sql/mob_skills.sql` zarbzan **1748** `distance=8.0` — LSB range **25**; merge-tree conflicts with #150 (re-comments 2163–2166) and upstream #285/#279/#260.

### PASS notes

- **#222/#223/#225/#150**: LSB-aligned; luac OK; merge-tree clean vs main `03aa232` + open von upstream + batch peers (excl. noted stack).
- **#159**: unique 2551/2552/2576/2578 + fistule scripts OK; contains #165 so blocked until #165 distance fixes land.


## 2026-12-30 (round 7)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #224 | `cursor/fix-spells-ws-7-f24d` | `a36e93887d0be423ad6aa15e42b0d0cd3b88cf21` | **PASS** (restack on #196; BIND) |
| #226 | `cursor/nm-scripts-14-489e` | `22fa1ec6550822dd83e972c96d2e3359e368331e` | **PASS** (restack ws-1; Annals hooks) |
| #126 | `fix/nm-scripts-7` | `00fb6dd587bee64b98531068246957015590a982` | **PASS** (6996 unchanged; no 6695; Micholas 7201) |
| #165 | `cursor/mobskills-18-0a32` | `4190f81f5dd2155d16ab788fb0875a0c1a8361b0` | **PASS** (trebuchet dist 30; ecliptic 9) |
| #159 | `cursor/mobskills-16-0a32` | `fcd1d4cb8a168e6d5b4f67f055d2662cd82e40f6` | **PASS** (contains fixed #165) |
| #187 | `cursor/mobskills-20-0a32` | `57925a3b7ce061cfe0cda8705342489be56a0d3d` | **FAIL** |
| #219 | `cursor/missions-rotz-deadends-b181` | `66e8791377b054c8e584cbd6f4df9e160a147dea` | **PASS** |
| #220 | `cursor/missions-cop-deadends-b181` | `3d6d26b1d63b1acfcceffb4cf555906a4b12e785` | **PASS** |
| #221 | `cursor/missions-wotg-deadends-b181` | `b867dc6d7924eaaf76ce605a98a259b0e8f59a55` | **PASS** |
| #227 | `cursor/droplists-starter-nations-ec45` | `53067cc01f09d2dac6bf926e86feed3368fc2133` | **FAIL** |
| #168 | `feat/droplists-12` | `1b72af7272c20ff6f7edac2133182e8950507d6d` | **PASS** |
| #228 | `cursor/quests-soothing-waters-c11b` | `f965f74a554f6f3a9ad877a3c6d92ddf71c399ab` | **PASS** (stacked on #189) |
| #157 | `cursor/mobskills-15-0a32` | `a72efa9a97e68abeb57f49a17f51d0ec4621be5f` | **PASS** |

### FAIL details

- **#187**: merge-tree vs open upstream **#260** (`feat/assault-2`). `sql/mob_skills.sql:1569` still comments zarraqa **1747** while enabling adjacent zarbzan **1748**; `sql/mob_skill_lists.sql` Troll list enables 1748 but not 1747. Fix: enable **1747** zarraqa (LSB anim **1236**, range **25**, ready **0**) and uncomment Troll list `1747` alongside `1748` so both PRs merge clean (coordinate distance with #260 if it still ships 7.0).
- **#227**: duplicate of open upstream **#212** (`feat/droplists-1`) — same 15 groups (5569/5869/…/6346) with identical loot, different dropids (4769–4783 vs 4728–4742). `sql/mob_groups.sql` e.g. line for group **5569**. Fix: close/abandon; use #212 (or restack as no-op on #212).

### PASS notes

- Re-QA prior FAILs fixed except #187/#227 above.
- Mission dead-ends #219–#221: documented DSP substitutes where Apocalypse Nigh / BCNMs unwired; luac + merge-tree clean.
- #168: Odin **4768** only; Poroggo removed; on droplists-9.
- #157: LIVE enables 819/820/1339/1698/1794/1795/2104 LSB-aligned; 2157/2186/2221 intentionally left commented; merge-clean with #187 via shared malediction row.


## 2026-12-30 (round 8)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #187 | `cursor/mobskills-20-0a32` | `b8769b4c0bde2471b6255b59884efc2b81f954c1` | **PASS** (zarraqa 1747 + Troll list; merge-clean with #151/#260) |
| #151 | `feat/assault-2` | `042fb3b8d5073a398046c818323d0fd15a09d9c2` | **PASS** (same tip as upstream #260; only 1747/1748 rows bumped) |
| #230 | `cursor/quests-embers-past-c11b` | `1498d5a0544e2fadf9fd48317c3a7185bd3198dd` | **PASS** (stacked on #228/#312) |
| #231 | `cursor/missions-asa-empire-b181` | `1e6e69fa0913f4ed90a052d27c4c0568e20efd66` | **FAIL** |
| #232 | `cursor/nm-scripts-15-489e` | `3b75328d4b2fdac18a34de413effde6e02be9222` | **FAIL** |
| #233 | `cursor/mobskills-25-0a32` | `ed0f96c003e9bde5da993caf9db13f4ae8901b5b` | **PASS** |
| #234 | `cursor/droplists-leftover-nms-ec45` | `14bc270db27936b26caf25861c5ca9871322a888` | **PASS** (dropids 4769–4779; no overlap with #212 4728–4742) |
| #235 | `cursor/fix-spells-ws-8-f24d` | `21d5720e1461408c3b981d9ab1fd2a833ef745c1` | **FAIL** |

### FAIL details

- **#231**: invents BLACK_BOOK trades. `scripts/zones/Norg/npcs/Andrause.lua:8–10` and `:123–124` accept any `soul_plate` (2477) for the three slots. LSB `ee1f794` `scripts/missions/asa/05_Enemy_Of_The_Empire_I.lua` requires `trade:getItem(0):getExData().signature` to match the randomly assigned `mobList[*][2]` entry. Fix: do not ship interim any-plate; either wire signature matching (needs soultrapper exdata) or leave Andrause unfinished with `TODO(soultrapper)` and no BLACK_BOOK grant from unmatched plates.

- **#232**:
  1. `sql/mob_pools.sql:177` — Anansi pool **117** `cmbDmgMult` **100→150**. Valhalla already has 100; not a default-gap fill. Fix: revert to **100**.
  2. merge-tree CONFLICT (add/add) vs open upstream **#148** (`fix/bcnm-dynamic-fights`) on `scripts/zones/QuBia_Arena/mobs/Anansi.lua`. Fix: drop Anansi from this batch (keep other NMs) or restack on #148; #148 already has the fuller Come Into My Parlor script.

- **#235**: invents Carol II potency. `scripts/globals/spells/fire_carol_ii.lua:26` `power = 20`, `:32–34` cap **40**, `:46` duration **120**, `:53` `EFFECT_CAROL` tier **2** (same in earth/water/wind_carol_ii.lua). Cloned from Valhalla Carol I; LSB has Carol II scripts unimplemented, and the only LSB numbers are the *commented* `enhancing_song.lua` CAROL_II rows (`power_base 10`, `skill_req 400`, `power_cap 15`, effect `CAROL_II`). Fix: do not invent — leave Carol II unimplemented, or implement only from a sourced table (not Carol I clone).

### PASS notes

- **#187 / #151**: both enable zarraqa **1747** (anim 1236, dist 25) and zarbzan **1748** + Troll list rows; merge-tree clean with each other and main.
- **#230**: Embers CSIDs 916–921 / Wajaom 16–19 / Zhayolm 15–18 match LSB; NPC names SprightlyFoots / WitheredPetals from `npc_list`; contains #312.
- **#233**: memory_of_* 1221–1227 anim/aoe/dist/ready match LSB yaml; Weeper list uncommented; luac OK.
- **#234**: leftover NM loot from LSB zone yaml; dropids continue after #261’s 4768; merge-clean with #212 and other open droplist PRs.
- Merge-tree vs main `03aa232` + all open upstream (incl. #304–#312) + batch peers: only #232↔#148 conflict beyond content FAILs above.


## 2026-12-30 (round 9)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #231 | `cursor/missions-asa-empire-b181` | `73c3987d768cfaffb0223adaf615513d52d05d5f` | **PASS** (signature match; unmatched → CS 242) |
| #232 | `cursor/nm-scripts-15-489e` | `c8f3a237410fb2b9df7fdf6d02177b34281389da` | **PASS** (Anansi dropped; pool 117 cmb 100 untouched; merge-clean vs #148) |
| #236 | `cursor/mobskills-26-0a32` | `ef56159154b14e4cad11b9b15c435a5f2e695ea0` | **FAIL** |
| #237 | `cursor/quests-die-is-cast-c11b` | `140108b890af903a829b9e8d5103d760c6f031df` | **PASS** (stacked on #118 / upstream #234) |
| #239 | `cursor/droplists-dynamis-satellites-ec45` | `9764bc5bb6c555279a353eec2ec792280631d553` | **PASS** (stacked on #234/#316; dropids 4780–4793) |
| #241 | `cursor/fix-energy-steal-drain-ws-f24d` | `521f9a3c08ae898cbbbf09edc83757f94c60a6c1` | **PASS** (LSB era dagger.lua; Adoulin off) |

### FAIL details

- **#236**:
  1. `scripts/globals/mobskills/artificial_gravity.lua:20` — `EFFECT_WEIGHT` power **15**. Enabled skill **2043** is LSB `artificial_gravity_3` (weight **45**, duration 60). Fix: use power **45** (or skill-id branch 15/30/45 if enabling multiple tiers).
  2. merge-tree CONFLICT vs open upstream **#229** (`cursor/mob-skill-lists-2-0a32`) on `sql/mob_skill_lists.sql` around Gears list **120** (`:481–484`). #229 enables only restoral **2041**; this PR enables 2047/2043/2045/2041. Fix: restack on #229 and keep the full Gears (+ ArmedGears) enable set.

### PASS notes

- **#231**: `Andrause.lua` unpacks soul-plate exData and matches `mobList[*][2]`; no BLACK_BOOK without three matched plates. Luac OK. Soultrapper capture wiring still local-test.
- **#232**: no `sql/mob_pools.sql` diff; `Anansi.lua` removed; Son_of_Anansi kept; merge-clean with #148.
- **#237**: CSIDs 591–593 / 245 / 212–213; Bukki mob **16998834** from `mob_spawn_points` / LSB; SPINE_CHILL 8397 sourced via Δ-7.
- **#239**: empty→filled dropids only on Satellite groups; loot matches LSB uncommon goads; no dropid overlap with other open droplist PRs.
- **#241**: stubs → era formulas (Steal ftp 1/1.5/2; Drain 1.25/1.75/2.25 + MND 25%); no SQL/stat table edits.
- Merge-tree vs main `03aa232` + all open upstream (incl. #304–#316) + batch peers: only #236↔#229 beyond the content FAIL above.


## 2026-12-30 (round 10)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #236 | `cursor/mobskills-26-0a32` | `1a282acf3c5c86b693fd40359960721c9ed135f4` | **PASS** (weight 15/30/45 by skill id; stacked on #229) |
| #243 | `cursor/fix-retrace-spell-f24d` | `74c63503ee3bb28fd3ec6ffffbb82646b5919402` | **FAIL** |
| #244 | `cursor/nm-scripts-16-489e` | `b4a3565f02440241af363b961a78bc90afca02a2` | **FAIL** |
| #245 | `cursor/droplists-einherjar-pages-ec45` | `0f9bae6ac3fd83325706a71d263cf683b2eb1f0f` | **PASS** (dropid 4794 after #239; item 5415) |
| #246 | `cursor/quests-prankster-c11b` | `48bdb19dea74fa21cee83d2c655011e924c801b2` | **PASS** (ToAU adjacent keep-both) |
| #247 | `cursor/quests-teak-me-stars-b181` | `b9dafb4482aac45f21fd432bc61c234ae73e5dc0` | **PASS** |

### FAIL details

- **#243**: `scripts/globals/teleports.lua:37` assigns `TELEPORT_RETRACE = 30`, colliding with open upstream **#198** (`fix/teleports-items-1`) `TELEPORT_CHOCO_WINDURST = 30` (and the rest of that PR’s 30–53 block). merge-tree CONFLICT on `teleports.lua` + `effects/teleport.lua`. Fix: restack on #198 and take the next free id after **53** (or keep-both elseif handlers and renumber Retrace).

- **#244**:
  1. `scripts/zones/RoMaeve/mobs/Fired_Urn.lua:18–19` — `MOD_UDMGMAGIC` / `MOD_UDMGBREATH` set to **0**. DSP `battleutils` uses `1.0 + UDMG/100`, so **0 = full damage**; LSB ee1f794 uses **-10000** (~immune). Fix: set both to **-100**.
  2. `scripts/zones/The_Sanctuary_of_ZiTah/mobs/Holey_Horror.lua:18–19` — same UDMG **0**; fix to **-100**. Physical `*RES` **0** is correct (damage × 0 / 1000).

### PASS notes

- **#236**: `artificial_gravity.lua` branches weight 15 (default/2038/2049) / 30 (2046) / 45 (2043); contains #229 tip `2b18946619`; merge-clean vs main + peers.
- **#245**: shared dropid **4794** → item **5415** (`page_from_balrahns_reflections`); 48 empty Hazhalm groups only; stacked on #239/#320 chain.
- **#246**: Quest ID **60**, regions **11/12** cuboids match LSB; CSIDs 1–3/15–18; Plague_Chigoe **16990417** + qm3 **16990600** from SQL; MAP_OF_CAEDARVA_MIRE **1859**. merge-tree CONFLICT vs fork ToAU **#136/#189/#190/#228/#230** (and upstream #312/#314) are adjacent inserts on `quests.lua` / Whitegate `Zone.lua` — keep-both unions clean; region 11/12 do not collide with Led Astray 7/8.
- **#247**: Raibaht CSIDs **864/865/871**, item **1727**, fame **30**, gil **2100**, Wyrmking param7=2 match LSB; `TEAK_ME_TO_THE_STARS=79` already present; Hyper Active `setMustZone` deferred (noted). Luac OK; merge-clean vs main, upstream, and round-10 peers.
- Merge-tree vs main `03aa232` + all open upstream (incl. #304–#321) + batch peers: content FAILs above; #243↔upstream #198; #246↔ToAU stack adjacent keep-both only.


## 2026-12-30 (round 11)

New merge rule: any textual merge-tree CONFLICT (including adjacent keep-both) vs main `03aa232`, any open upstream, or batch peers → **FAIL**.

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #243 | `cursor/fix-retrace-spell-f24d` | `bf64cab078e04b69679a95ce53f2a809ae5ac849` | **PASS** (on #198; `TELEPORT_RETRACE=54`) |
| #244 | `cursor/nm-scripts-16-489e` | `e48b3780739a217fe9052cf28b0c69124bab6766` | **PASS** (UDMG −100) |
| #246 | `cursor/quests-prankster-c11b` | `1b44821b3c5b57ab35890db393eb7b15b108a5ad` | **PASS** (restacked on #230; merge-clean) |
| #248 | `cursor/mobskills-28-0a32` | `a3827afc3b537ad5c19a0e508ae5a4bb1683b9d9` | **PASS** |
| #249 | `cursor/nm-scripts-17-489e` | `87baa0b9621d7b5eba6715e393508fbc097c83ba` | **PASS** |
| #250 | `cursor/quests-spice-gals-b181` | `3862b5bb7c957eee36bf36fb83a8b9f408ffab86` | **PASS** (stacked on #247/#324) |
| #251 | `cursor/helm-mining-drops-zhayolm-halvung-ec45` | `a83078c6dd50bac2f04ca1d04c29f700ced1049e` | **FAIL** |

### FAIL details

- **#251**: alters existing Valhalla mining tables (not empty fills).
  1. `scripts/globals/mining.lua:57–74` — `[61]` Mount Zhayolm: replaces live weights (e.g. Sulfur 2250→1310, Iron Ore 2990→1580) and enables Plumbago **2860** (was commented on main).
  2. `scripts/globals/mining.lua:76–93` — `[62]` Halvung: replaces live weights (e.g. Brass 2010→1240) and inserts Plumbago **2860**.
  Fix: leave existing `[61]`/`[62]` rows untouched; only fill empty zone tables (or ship Plumbago as a separate opt-in that does not rewrite current weights).

### PASS notes

- **#243**: contains upstream #198; Retrace id **54** after glyphs 30–53; destinations match LSB Allied Nation coords; luac OK.
- **#244**: Fired_Urn / Holey_Horror `UDMGMAGIC`/`UDMGBREATH` **−100**; `*RES` **0** OK; no SQL/pool edits.
- **#246**: on Embers #230; regions 11/12 after region 1; merge-clean vs main, ToAU peers (#136/#190), upstream #304–#324 chain, and batch peers (no keep-both needed).
- **#248**: skills **1536**/**1539** anim 1120/1123, aoe 1/4, dist 20/15, ready 800 match LSB yaml; scripts match LSB logic; Omega/Proto-Omega lists uncommented only.
- **#249**: LSB-aligned mods (ATT/STORETP/UDMG scale −7500→−75; SDT −5000→`*RES` 500); no pool/SQL edits; Wind Wall ability **815** sourced.
- **#250**: CSIDs 724–728; KI RIVERNEWORT **621**; item **4247**; qm ids **16900392**/**16896235** from `npc_list`; conquest wait uses Valhalla `getConquestTally()` pattern.
- Merge-tree: clean vs main + batch peers + all open upstream **except** inherited `src/map/map.cpp` CONFLICT vs stale AH stack **#91/#97–#104** (main itself conflicts the same way; none of these tips touch `map.cpp`). No tip-owned file conflicts under the new strict rule.


## 2026-12-30 (round 12)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #255 | `cursor/mobskills-29-0a32` | `757e58dcf57bf61731d25041088254e9095b8a5c` | **FAIL** (superseded) |
| #255 | `cursor/mobskills-29-0a32` | `0f86367c6530644451020fa7584afa3fe4238a5d` | **PASS** (recheck; 1330 dropped) |
| #256 | `cursor/droplists-empty-tables-1-ec45` | `3b3ddc65bb58eae3d55e860b30a243cb82a14291` | **PASS** |

### FAIL details (prior tip)

- **#255** `757e58dcf5`: `sql/mob_skill_lists.sql:596` live Hippogryph **141**/**1330** duplicated open **#229**/**#322**. Fixed on `0f86367c65`.

### PASS notes

- **#255** `0f86367c65`: live `('Hippogryph',141,1330)` removed; `:595` remains `-- INSERT ... 1330`. Skills **579**/**580** (anim 913/914; choke para 25 / silence 1; Fantod power 400 + subPower 1) + lists 140/141/786 enables match LSB. `boost.lua` Fantod path `subPower==1 and isMob()` only. merge-tree clean vs main, #229/#322, batch peer #256, and tip-owned files vs open PRs (only inherited AH `map.cpp`).
- **#256** `3b3ddc65bb`: unique vs #245 is droplist-only — fills empty main tables **6860** / **17709** / **2020** (0 rows on main; groups already wired). Loot matches LSB YAML (Fire_Elemental always+2×common fire_cluster; Cwn_Cyrff very_common swan_bilbo; Land_Pugil uncommon/common + steal/despoil). No `mob_groups` edits in unique diff; no dropid overlap with other open tips; merge-clean vs main + open PRs (tip-owned).


## 2026-12-30 (round 13)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #254 | `cursor/quests-striking-balance-c11b` | `42811dab0a3d811cf7edad144fdf53b1c639d672` | **PASS** |
| #257 | `cursor/mobskills-30-0a32` | `865e3e5a6df8bc9e3d85bac55ef0303441ae11d2` | **PASS** |
| #258 | `cursor/quests-transformations-c11b` | `4fa806770d6e90a1950af8c74e29626012b8e4df` | **FAIL** |
| #259 | `cursor/helm-logging-abyssea-ec45` | `11ddc3b1feb9b53c586ac7f95844ee2587dc128c` | **FAIL** |

### FAIL details

- **#258** `4fa806770d`: tip-owned merge-tree **CONFLICT** vs open upstream **#191** (`feat/missions-toau-1` `8e77fed9b3`) on `scripts/zones/Aht_Urhgan_Whitegate/npcs/Imperial_Whitegate.lua` — both edit the `csid == 3155` finish block (#191 wraps `addItem(129)` in free-slot check; #258 appends `elseif (csid == 722)` Transformations). Round-11 rule: any textual CONFLICT (incl. adjacent keep-both) → FAIL. Fix: restack on #191 (or keep-both the inventory guard + CS 722). Content otherwise OK: stacked on #254; CSIDs/vars LSB-aligned; does **not** edit #249 `Soulflayer.lua`.

- **#259** `11ddc3b1fe`:
  1. Duplicates open upstream **#170** (`feat/fishing-and-helm-lv90-gaps` `92bf0a1f18`) which already adds Abyssea-La Theine **132** + Abyssea-Misareaux **216** logging NPC/drop tables (same ids/rates).
  2. tip-owned merge-tree **CONFLICT** vs #170 on `scripts/globals/logging.lua` (zone-order/comment wording only; same payload).
  Fix: close as dup of #170, or restack only if #170 is abandoned.
  Content checks (would PASS alone): zones **132/216** absent on main `03aa232`; LSB ee1f794 weights (sum 10000) → DSP cumulatives match tip exactly (La Theine 0.218…1.0; Misareaux 0.232…1.0 incl. depletion-pool ELM/OAK at base weights); NPC ids **17318671–76** / **17662716–21** = `Logging_Point` in `sql/npc_list.sql`; existing zones untouched except Ghelsba **140** terminator `,`↔`;`.

### PASS notes

- **#254** `42811dab0a`: `STRIKING_A_BALANCE=63`; blank NPC **16974404** from LSB al_zahbi npcs.yaml + slice SQL; Saliyahf/Wazyih/cuboid/CS flow LSB-aligned. merge-tree tip-owned clean vs main + open PRs + round-13 peers (only inherited AH `map.cpp`).
- **#257** `865e3e5a6d`: skill **1820** vitriolic_shower — anim **1295**, aoe frontal cone dist **10**, Burn 30/3/60; lists **254** Wamouracampa + **289** BrassBorer uncommented only; no other live 1820 enables. Luac OK; tip-owned merge-clean vs main/open/peers.
- Merge-tree vs main `03aa232` + all open upstream + batch peers: tip-owned FAILs are #258↔#191 and #259↔#170; #254/#257 clean (inherited AH `map.cpp` only).


## 2026-12-30 (round 14)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #261 | `cursor/mobskills-31-0a32` | `b424b9e7d148c61af685a5a0a2cb2871d74ffdf7` | **PASS** |
| #258 | `cursor/quests-transformations-c11b` | `bb059b37e3dd091eff97854941e80f7cb601d7d1` | **PASS** (recheck; was FAIL @ `4fa806770d`) |

### FAIL details

_(none)_

### PASS notes

- **#261** `b424b9e7d1`: skill **1026** arbor_storm — anim **727**, aoe sphere **1**, dist **10**, knockback **2**, ready 2000/1500 match LSB `mob_skills.yaml`; script fTP **2.0** → `dmgmod=2`, pierce, Weight **75**/60 match LSB `arbor_storm.lua` (LSB `NUMSHADOWS_3` is TODO; DSP uses `info.hitslanded`). Lists: uncomment only **853** Siranpa-kamuy + **870** Mielikki (LSB Mielikki has `# arbor_storm`; Siranpa list stub is arbor_storm-only). No other open PR enables 1026. Luac OK. tip-owned merge-clean vs main + all fork/upstream heads (inherited AH `map.cpp` only; main conflicts the same way).

- **#258** `bb059b37e3` (recheck): CS **722** finish moved above the mission `if/elseif` chain — no longer adjacent to `csid==3155`. merge-tree vs upstream **#191** `8e77fed9b3` **clean**; 3-way merge keeps #191’s free-slot guard + `ITEM_OBTAINED` on `3155/option==6` unchanged. tip-owned clean vs main + all fork/upstream heads (inherited AH `map.cpp` only). Still stacked on #254; does not edit #249 Soulflayer.

- Merge-tree vs main `03aa232` + all open upstream + all fork heads + batch peers: no tip-owned CONFLICT for either tip.


## 2026-12-30 (round 15)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #263 | `cursor/mobskills-32-0a32` | `68051ee2a4fa53a667bf2dc9e9a34ea68f94e7b4` | **FAIL** (superseded) |
| #263 | `cursor/mobskills-32-0a32` | `34e300cb28a0ddc5ba16a0c3a9549ebeb01c77fc` | **PASS** (recheck; Tiger 242 dropped) |
| #265 | `cursor/droplists-remaining-gaps-ec45` | `99a49cfcf505fca0901d5e0f8bd41b0d85fc010c` | **PASS** |

### FAIL details (prior tip)

- **#263** `68051ee2a4`: enabled **2207** on generic **Tiger** list **242** (~50 pools). Fixed on `34e300cb28` (242 left commented).

### PASS notes

- **#263** `34e300cb28`: Tiger **242** remains `-- INSERT ... 2207`; enables only **822** Megantereon / **926** Rakshas / **974** Yaguarogui_group_1. Skill SQL anim **1606**, sphere r**8**, ready **2000**; Amnesia **35**/60. Abyssea NMs in Valhalla zones 132/217/253. Luac OK. tip-owned merge-clean vs main + all fork/upstream (inherited AH `map.cpp` only).

- **#265** `99a49cfcf5` (unique vs #256 `3b3ddc65bb`): **7** `mob_groups` rows — dropid **0→new only**, no other columns: **10181** Chasm_Gnat→**4795**, **10253** Brine_Crab→**4796**, **2402** Poroggo_Madame→**4797**, **2474** Troll_Engraver→**4798**, Hazhalm **2708/2714/2715**→shared **4794**. Droplist loot matches LSB ee1f794 (gnat_wing common+despoil; powder_casket uncommon; Poroggo/Troll remnant `one_of` armor; page **5415**). New dropids **4795–4798** absent on main; no unique dup vs open upstream #170/#316/#332 (stack ancestors only). tip-owned merge-clean vs main + all fork/upstream (inherited AH `map.cpp` only).

- Merge-tree vs main `03aa232` + all open upstream + all fork heads + batch peers: no tip-owned CONFLICT for either tip.


## 2026-12-30 (round 16)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #267 | `cursor/quests-omens-c11b` | `b069e400cd65b7bfd83d745bcdfe38554af70caa` | **PASS** (held: thin flan / solo; superseded) |
| #267 | `cursor/quests-omens-c11b` | `3861b381c13c47f47b15b86063123a9c0c54cd6a` | **PASS** (recheck) |
| #269 | `cursor/mobskills-33-0a32` | `4d0c8837517c89767e95e933f77e6e7f29dfe9c6` | **PASS** |
| #271 | `cursor/mobskills-ec45-01` | `3f733d82170d726062df99cfdf78306c93caa3e1` | **PASS** |

### FAIL details

_(none)_

### PASS notes

- **#267** `3861b381c1` (recheck; unique vs #258 `bb059b37e3`): prior tip lacked LSB flan combat hooks and party-scale flans. Now: `Immortal_Flan.lua` has **SIGHT_RANGE 15**, spawn `SetMagicCastingEnabled(false)`, engage **REGAIN 30** + magic on (`onMobEngaged` = DSP dispatch); skips only `BASE_DAMAGE_MULTIPLIER` (no Valhalla MOBMOD — stated in PR/README). Slice inserts all **18** LSB Omens flans (ids/coords from `navukgo_execution_chamber/mobs.yaml`; free on main). `omens.lua` spawns extras `1 + floor((n-1)/3)` max 6 matching LSB; extras use bcnm condition **0** with concrete Valhalla reason (`battlefield.cpp` `allEnemiesDefeated` softlocks unspawned `CONDITION_WIN_REQUIREMENT`). Quest CSIDs/KI/reward unchanged OK. Luac OK; tip-owned merge-clean vs main + all fork/upstream + #269/#271 (inherited AH `map.cpp` only).

- **#269** `4d0c883751` (unique vs #248 `a3827afc3b`): skill **1540** citadel_buster — uncomment only; SQL anim **1081**, aoe **2** (target sphere), dist **20** match LSB; script fixed base **2088** Light + `resetEnmity` match LSB. List **Proto-Ultima 729** only. Luac OK; tip-owned merge-clean.

- **#271** `3f733d8217`: skill **1847** frenzy_pollen — uncomment only; anim **79**, self; Hundred Fists **20s** match LSB. List **Chasmic_Hornet 814** only. Luac OK; tip-owned merge-clean.

- Merge-tree vs main `03aa232` + all open upstream + all fork heads + batch peers: no tip-owned CONFLICT for #267/#269/#271.


## 2026-12-30 (round 17)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #274 | `cursor/mobskills-ec45-02` | `8d16a05cc12ec13b2e2a86767e53d03ec64db090` | **FAIL** (superseded) |
| #274 | `cursor/mobskills-ec45-02` | `57bb2ee9ea289469dacaaa5c1373f83fb5799e91` | **PASS** (recheck) |
| #276 | `cursor/mobskills-34-0a32` | `516df4925b69d1e595f58551d94b2c4d77c75228` | **FAIL** |

### FAIL details

- **#274** `8d16a05cc1`: enables skill **1969** `reprobation` on **Kadraeth_the_Hatespawn** list **920**.
  1. LSB ee1f794 `abyssea_vunkerl/mobs.yaml` lists Kadraeth skills with **`# - reprobation` commented** (only `mind_blast` live). Enabling 920 invents a move that NM does not use on LSB.
  2. Fix: **drop** `INSERT ... ('Kadraeth_the_Hatespawn',920,1969)`; keep **Ashtaerh_the_Gallvexed 788** (LSB `skill_list: soulflayer_nm` id **234** includes reprobation) + skill SQL/script.
  3. Otherwise OK: uncomment-only skill row — anim **1333**, aoe sphere **1**, dist **7** match LSB yaml; script `dispelAllStatusEffect(DISPELABLE|FOOD)` + `DISAPPEAR_NUM` matches LSB / Valhalla `mind_purge` pattern; no shared-list enables; no open-PR dup; tip-owned merge-clean (inherited AH `map.cpp` only).

### FAIL details (continued)

- **#276** `516df4925b69`: Shrouded Maw Diabolos list **378** enable of 1903/1904/1905/1906/1907/1910.
  1. LSB ee1f794 `data/mob_skill_lists.yaml` list **`diabolos` id 378** contains only **`noctoshield_1`** (skill id **546**). The claimed six skills live on LSB **`pet_diabolos` id 380** — which Valhalla already has fully enabled (`Pet-Diabolos`,380). Enabling them on 378 invents list membership LSB does not give Shrouded Maw Diabolos.
  2. **Existing-row changes** in `sql/mob_skills.sql`: live inserts 1904/1905/1906/1907 change anim **142→1126**, **143→916**, **144→917**, **145→1127**. Those skill ids are already used by Valhalla **Pet-Diabolos 380** (and shared by Dynamis list 35 when enabled) — anim edits override the existing Diabolos pet implementation.
  3. Tip-owned **add/add CONFLICT** vs upstream sarthax **#205** `feat/mobskills-7-9-12` on `camisado.lua`, `dream_shroud.lua`, `nether_blast.lua` (and peers).
  4. List **35** correctly untouched. Scripts are mostly faithful DSP ports of LSB pet scripts, but that does not clear (1)–(3). Fix direction: do **not** enable 378 bloodpacts; do **not** retarget live skill-row anims used by pet 380; if Shrouded Maw needs moves, align with LSB’s actual 378 content (`noctoshield_1` / id 546) or a Claude-sourced non-invented list plan.

### PASS notes

- **#274** `57bb2ee9ea` (recheck; was `8d16a05cc1`): Kadraeth **920** reprobation row remains commented; only **Ashtaerh 788** enabled. Skill SQL anim **1333** / sphere r7 + `reprobation.lua` food-dispel unchanged OK. tip-owned merge-clean vs main + all fork/upstream heads (inherited AH `map.cpp` only). No open-PR dup.


## 2026-12-30 (round 18)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #277 | `cursor/quests-dawn-delectability-c11b` | `e750aac5831445a7ffaaf8b263c2d0aa07d0aec2` | **FAIL** |

### FAIL details

- **#277** `e750aac583`: The Dawn of Delectability (Crystal War 5).
  1. **Duplicate open PR**: fork **#136** `cursor/quests-wotg-toau-2-c11b` (`c216399b1850`) already ports the same quest on the same Ranpi files. tip-owned **content CONFLICT** vs #136 in `scripts/globals/quests.lua`, `Windurst_Waters/npcs/Ranpi-Monpi.lua`, `Windurst_Waters_[S]/npcs/Ranpi-Monpi.lua`. Drop one; do not dual-enable.
  2. **Unnecessary stack on #267 / upstream #339**: unique diff vs Omens tip is only the Dawn README + Ranpi present/S + a `-- + --` comment on existing `THE_DAWN_OF_DELECTABILITY = 5`. Omens∩unique = `quests.lua` comment-only overlap; **unique patch applies cleanly to `main`**; dawn-only tree vs Omens tip is merge-clean. **Rebase onto `main`** — do not depend on Omens/#339.
  3. Content notes (for the surviving PR after rebase / dedupe): CSIDs 117–120 / 978–983, items 5473/5660–5662, reward 19101, KIs 954/955 match LSB ee1f794 + Valhalla tables; `vanaDay()` ≡ LSB `VanadielUniqueDay`. Present Ranpi keeps **In a Stew** then **Crisis** (including AVAILABLE offer `0x0102`) **above** Dawn — good / better than #136’s Dawn-above-Crisis-offers order. List 35 N/A. No SQL.

### PASS notes

_(none this item)_

### Stack note

**#277 does not need #267.** Rebase Dawn onto `main` (and close or strip Dawn from #136) before recheck.


## 2026-12-30 (round 18b)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #136 | `cursor/quests-wotg-toau-2-c11b` | `c216399b1850aa05bde0b20e9337d538f093f4c8` | **FAIL** |
| #280 | `cursor/mobskills-ec45-03` | `cd53084c7ef9887780fea43aece90bd1d68516c5` | **FAIL** |

### FAIL details

- **#136** `c216399b1850`: five-quest tip still packages **wotg-toau-1 + wotg-toau-2** vs `main`.
  1. **Duplicates upstream #319** (Die is Cast + bundled toau-1): 25 overlapping paths; **22 identical** to #319, **3 differ** (`quests.lua`, `Ekhu_Pesshyadha.lua`, `Qutiba.lua`). Textual merge-tree vs #319 is clean only because most blobs match — still a duplicate enable. **Drop the eight toau-1 quests** (Cook-a-roon, Arts and Crafts, Rock Bottom, Hammering Hearts, Flipside, Lost in Translocation, Message on the Winds, Weekly Adventurer) and leave those to #319.
  2. **Tip-owned CONFLICT** vs fork **#190** Led Astray: `Aht_Urhgan_Whitegate/Zone.lua`, `Mhasbaf.lua` (Such Sweet / Arts vs Led Astray regions).
  3. **Dawn changes existing Valhalla behavior**: present Ranpi runs Dawn (`978`…) **above** Crisis **AVAILABLE** offer `0x0102` / completed defaults. Keep **In a Stew → full Crisis (incl. AVAILABLE) → Dawn**.
  4. **Keep / rebase onto `main` only**: Dawn (after priority fix), Fumbling Friar, What Friends Are For, Such Sweet Sorrow, Taste of Honey — then restack Zone/Qutiba with #190/#319.

- **#280** `cd53084c7e`: frog_song **1957**.
  1. **Tip-owned CONFLICT** vs upstream sarthax **#280** `cursor/mobskills-17-0a32` (`5e11ab4a5d`) in `sql/mob_skills.sql` — adjacent uncomment **1956 fire_break** vs **1957 frog_song** (keep-both still FAIL).
  2. Otherwise LSB-OK: `poroggo` id **196** includes `frog_song`; Dom Juan skills include it; anim **1359**; script charm+costume **1812** matches LSB. All **38** Valhalla pools on list 196 use **family 196** (Poroggo) — Toad/Crapaudy/Squib/etc. are family poroggos, not hitchhikers. List **827** NM-only OK. Rebase/restack after upstream #280 lands or keep-both with explicit adjacent resolution then recheck.

### PASS notes

_(none this item)_


## 2026-12-30 (round 18c)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #280 | `cursor/mobskills-ec45-03` | `e1e2c42640c8c49de9c37906f6453e5492aeb3a2` | **PASS** (recheck) |

### FAIL details

_(none this item)_

### PASS notes

- **#280** `e1e2c42640` (recheck; was `cd53084c7e`): restacked on `cursor/mobskills-17-0a32` / upstream sarthax **#280** (`5e11ab4a5d`). Unique vs parent is frog_song only (`frog_song.lua` + uncomment 196/827 list rows + skill **1957** anim **1359**); **1956 fire_break** retained from parent — adjacent conflict gone. tip-owned merge-clean vs main + all fork/upstream heads (inherited AH `map.cpp` only). LSB poroggo **196** / Dom Juan **827** enable still OK.

### Quest follow-ups

- **#277**: CLOSED (duplicate) — no recheck.
- **#136**: still `c216399b1850` OPEN — no fix tip landed; prior FAIL stands.


## 2026-12-30 (round 19)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #278 | `cursor/mobskills-35-0a32` | `2fe2edfdf4bb7da0f32995203177c5440f995549` | **FAIL** |
| #277 | `cursor/quests-dawn-delectability-c11b` | `1478adf22d36a62b5e1a625d31182d99c4229654` | **PASS** (recheck) |
| #136 | `cursor/quests-wotg-toau-2-c11b` | `35dfb4cc141929218bd5d3bf1daf81cd4f522890` | **FAIL** (recheck) |

### FAIL details

- **#278** `2fe2edfdf4`: enables **1736** `axe_throw` on **MamoolJa 176**.
  1. **Tip-owned CONFLICT** vs fork **#195** `cursor/mobskills-21-0a32` (`7a7f9cfc44`) in `sql/mob_skill_lists.sql` — same MamoolJa 176 block (#195 enables 1735/1737/1839/1840; this tip enables 1736 + comment on 1735). Restack on #195 or keep-both then recheck.
  2. Otherwise LSB-OK: `mamool_ja` id **176** includes `axe_throw`; all **49** Valhalla pools on list 176 are **family 176**; uncomment-only for 1736 (skill already live via main `INSERT IGNORE` anim **1154** / range 15). javelin 1735 left commented.

- **#136** `35dfb4cc14` (recheck; was `c216399b1850`): trimmed Dawn + toau-1; stacked on **#190** Led Astray.
  1. Still **tip-owned CONFLICT** vs upstream **#319** / **#234** and forks **#237** / **#118** on `quests.lua` + **`Qutiba.lua`** (Taste of Honey vs Arts/Die-is-Cast Qutiba). Restack/keep-both with #319 (or ship Taste without fighting Arts markers) then recheck.
  2. Progress since prior FAIL: no Ranpi/Dawn; no toau-1 file set; Zone.lua Such Sweet additive beside Led Astray.

### PASS notes

- **#277** `1478adf22d` (recheck; was `e750aac583`): based on **`main`** (Omens stack dropped). Present Ranpi: **In a Stew → full Crisis (incl. AVAILABLE `0x0102`) → Dawn**. CSIDs/items/KIs/reward match LSB; tip-owned merge-clean vs main + all heads including #136 (inherited AH `map.cpp` only).


## 2026-12-30 (round 19b)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #278 | `cursor/mobskills-35-0a32` | `de4156a998c3a32205e8e67fea1f99737806840d` | **PASS** (recheck) |

### FAIL details

_(none this item)_

### PASS notes

- **#278** `de4156a998` (recheck; was `2fe2edfdf4`): restacked on **#195** `cursor/mobskills-21-0a32` @ **`7a7f9cfc44`** (unchanged vs prior QA tip). Unique vs #195 is **only** uncomment `MamoolJa,176,1736` axe_throw. tip-owned merge-clean vs main + all fork/upstream heads (inherited AH `map.cpp` only). #195’s javelin/vorpal/rushing enables retained. No open sarthax PR currently titled/headed as `cursor/mobskills-21-0a32` (fork #195 still open on `main` at same SHA).

### Quest follow-ups

- **#136**: still `35dfb4cc14` — no new tip; prior round-19 FAIL stands (Qutiba/quests.lua vs #319).


## 2026-12-30 (round 19c)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #195 | `cursor/mobskills-21-0a32` | `7a7f9cfc44bedad9a6b5550e970258436365c19f` | **FAIL** (first full QA) |
| #136 | `cursor/quests-wotg-toau-2-c11b` | `0a60790d4007b14420586538e3ddc545c4f7aaae` | **FAIL** (recheck) |
| #286 | `cursor/mobskills-ec45-04` | `bbad01733c9f0720c44a81943e1d313dd7a3cda7` | **PASS** |

### FAIL details

- **#195** `7a7f9cfc44` — never previously PASS’d in REVIEW-LOG (only cited as #278’s stack parent).
  1. **Amun list 856** enables **439** petro_gaze, but LSB `abyssea_attohwa` Amun skills have **`# - petro_gaze` commented** (only catharsis live). Drop 856/439.
  2. **LividrootAmoo 296** enables **318** somersault, but LSB Lividroot skills have **`# - somersault_1` commented**. Drop 296/318.
  3. **Existing-row change**: live `mob_skills` **318** somersault ready **1500→1000** (also used by FlyDark **375** / Flame_Skimmer **997**). Do not retune shared live rows.
  4. Keep: MamoolJa **176** enables **1735/1737/1839/1840** (LSB `mamool_ja` has javelin_throw, vorpal_blade_1737, rushing_slash_2, rushing_stab); javelin SQL anim **1153** / range 15 + DRG AnimationSub script; petro_gaze skill SQL/script (anim 183 cone 10) OK to land without the bad list enables. tip-owned merge-clean.

- **#136** `0a60790d40` (recheck; was `35dfb4cc14`): restacked on upstream **#319**. Prior Qutiba/quests.lua conflicts vs #319/#234/#118 **cleared** (ancestors). Unique vs #319 is the four quests only (no Dawn / no toau-1). **Still FAIL**: tip-owned **CONFLICT** vs fork **#190** Led Astray on `Aht_Urhgan_Whitegate/Zone.lua` (Such Sweet `onZoneIn` CS 956 vs Led Astray regions). Restack on #190+#319 or keep-both Zone.lua then recheck.

### PASS notes

- **#286** `bbad01733c`: immortal_shield **1965** on **233 / 311 / 788**; Kadraeth **920** left commented. LSB `soulflayer` id **233** includes immortal_shield (shared family — Valhalla’s 12 list-233 pools are all family 233 Soulflayers; spread to regulars matches LSB). List **311** (Mahjlaef/Taelmoth) mirrors LSB `soulflayer_nm` (immortal_shield); **788** Ashtaerh same. Skill SQL anim **1329** self; script `EFFECT_MAGIC_SHIELD` via MobBuffMove. tip-owned merge-clean vs main + all heads (inherited AH `map.cpp` only). Stacked on ec45-02 / upstream #342 reprobation parent OK.

## 2026-12-30 (round 19d)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #195 | `cursor/mobskills-21-0a32` | `91217abe414a3ee4c00390e3b4a304aa8c23828f` | **FAIL** (recheck) |
| #278 | `cursor/mobskills-35-0a32` | `8b4b57596cc6b8e74412cffbdb763d1895ae2f6d` | **FAIL** (recheck; was PASS @ `de4156a998`) |
| #136 | `cursor/quests-wotg-toau-2-c11b` | `64a9c30ad82a5e283d4498d9529b90e39aca8e8b` | **PASS** (recheck; #190 contained) |
| #287 | `cursor/mobskills-ec45-05` | `350fad82ffaa01933646fe35048b35ad98988192` | **PASS** (first full QA) |

### FAIL details

- **#195** `91217abe41` (recheck; was `7a7f9cfc44`): unique tip drops Amun **856/439** + LividrootAmoo **296/318** and restores somersault **318** ready **1500** (main) — prior invent/retune FAILs cleared. **Still FAIL**: tip-owned **CONFLICT** vs fork **#204** / upstream **#291** (`cursor/mobskills-23-0a32` @ `84468de974`) on `sql/mob_skill_lists.sql` Amun **856,439** (this tip comments per LSB `abyssea_attohwa`; #204 enables). Fix: strip petro_gaze list/SQL/script overlap from this tip (leave to #204) **or** wait until #204 drops Amun enable / lands, then recheck. Keep MamoolJa **176** **1735/1737/1839/1840** + javelin script.

- **#278** `8b4b57596c` (recheck; was PASS on `de4156a998` / parent `7a7f9cfc44`): unique vs #195 is still only uncomment `MamoolJa,176,1736` axe_throw (LSB `mamool_ja` + anim **1154** / range 15 via existing `INSERT IGNORE`). **FAIL**: tip-owned **CONFLICT** vs fork **#204** / upstream **#291** on unique file `sql/mob_skill_lists.sql` (Amun hunk inherited from new #195 tip). Blocked until #195 clears the #204 clash (or #204 merges/drops Amun). Content of the 1736 enable itself is OK.

### PASS notes

- **#136** `64a9c30ad8` (recheck; was `0a60790d40`): merge commit `Merge Led Astray (#190) into wotg-toau-2 tip`. **Zero** tip-owned `Aht_Urhgan_Whitegate/Zone.lua` CONFLICT vs fork **#190**, base Die-is-Cast `#237`/`#319` tip `140108b890`, main `03aa232`, and all open fork/upstream heads that touch Zone (fork #267/#258/#254/#246/#190; up #339/#336/#333/#327). Full unique-file tip-owned sweep clean. Led Astray regions **7–8** + CS **809/813** present; Such Sweet CS **956** additive on the same Zone. **#190 fully contained**: `caea7ea2f8` is an ancestor of `64a9c30ad8`; all 8 #190-vs-main paths exist on the tip; only `quests.lua` / `Zone.lua` blobs differ, and both are supersets (Such Sweet + `-- + --` annotations). **Close #190** as superseded by #136 — do **not** upstream #190 separately.

- **#287** `350fad82ff`: xenoglossia **1823** anim **1285** self (LSB `mob_skills.yaml`); enables **only** `Dextrose` list **299** (LSB `dextrose` skills include xenoglossia; Guimauve pool **1840** already shares skill_list **299**). Script uses existing `EFFECT_SPONTANEITY` (UFASTCAST **150** + `EFFECTFLAG_MAGIC_BEGIN`) — DSP equivalent of LSB UFASTCAST listener. Based on main; luac OK; tip-owned merge-clean vs main + all open heads (no other tip ±enables 1823). Odd-ID Abyssea, pre-Adoulin.

## 2026-12-30 (round 19e) — backlog abilities + missions

Oldest never-upstreamed backlog batch (abilities #132–#134, missions #152/#160/#161). Reviewed via [QA abilities 132-134](bc-f7cbeaab-f56e-54df-9e03-bf232d528cf6) + [QA missions 152 160 161](bc-f44b8a17-fa94-5070-8ad4-787231f21024); results verified against live tips.

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #132 | `cursor/fix-job-abilities-6-f24d` | `0535341b3cecc72823bcf9c5be22ccfe5992410f` | **FAIL** |
| #133 | `cursor/fix-job-abilities-7-f24d` | `8f3ddf22fb6ed227b48da9a9036e4613d38ea367` | **PASS** |
| #134 | `cursor/fix-job-abilities-8-f24d` | `1ca8f6b96a707d3cf6209ca511d9ba3e9ba02c40` | **PASS** |
| #152 | `cursor/missions-cop-4-b181` | `fb236eefe05edeccafb2fb4de9979b5dfbbc2b6d` | **PASS** (stack on CoP-2) |
| #160 | `cursor/missions-wotg-2-b181` | `0164c1f5a411276ae370fa981fca8e8b2f107cb9` | **FAIL** |
| #161 | `cursor/missions-cop-5-b181` | `2353db27f96fb5bdc3d24dfb8d48823baabb1062` | **PASS** (stack on CoP-2) |

### FAIL details

- **#132** `0535341b3c`:
  1. `despoil.lua` random debuff pool omits `EFFECT_SLOW`; order/contents ≠ LSB `thief.lua` `despoilDebuffs`.
  2. Uses `getStealItem()` / `itemStolen()` (`DROP_STEAL`) instead of LSB despoil droplist (`getDespoilItem` / `DROP_DESPOIL`); ignores per-debuff power/messages (always power 10).
  3. `sengikori.lua` applies `MOD_SKILLCHAINBONUS` / `MOD_MAG_BURST_BONUS` on gain — LSB applies/consumes via WS hooks (`SENGIKORI_*_DMG_DEBUFF`); not “until next WS.”
  4. Tip-owned **CONFLICT** in `sql/abilities.sql` vs `cursor/fix-job-abilities-4-f24d` @ `c9395ad118` (Spur insert after id 235).

- **#160** `0164c1f5a411`:
  1. **Valhalla regression**: removes live **Gifts of the Griffon** quest wiring from NPCs (worst: `Louxiard.lua` offer/trade/finish wiped for PoV-only). Compose with `elseif` / early-return (as #113), do not delete.
  2. Tip-owned **CONFLICT** vs fork **#113** / upstream **#231** on `Southern_San_dOria_[S]/npcs/Raustigne.lua` (PoV M21 vs M09 CS 86).
  3. PR text says Raustigne CS **148** stays on #113; tip implements full PoV turn-in helpers — align docs or move turn-in onto #113 stack.

### PASS notes

- **#133** `8f3ddf22fb`: Bounty Shot **269** insert-only (lv87, recast 60/id 51, anim 189) matches LSB→DSP; TH pre-bump ≤4 + floor 2; luac OK; merge-clean vs main + #132 + abilities-4 peer.
- **#134** `1ca8f6b96a`: script-only nightmare/ultimate_terror; SQL 642/643 already on main; Valhalla pet patterns; merge-clean.
- **#152** `fb236eefe05e`: Mothercrystals leave-CS trailing **1**; Three Paths BCNM path vars on `0x7d01` finish; `desires_of_emptiness` TextIDs → Vahzl; Sacrarium key at status **4**. tip-owned clean vs main/#161; stack on `feat/missions-cop-2` (sarthax **#222**) — merge #222/#123/#263 first. `needs-local-test`.
- **#161** `2353db27f96f`: sewer CS `0x0067` gated status **2** (Valhalla ladder); PsoXja `prevZone == 111`; Ru’Hmet portal TextIDs. tip-owned clean; same CoP-2 stack. `needs-local-test`.

## 2026-12-30 (round 19f)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #288 | `cursor/mobskills-ec45-06` | `c47372c55daa0f9027c90bae23bd7991a2a23fd5` | **PASS** (first full QA) |

### PASS notes

- **#288** `c47372c55d`: strap_cutter **2359** anim **1201** range **20** (LSB `mob_skills.yaml`); enables **only** `CheeseHoarder` list **288** (LSB Alzadaal `Cheese_Hoarder_Gigiroon` skills include strap_cutter; sole pool with skill_list **288** is Cheese_Hoarder_Gigiroon **705**). Script ports LSB shuffle + unequip 3–5 slots + `EFFECT_ENCUMBRANCE_I` 60s via DSP `getEquipID`/`unequipItem`/`bit.bor` (no `hasSlotEquipped`). Based on main; luac OK; tip-owned merge-clean vs main + all open heads including #287.

## 2026-12-30 (round 19g)

Upstream note: fork **#133/#134/#288/#152/#161** landed as sarthax **#346–#350**. Priority rechecks **#195/#278/#136** and **#287** remain as logged in rounds **19d**/**19f** (no new tips). Backlog resumes oldest-first after those; **#132/#160** returned to their agents (no re-QA here).

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #166 | `cursor/missions-toau-5-b181` | `a71a7d07d7bfc06dac133ee98df16574c017e67d` | **FAIL** |

### FAIL details

- **#166** `a71a7d07d7`: ToAU-5 Unraveling / Mhaura / `_20t` printf.
  1. Tip-owned **CONFLICT** on `RuLude_Gardens/npcs/Pherimociel.lua` vs open upstream **#222** (and fork CoP tips **#123/#152/#161** / up **#263/#349/#350**) — #222 already owns Unraveling `10098`+`option==1`+`AhtUrganStatus`+`0x273E` paren fix.
  2. Content delta beyond #222 is useful for Valhalla (`AhtUrganStatus==0` trigger gate; CS **10099** `needToZone`; warp **(0,0,0)** so Wajaom `onZoneIn` 0,0,0→CS 11 fires — #222 warps retail coords which **skip** that branch; Mhaura `require settings`; comment `_20t` printf). Restack on **#222** (keep-both / take Valhalla warp) then recheck.

## 2026-12-30 (round 19h)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #167 | `cursor/missions-wotg-3-b181` | `15106333059ff40fd755487fb03dec3f011f7475` | **FAIL** |

### FAIL details

- **#167** `1510633305`: WotG-3 PoV Coucheutand/Rongelouts + shared helper.
  1. Tip-owned **CONFLICT** on `Southern_San_dOria_[S]/npcs/Raustigne.lua` vs fork **#113** / upstream **#231** (PoV CS **148** helpers vs #113 M09/M11 ordering). Restack on #113 (early-return PoV above existing handlers) then recheck.
  2. Content otherwise OK vs LSB `21_Proof_of_Valor`: Coucheutand bit **15** orc trades (16656/2510/2511/554 → 5/10/10/15); Rongelouts bit **18** gnole claw **2521** / Prog CS 137–144; TextIDs **14025/14026/14297**; rewards tier table; **keeps** Gifts of the Griffon on Rongelouts (unlike #160). Helper merges clean vs #160. luac OK. Stacked on `feat/wotg-missions-combined`.

## 2026-12-30 (round 19i)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #181 | `cursor/missions-windurst-4-b181` | `aeea1ebacf275db5a78df91a142eca21cfd6bb61` | **PASS** |

### PASS notes

- **#181** `aeea1ebacf`: require-only fill-gaps. Eleven VAIN zone-ins get `require missions` (WINDURST/VAIN already referenced); Inner Horutoto `_5cp`–`_5cu` get `require keyitems` for `CRACKED_MANA_ORBS` (**28**); Patt-Pott gets missions+keyitems (Three Kingdoms consul); Nanaa Mihgo gets missions (Lost for Words). No logic/SQL/ID changes. Based on main; luac OK; tip-owned merge-clean vs main + all open heads. `needs-local-test` for VAIN zone-ins / orb KI / consul.

## 2026-12-30 (round 19j)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #182 | `cursor/missions-sandoria-3-b181` | `cbb58417fd6d26f9624d5eae5fb907882798b4ea` | **PASS** |
| #160 | `cursor/missions-wotg-2-b181` | `68403b5630997199dc09d421693e7bfcd04fa880` | **FAIL** (recheck; was `0164c1f5a411`) |

### FAIL details

- **#160** `68403b5630` (recheck on **#113** `d48be64a4cb3`):
  1. Tip-owned **CONFLICT** on `Southern_San_dOria_[S]/npcs/Raustigne.lua` vs open fork **#167** (`1510633305`) — both add PoV CS **148** helpers; #167 is not stacked on this tip. Restack **#167** onto #160 (or drop Raustigne from #167) then recheck.
  2. **Named recheck checks otherwise OK:**
     - **Griffon intact:** Louxiard keeps offer `0x015` / stage `0x016`/`0x027` / plume trade `0x01A`+mask bit 1 **above** PoV CS 119; Elnonde/Sabiliont/Loillie/Machionage/Illeuse plume trades retained (same Griffon hit counts as main); Eumielle default `0x26E` restored.
     - **Raustigne vs #113 / upstream #231:** merge-tree **clean** (SHA231 ≡ #113 tip); keeps CS 86/87/147/149 + BoyAndTheBeast; PoV early-return after M09.
     - **PR text matches code:** body + README say CS **148** turn-in lives here via `wotg_proof_of_valor.onRaustigneTrigger/Finish` (not deferred to #113) — matches tip.
  3. Hauberliond `npc_list` **17105510** `blank`→`Hauberliond` + slice SQL OK; luac OK; stacked on #113.

### PASS notes

- **#182** `cbb58417fd`: single `require keyitems` on `Xarcabard/npcs/qm5.lua` for existing `FIGURE_OF_GARUDA` (**482**) Breaking Barriers path. Based on main; tip-owned merge-clean; luac OK.

## 2026-12-30 (round 19k)

Priority tips unchanged vs 19d/19f — reconfirmed: #195/#278 still tip-owned CONFLICT vs open #204/#291; #136 still PASS (#190 ancestor; Zone clean); #287 still PASS. Upstream note: #181/#182 → sarthax **#351/#352**. #166/#167 with b181 for restack; #160 expected PASS after #167 restacks.

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #195 | `cursor/mobskills-21-0a32` | `91217abe414a3ee4c00390e3b4a304aa8c23828f` | **FAIL** (reconfirm; unchanged) |
| #278 | `cursor/mobskills-35-0a32` | `8b4b57596cc6b8e74412cffbdb763d1895ae2f6d` | **FAIL** (reconfirm; unchanged) |
| #136 | `cursor/quests-wotg-toau-2-c11b` | `64a9c30ad82a5e283d4498d9529b90e39aca8e8b` | **PASS** (reconfirm; unchanged) |
| #287 | `cursor/mobskills-ec45-05` | `350fad82ffaa01933646fe35048b35ad98988192` | **PASS** (reconfirm; unchanged) |
| #183 | `cursor/missions-rotz-3-b181` | `b51330cd65daf20efbc5eff5b3cff640165383e0` | **PASS** |
| #188 | `cursor/npc-scripts-7-489e` | `1c938cafece937e2899bf5a9fe5e802ac682de89` | **PASS** |

### PASS notes

- **#183** `b51330cd65`: `Lower_Jeuno/Zone.lua` `require keyitems` for existing `LAMP_LIGHTERS_MEMBERSHIP_CARD` / Zilart hooks. Based on main; tip-owned clean; luac OK.
- **#188** `1c938cafec`: new NPC scripts matching LSB ee1f794 — RoMaeve `qm3` Moongate Pass **485** + rotate/hide; Chamber `_4o0` Prismatic Fragment **247** CS 2; Hugo Merry map CS 5065/5066 + MAP_OF_AL_ZAHBI **1856**; Caedarva `qm8` Lamian Fang Key **2219** once/`VanadielDayOfTheYear`. Filenames match `npc_list` (Hugo **16982538**, RoMaeve qm3 **17277208** coords, Caedarva qm8 **17101317**, `_4o0` **17465555**). tip-owned clean; luac OK; no SQL.

## 2026-12-30 (round 19l)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #189 | `cursor/quests-wotg-toau-3-c11b` | `c7ecc243d6c424226d11dd2a5a0c80f944f0f99b` | **PASS** |

### PASS notes

- **#189** `c7ecc243d6`: ToAU serpent chain on `feat/missions-toau-2`. Quest IDs **43–46** match LSB ahtUrhgan table. Saga/Ode/Bow/Fist CSIDs, Halvung qm7 **17031723** + LILAC_RIBBON **855**, Giwahb **16986746** + Frayed Arrow **2462**, Leypoint Rusty Medal **2461**, titles **501/507/508**, Imperial Gold **2187**, TextID offsets (BESIEGED **6834**, INCREASED_STANDING **8003**) documented vs LSB Δ. Wajaom Zone adds Saga CS 12→13 without breaking Unraveling status-1 gate. tip-owned merge-clean vs main + open heads; luac OK. `needs-local-test`.

## 2026-12-30 (round 19m)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #190 | `cursor/quests-wotg-toau-4-c11b` | `caea7ea2f8a70416986c2d5aad28186c71ee8dd4` | **PASS** (superseded by #136; close) |

### PASS notes

- **#190** `caea7ea2f8`: unchanged tip; still an **ancestor** of #136 `64a9c30ad8`. Led Astray fully carried there. **Close #190**; do not upstream separately (same as 19d).

## 2026-12-30 (round 19n)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #191 | `cursor/npc-scripts-8-489e` | `bc6c0540a8fa53af8d760ac92586e8ff3fd9ef32` | **PASS** |

### PASS notes

- **#191** `bc6c0540a8`: Den `_4gb` blue rancor altar (items **1138→1141**, LANTERN_OFFSET+13) matches Valhalla `_4gc`/`_4gd` trade pattern + LSB trigger text; Pecca-Pocca Requiem CS 233/234 + SHEAF **970**; Vunkerl qm4 Redeeming Rocks prog 3→4 + KIONITE **953** (npc **17117955** coords). Quest/KI IDs from globals; tip-owned clean; luac OK.

## 2026-12-30 (round 19o)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #192 | `cursor/npc-scripts-9-489e` | `68122812072a6e62d992fbd413fdeeeff623ae46` | **PASS** |

### PASS notes

- **#192** `6812281207`: Heptachiond Requiem (CS 104–108, reward Recall-Meriph **4689**); Rodeupansat Evil at the Inlet (CS 106–110, seal **968**, reward Recall-Jugner **4687**); Vunkerl qm6 CS 112 removes seal. CSIDs match LSB; npc_list Heptachiond **17494766**, Rodeupansat **17478150**, qm6 **17117983**. Pairs with #191 Pecca-Pocca. tip-owned clean; luac OK. `needs-local-test` (Campaign brass ribbon TODO noted, matches LSB).

## 2026-12-30 (round 19p)

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #194 | `cursor/quests-balasiel-knight-c11b` | `b141ee6cb8fca9db7d7c61372b187329fea0344c` | **PASS** |

### PASS notes

- **#194** `b141ee6cb8`: on `feat/quests-ws-1`. Fixes re-offer read of `SquiresTest_Event`; Test II gate **lvl ≥10** (LSB); Knight's Test uses `ADVANCED_JOB_LEVEL`; adds `JOB_GESTURE_PALADIN` **1744** on PLD unlock; Chanpau CS `0x275` sets `SquiresTestII_Option` for Morjean. tip-owned clean vs main/open; luac OK. `needs-local-test`.

## 2026-12-30 (round 19q)

Priority rechecks after tip restacks: #167 onto #160 (Raustigne unique dropped); #166 onto up#222; #132 Despoil-only on #133/up#346; #195 drops petro_gaze/#204 overlap; #278 restacked on new #195.

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #167 | `cursor/missions-wotg-3-b181` | `6f90d7d4ac35874029df846aa861ee7cbdd1db3a` | **PASS** (recheck; was `1510633305`) |
| #160 | `cursor/missions-wotg-2-b181` | `68403b5630997199dc09d421693e7bfcd04fa880` | **PASS** (recheck; prior FAIL was vs old #167) |
| #166 | `cursor/missions-toau-5-b181` | `f8cc033d7523cf6a23fb9ecd7e48a0045c5b882f` | **PASS** (recheck; was `a71a7d07d7`) |
| #132 | `cursor/form-job-abilities-6-f24d` | `bceec877f2270faf05b77b3dbab545f0e6184380` | **PASS** (recheck; was `0535341b3c`) |
| #195 | `cursor/mobskills-21-0a32` | `3be90333c8fa01d1f3418dbe34fb6f917e5a85c5` | **PASS** (recheck; was `91217abe41`) |
| #278 | `cursor/mobskills-35-0a32` | `b7f674b0d37a4d17b5124c6cebf5fda2afa3298f` | **PASS** (recheck; was `8b4b57596c`) |

### PASS notes

- **#167** `6f90d7d4ac` (on **#160** `68403b5630`): unique no longer owns `Raustigne.lua` (inherited only). Coucheutand bit **15** orc trades (16656/2510/2511/554 → 5/10/10/15); Rongelouts bit **18** gnole claw **2521** / CS 137–144; Griffon plume trade kept. tip-owned merge-clean vs main + all open (incl. #263/#349/#350). luac OK.

- **#160** `68403b5630` (on **#113** `d48be64a4cb3`): prior tip-owned CONFLICT vs #167 on Raustigne **cleared** (167 restacked). Griffon intact on Louxiard (`0x015`/`0x016`/`0x027`/plume above PoV 119); Raustigne CS 86/87/147/149 + BoyAndTheBeast + PoV helper; Hauberliond `npc_list` **17105510**. tip-owned clean vs main + open. luac OK.

- **#166** `f8cc033d75` (on up**#222** `370b5cd402` / `feat/missions-cop-2`): Valhalla delta only — Pherimociel gates `AhtUrganStatus==0`; CS **10099** `needToZone(true)`; warp `(0,0,0)` zone 51; Mhaura `require settings`. Keeps #222 `option==1` + `0x273E` paren. tip-owned clean vs main + #263/#349/#350 + open. luac OK.

- **#132** `bceec877f2` (on **#133**/`cursor/form-job-abilities-7-f24d` ≡ up**#346** `8f3ddf22fb`): Despoil-only (Sengikori dropped). `despoilDebuffs` order + `processDebuff` powers/messages match LSB ee1f794 `thief.lua` exactly (EVA/DEF/ACC/ATK/MAB/MDB/SLOW; powers 10/30/10/20/10/20/MND-slow clamp). `despoil_effects` rows match LSB. DSP `DROP_DESPOIL=0x04` used in `getDespoilItem` with steal fallback; `itemDespoiled` / `getDespoilDebuff` bound. Ability id **212** fills DSP enum gap (LSB id 228). `abilities.sql` insert-only; merge-tree **clean** vs abilities-4 Spur **265** + all form-job-abilities-* + open heads. luac OK.

- **#195** `3be90333c8` (based on main): petro_gaze script/SQL/list overlap with **#204**/up**#291** **removed**. No Amun **856/439** or LividrootAmoo **296/318** enables; somersault **318** ready left at main **1500** (no shared-row retune to 1000). MamoolJa **176** keeps **1735/1737/1839/1840**; javelin_throw script AnimationSub/DRG + SQL anim **1153**/range **15**. tip-owned merge-clean vs #204/#291 + all open. luac OK.

- **#278** `b7f674b0d3` (on **#195** `3be90333c8`): unique only uncomment MamoolJa **176/1736** axe_throw (LSB `mamool_ja`; anim **1154** via existing INSERT IGNORE). tip-owned clean vs #204/#291 + all open. Content OK.

## 2026-12-30 (round 19r) — HOLD

Von HOLD: pause for Sarthax catch-up. In-flight fix rechecks finished in **19q** (all **PASS**). Backlog sweep (#196/#197/#199/#200/#202/#215/#242/#253) **skipped**. Open `-c11b` quest batch tips unchanged vs last PASS (12 open PRs; #190 already closed as superseded by #136). No further QA until resume.

## 2026-12-30 (round 19s) — last before HOLD

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #290 | `cursor/quests-wayward-teatime-c11b` | `9d8855120d86b124bd7d021cf69337eac5693bd7` | **FAIL** |

### FAIL notes

- **#290** `9d8855120d` (based on main): Wayward Automaton + Operation Teatime (PUP AF1/AF2).
  1. **Tip-owned add/add CONFLICT** on `scripts/zones/Caedarva_Mire/mobs/Caedarva_Toad.lua` vs open fork **#249** / upstream **#329** (`cursor/nm-scripts-17-489e` @ `87baa0b962`) — #249 stub (REGAIN only, empty `onMobDeath`); this tip has quest death → `TheWaywardAutomatonNM`. Fix: restack/keep-both preferring this quest `onMobDeath`, or land #290 first and drop stub from #249/#329, then recheck.
  2. **Content otherwise OK (for after conflict clear):** port-only from LSB ee1f794 Iruki/Dnegan/qm9/qm10/toad; CSIDs 774–781 / 289–290 / 14–15; items **17858**/**15602**/**4161**/**5570**; TextIDs **7600/7601**; toad **17101145**; qm9/qm10 **17101325/17101326** match `npc_list`. Existing No Strings Attached CSIDs **0x0103–0x010b** + finish (animator **17859**, job 18, attachments) preserved ahead of AF gates. Dnegan day-gate → `VanadielDayOfTheYear` (LSB `VanadielUniqueDay` unbound); Teatime progress var unified to Iruki spelling. tip-owned clean vs main + all other open heads; luac OK. `needs-local-test`.

HOLD remains in effect after this entry.

## 2026-12-30 (round 19t) — last before full HOLD

| Fork PR | Branch | Head SHA | Result |
|--------:|--------|----------|--------|
| #290 | `cursor/quests-wayward-teatime-c11b` | `d1bd010b7aa1c4158ed347b68e9d962f9c60fdbe` | **PASS** (recheck; was `9d8855120d`) |

### PASS notes

- **#290** `d1bd010b7a` (recheck; stacked on **#249**/up**#329** `87baa0b962`): prior tip-owned toad CONFLICT cleared. Unique `Caedarva_Toad.lua` keeps #249 `onMobSpawn` **MOD_REGAIN 100** + adds LSB quest `onMobDeath` → `TheWaywardAutomatonNM`. tip-owned merge-clean vs main + all open heads (incl. parent). Content from 19s still OK (Iruki No Strings preserved; CSIDs/items/TextIDs). luac OK.

Full HOLD after this entry — no further QA until Von says resume.
