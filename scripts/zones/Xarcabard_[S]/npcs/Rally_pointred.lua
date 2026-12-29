-----------------------------------
-- Area: Xarcabard [S]
-- NPC: Rally Point: Red (17339218)
-- Ported from LandSandBoat ee1f794
-----------------------------------
require("scripts/globals/missions");

-----------------------------------
-- onTrade
-----------------------------------

function onTrade(player,npc,trade)
end;

-----------------------------------
-- onTrigger
-----------------------------------

function onTrigger(player,npc)
    -- WotG mission 34
    if (player:getCurrentMission(WOTG) == THE_HUNTER_ENSNARED) then
        player:startEvent(24, 137, 23, 1756, 0, 65863679, 8553890, 4095, 0);
        return;
    end
end;

-----------------------------------
-- onEventUpdate
-----------------------------------

function onEventUpdate(player,csid,option)
end;

-----------------------------------
-- onEventFinish
-----------------------------------

function onEventFinish(player,csid,option)
    -- WotG mission 34
    if (csid == 24 and player:getCurrentMission(WOTG) == THE_HUNTER_ENSNARED) then
        player:completeMission(WOTG, THE_HUNTER_ENSNARED);
        player:addMission(WOTG, FLIGHT_OF_THE_LION);
    end
end;
