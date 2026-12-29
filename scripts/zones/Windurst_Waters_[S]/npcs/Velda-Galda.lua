-----------------------------------
--  Area: Windurst Waters (S)
--   NPC: Velda-Galda
--  Type: Mission NPC
-- @zone 94
-- !pos 138.631 -3.112 61.658
-- WotG: Affairs of State (LSB 12 / DSP 11)
-- Events 178/179/180 from LSB ee1f794
-----------------------------------
package.loaded["scripts/zones/Windurst_Waters_[S]/TextIDs"] = nil;
-----------------------------------
require("scripts/globals/missions");
require("scripts/globals/keyitems");
require("scripts/globals/settings");
require("scripts/globals/wotg");
require("scripts/globals/npc_util");

-----------------------------------
-- onTrade Action
-----------------------------------

function onTrade(player,npc,trade)
end;

-----------------------------------
-- onTrigger Action
-----------------------------------

function onTrigger(player,npc)
    local wotgMission = player:getCurrentMission(WOTG);
    local wotgStatus = player:getVar("WotgStatus");

    if (wotgMission == AFFAIRS_OF_STATE) then
        if (wotgStatus == 0) then
            player:startEvent(178, 3, 2);
            return;
        elseif (wotgStatus == 1) then
            if (player:getVar("WotgOption") == 1) then
                -- Spoke Windurst first — reminder
                player:startEvent(180, 94, 7);
            else
                -- Spoke Bastok first — complete
                player:startEvent(179, player:getCampaignAllegiance(), 0, 1);
            end
            return;
        end
    elseif (wotgMission == BORNE_BY_THE_WIND) then
        player:startEvent(180, 94, 3);
        return;
    end

    player:startEvent(0x00b1);
end;

-----------------------------------
-- onEventUpdate
-----------------------------------

function onEventUpdate(player,csid,option)
    -- printf("CSID: %u",csid);
    -- printf("RESULT: %u",option);
end;

-----------------------------------
-- onEventFinish
-----------------------------------

function onEventFinish(player,csid,option)
    -- printf("CSID: %u",csid);
    -- printf("RESULT: %u",option);
    if (csid == 178) then
        player:setVar("WotgOption", 1); -- WindurstFirst
        player:setVar("WotgStatus", 1);
    elseif (csid == 179) then
        npcUtil.giveKeyItem(player, COUNT_BORELS_LETTER);
        player:completeMission(WOTG, AFFAIRS_OF_STATE);
        player:addMission(WOTG, BORNE_BY_THE_WIND);
        wotgClearProgress(player);
    end
end;
