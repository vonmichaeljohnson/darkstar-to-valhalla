-----------------------------------
-- Area: Bastok Markets [S]
-- NPC: Radford
-- !pos -205.303 -8.000 26.874 87
-- WotG: Affairs of State (LSB 12 / DSP 11)
-- NPC id 17134242 from sql/npc_list.sql
-- Events 175/176/177 from LSB ee1f794
-----------------------------------
package.loaded["scripts/zones/Bastok_Markets_[S]/TextIDs"] = nil;
-----------------------------------
require("scripts/zones/Bastok_Markets_[S]/TextIDs");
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
            player:startEvent(175, 2, 27, 0, 0, 0, 0, 1, 4095);
            return;
        elseif (wotgStatus == 1) then
            if (player:getVar("WotgOption") == 0) then
                -- Spoke Bastok first — reminder
                player:startEvent(177, 87, 55, 0, 0, 0, 0, 1, 4095);
            else
                -- Spoke Windurst first — complete
                player:startEvent(176, 3, 75, 1, 0, 0, 0, 4095, 0);
            end
            return;
        end
    elseif (wotgMission == BORNE_BY_THE_WIND) then
        player:startEvent(177, 87, 23);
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
    if (csid == 175) then
        -- Bastok first: WotgOption stays 0
        player:setVar("WotgStatus", 1);
    elseif (csid == 176) then
        npcUtil.giveKeyItem(player, COUNT_BORELS_LETTER);
        player:completeMission(WOTG, AFFAIRS_OF_STATE);
        player:addMission(WOTG, BORNE_BY_THE_WIND);
        wotgClearProgress(player);
    end
end;
