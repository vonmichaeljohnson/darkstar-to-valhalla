-----------------------------------
--  Area: Abyssea - La Theine
--  NPC:  Logging Point
-----------------------------------
package.loaded["scripts/zones/Abyssea-La_Theine/TextIDs"] = nil;
-------------------------------------

require("scripts/globals/logging");
require("scripts/zones/Abyssea-La_Theine/TextIDs");

-----------------------------------
-- onTrade
-----------------------------------

function onTrade(player,npc,trade)
    -- CSID 900 from LSB ee1f794 Abyssea-La_Theine Logging_Point
    startLogging(player,player:getZoneID(),npc,trade,900);
end;

-----------------------------------
-- onTrigger
-----------------------------------

function onTrigger(player,npc)
    -- TODO(ID needs Claude lookup): LOGGING_IS_POSSIBLE_HERE for Abyssea-La_Theine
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
