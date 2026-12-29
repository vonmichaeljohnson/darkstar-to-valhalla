-----------------------------------
-- Area: Caedarva Mire
--  Mob: Khimaira
-----------------------------------

require("scripts/globals/titles");
require("scripts/mixins/families/khimaira");

-----------------------------------
-- onCriticalHit
-----------------------------------
function onCriticalHit(mob)
    KhimairaMix.onCriticalHit(mob)
end

-----------------------------------
-- onMobSpawn Action
-----------------------------------

function onMobSpawn(mob)
end;

-----------------------------------
-- onMobDeath
-----------------------------------

function onMobDeath(mob, player, isKiller)
    player:addTitle(KHIMAIRA_CARVER);
end;