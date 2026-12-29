-----------------------------------
--  Area: Abyssea - Grauberg
--  NPC:  Harvesting Point
-----------------------------------
package.loaded["scripts/zones/Abyssea-Grauberg/TextIDs"] = nil;
-------------------------------------

require("scripts/globals/harvesting");
require("scripts/zones/Abyssea-Grauberg/TextIDs");

-----------------------------------
-- onTrade
-----------------------------------

function onTrade(player,npc,trade)
    -- CSID 201 from LSB ee1f794 Abyssea-Grauberg Harvesting_Point
    startHarvesting(player,player:getZoneID(),npc,trade,201);
end;

-----------------------------------
-- onTrigger
-----------------------------------

function onTrigger(player,npc)
    -- TODO(ID needs Claude lookup): HARVESTING_IS_POSSIBLE_HERE for Abyssea-Grauberg
    if (HARVESTING_IS_POSSIBLE_HERE ~= nil) then
        player:messageSpecial(HARVESTING_IS_POSSIBLE_HERE,1020);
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
end;
