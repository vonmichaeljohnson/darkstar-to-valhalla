-----------------------------------
--  Area: Abyssea - Misareaux
--  NPC:  Logging Point
-----------------------------------
package.loaded["scripts/zones/Abyssea-Misareaux/TextIDs"] = nil;
-------------------------------------

require("scripts/globals/logging");
require("scripts/zones/Abyssea-Misareaux/TextIDs");

-----------------------------------
-- onTrade
-----------------------------------

function onTrade(player,npc,trade)
    -- CSID 202 from LSB ee1f794 Abyssea-Misareaux Logging_Point
    startLogging(player,player:getZoneID(),npc,trade,202);
end;

-----------------------------------
-- onTrigger
-----------------------------------

function onTrigger(player,npc)
    -- TODO(ID needs Claude lookup): LOGGING_IS_POSSIBLE_HERE for Abyssea-Misareaux
    if (LOGGING_IS_POSSIBLE_HERE ~= nil) then
        player:messageSpecial(LOGGING_IS_POSSIBLE_HERE,1021);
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
