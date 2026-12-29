-----------------------------------
-- Area: Arrapago Reef
--  Mob: Ornery Orobon
-----------------------------------

require("scripts/mixins/families/orobon")

-----------------------------------
-- onCriticalHit
-----------------------------------
function onCriticalHit(mob)
    OrobonMix.onCriticalHit(mob)
end

-----------------------------------
-- onMobDeath
-----------------------------------
function onMobDeath(mob, player, isKiller)
end
