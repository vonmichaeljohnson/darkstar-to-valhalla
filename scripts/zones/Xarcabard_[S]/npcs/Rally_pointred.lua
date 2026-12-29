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
    -- WotG mission 30
    if (player:getCurrentMission(WOTG) == THE_BATTLE_OF_XARCABARD and player:getVar("Wotg30Status") == 1) then
        player:startEvent(18, 0, 5, 0, 0, 0, 0, 0, 1);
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
    -- WotG mission 30
    if (csid == 18 and player:getCurrentMission(WOTG) == THE_BATTLE_OF_XARCABARD) then
        player:completeMission(WOTG, THE_BATTLE_OF_XARCABARD);
        player:addMission(WOTG, PRELUDE_TO_A_STORM);
        player:setVar("Wotg30Status", 0);
    end
end;
