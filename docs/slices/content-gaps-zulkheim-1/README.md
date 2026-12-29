# content-gaps-zulkheim-1

Additive gaps vs LandSandBoat `ee1f794` for region **zulkheim**.

## Counts
- mob_pools: 0
- mob_groups: 8
- mob_spawn_points: 17
- npc_list: 28
- mob scripts (stubs): 9
- skipped (see SKIPPED.md): 546

## ID sources
- Mob/NPC ids, positions, levels, HP: LSB `data/zones/*/mobs.yaml` + `npcs.yaml` at ee1f794
- Pool binary look / combat columns: LSB pre-YAML `sql/mob_pools.sql` (same entities), family remapped via YAML `species` → DSP `mob_family_system`
- NPC look/flags: LSB pre-YAML `sql/npc_list.sql`, position overlaid from ee1f794 YAML
- drop rates enum: `data/enums/drop_rate.yaml` (no droplists in this slice unless noted)

## Import
```bash
mysql dspdb < sql/slices/content-gaps-zulkheim-1/01_mob_pools.sql
mysql dspdb < sql/slices/content-gaps-zulkheim-1/02_mob_groups.sql
mysql dspdb < sql/slices/content-gaps-zulkheim-1/03_mob_spawn_points.sql
mysql dspdb < sql/slices/content-gaps-zulkheim-1/04_npc_list.sql
```

## In-game tests
- Zone into each listed zone; confirm new NMs/NPCs appear at YAML coords (`!checknav`).
- Quest/mission NMs: verify spawn hooks once mission helpers land.
- HELM points: confirm gathering menu opens.

## Actual INSERT counts after filtering
- pools=0 groups=8 spawns=17 npcs=28

