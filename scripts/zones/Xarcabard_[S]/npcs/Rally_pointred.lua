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
    -- WotG mission 39
    if (player:getCurrentMission(WOTG) == BY_THE_FADING_LIGHT) then
        player:startEvent(41, 137, 0, 0, 7);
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
    -- WotG mission 39
    if (csid == 41 and player:getCurrentMission(WOTG) == BY_THE_FADING_LIGHT) then
        player:completeMission(WOTG, BY_THE_FADING_LIGHT);
        player:addMission(WOTG, EDGE_OF_EXISTENCE);
    end
end;
