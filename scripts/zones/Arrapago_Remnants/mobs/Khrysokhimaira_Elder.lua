-----------------------------------
-- Area: Arrapago Remnants
--  Mob: Khrysokhimaira Elder
-----------------------------------
-- 2026-09-04: real fix -- this file was missing entirely (real SQL row, no script -- "undefined
-- procedure" errors on death). Wired to the real temp-chest drop mechanic (scripts/globals/
-- salvage.lua's spawnTempChest), same as this zone's other real trash mobs.
-----------------------------------
require("scripts/globals/salvage")
require("scripts/mixins/families/khimaira")
-----------------------------------
function onCriticalHit(mob)
    KhimairaMix.onCriticalHit(mob)
end

function onMobDeath(mob, player, isKiller)
    salvageUtil.spawnTempChest(mob)
end

