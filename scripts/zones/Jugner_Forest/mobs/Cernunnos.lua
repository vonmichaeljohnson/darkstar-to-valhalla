-----------------------------------
-- Area: Jugner Forest
-- Mob: Cernunnos
-- WotG: Daughter of a Knight (LSB 10 / DSP 9)
-- Mob id 17203677 from sql/mob_spawn_points.sql
-----------------------------------

require("scripts/globals/missions");

-----------------------------------
-- onMobDeath
-----------------------------------

function onMobDeath(mob, player, isKiller)
    if (player:getCurrentMission(WOTG) == DAUGHTER_OF_A_KNIGHT and player:getVar("WotgStatus") == 4) then
        player:setVar("cernunnosDefeated", 1);
    end
end;
