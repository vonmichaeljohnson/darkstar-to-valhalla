-----------------------------------
--  Area: Abyssea - Tahrongi
--  NPC:  Excavation Point
-----------------------------------
package.loaded["scripts/zones/Abyssea-Tahrongi/TextIDs"] = nil;
-------------------------------------

require("scripts/globals/excavation");
require("scripts/zones/Abyssea-Tahrongi/TextIDs");

-----------------------------------
-- onTrade
-----------------------------------

function onTrade(player,npc,trade)
    -- CSID 510 from LSB ee1f794 Abyssea-Tahrongi Excavation_Point
    startExcavation(player,player:getZoneID(),npc,trade,510);
end;

-----------------------------------
-- onTrigger
-----------------------------------

function onTrigger(player,npc)
    -- TODO(ID needs Claude lookup): MINING_IS_POSSIBLE_HERE for Abyssea-Tahrongi
    if (MINING_IS_POSSIBLE_HERE ~= nil) then
        player:messageSpecial(MINING_IS_POSSIBLE_HERE,605);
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
