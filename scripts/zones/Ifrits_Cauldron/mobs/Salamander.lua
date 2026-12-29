-----------------------------------
-- Area: Ifrits Cauldron
--   NM: Salamander
-- Ported from LSB ee1f794 scripts/zones/Ifrits_Cauldron/mobs/Salamander.lua
-- Immunities: DB-only in DSP; slice SQL only fills immunity/cmbDmgMult when still 0/default.
-- Skipped: xi.hunts, addImmunity Lua, setMobPet, spell/skill-choose tables, unsupported RES_RANK mods
-----------------------------------
require("scripts/globals/status");

-----------------------------------
-- onMobInitialize
-----------------------------------

function onMobInitialize(mob)
    mob:setMobMod(MOBMOD_IDLE_DESPAWN, 180);
    -- LSB immunities: SILENCE, PETRIFY, TERROR, LIGHT_SLEEP, DARK_SLEEP
    -- No DSP IMMUNITY bit for: PETRIFY, TERROR
    -- SQL immunity fill only if pool currently 0 (desired mask 17)
end;

-----------------------------------
-- onMobSpawn
-----------------------------------

function onMobSpawn(mob)
    mob:setMod(MOD_STORETP, 150);
end;

-----------------------------------
-- onMobDeath
-----------------------------------

function onMobDeath(mob, player, isKiller)
    -- LSB: xi.hunts.checkHunt — no hunts module; skipped.
end;
