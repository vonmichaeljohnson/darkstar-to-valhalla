-----------------------------------
-- Area: Jugner Forest [S]
-- NPC: Elegant Footprints
-- !pos 46.387 0.117 318.210 82
-- WotG: Dancers in Distress (LSB 09 / DSP 8)
-- NPC id 17114012 from sql/npc_list.sql; events 2/3 from LSB ee1f794
-----------------------------------
package.loaded["scripts/zones/Jugner_Forest_[S]/TextIDs"] = nil;
-----------------------------------
require("scripts/zones/Jugner_Forest_[S]/TextIDs");
require("scripts/globals/missions");
require("scripts/globals/settings");
require("scripts/globals/wotg");

-- Item IDs from sql/item_basic.sql / LSB enum @ ee1f794
local LYNX_MEAT_ID = 5667;
local GOLD_BEASTCOIN_ID = 748;
local NYUMOMO_DOLL_ID = 1706;

local quizItems =
{
    LYNX_MEAT_ID,
    GOLD_BEASTCOIN_ID,
    NYUMOMO_DOLL_ID,
};

-----------------------------------
-- onTrade Action
-----------------------------------

function onTrade(player,npc,trade)
    if (player:getCurrentMission(WOTG) == DANCERS_IN_DISTRESS and player:getVar("WotgStatus") == 2) then
        -- LSB setMustZone after quiz; player must zone before trading bait
        if (player:needToZone()) then
            return;
        end
        local chosenItemIndex = player:getVar("WotgOption");
        local needed = quizItems[chosenItemIndex];
        if (needed ~= nil and trade:hasItemQty(needed, 1) and trade:getItemCount() == 1) then
            player:startEvent(3, 0, 0, 0, 0, 0, 0, 0, chosenItemIndex);
        end
    end
end;

-----------------------------------
-- onTrigger Action
-----------------------------------

function onTrigger(player,npc)
    if (player:getCurrentMission(WOTG) ~= DANCERS_IN_DISTRESS) then
        return;
    end

    local wotgStatus = player:getVar("WotgStatus");

    if (wotgStatus == 1) then
        player:startEvent(2);
    elseif (wotgStatus == 2) then
        -- Reminder for required bait item (TextID LILISETTE_IS_PREPARING not in DSP TextIDs; skip message)
        -- Option already stored in WotgOption
    end
end;

-----------------------------------
-- onEventUpdate
-----------------------------------

function onEventUpdate(player,csid,option)
    -- Quiz options 1..18 sequential; 19 ends quiz (LSB ee1f794)
    if (csid == 2 and option == 19) then
        local randomChoice = math.random(1, 3);
        player:setVar("WotgOption", randomChoice);
        player:updateEvent(0, 0, 0, 0, 0, 0, 0, randomChoice);
    end
end;

-----------------------------------
-- onEventFinish
-----------------------------------

function onEventFinish(player,csid,option)
    if (csid == 2) then
        player:setVar("WotgStatus", 2);
        player:needToZone(true);
    elseif (csid == 3) then
        player:tradeComplete();
        player:completeMission(WOTG, DANCERS_IN_DISTRESS);
        player:addMission(WOTG, DAUGHTER_OF_A_KNIGHT);
        wotgClearProgress(player);
    end
end;
