-----------------------------------
-- Area: Jugner Forest [S]
-- NPC: Humus-rich Earth
-- !pos -510.535 7.568 289.283 82
-- WotG: Daughter of a Knight (LSB 10 / DSP 9)
-- NPC id 17114013 from sql/npc_list.sql; item 2728 Cernunnos Bulb from item_basic
-----------------------------------
package.loaded["scripts/zones/Jugner_Forest_[S]/TextIDs"] = nil;
-----------------------------------
require("scripts/zones/Jugner_Forest_[S]/TextIDs");
require("scripts/globals/missions");
require("scripts/globals/settings");
require("scripts/globals/wotg");

local CERNUNNOS_BULB = 2728;

-----------------------------------
-- onTrade Action
-----------------------------------

function onTrade(player,npc,trade)
    if (player:getCurrentMission(WOTG) == DAUGHTER_OF_A_KNIGHT and player:getVar("WotgStatus") == 2) then
        if (trade:hasItemQty(CERNUNNOS_BULB, 1) and trade:getItemCount() == 1) then
            player:tradeComplete();
            player:setVar("WotgStatus", 3);
            -- LSB messageSpecial YOU_PLANT_ITEM — TextID not verified in DSP TextIDs; skipped
        end
    end
end;

-----------------------------------
-- onTrigger Action
-----------------------------------

function onTrigger(player,npc)
    if (player:getCurrentMission(WOTG) ~= DAUGHTER_OF_A_KNIGHT) then
        return;
    end
    local status = player:getVar("WotgStatus");
    if (status == 2) then
        -- IDEAL_PLACE_TO_PLANT_ITEM — TextID not verified; no-op flavor
    elseif (status == 3) then
        -- ITEM_IS_PLANTED_HERE — TextID not verified; no-op flavor
    end
end;

-----------------------------------
-- onEventUpdate / onEventFinish
-----------------------------------

function onEventUpdate(player,csid,option)
end;

function onEventFinish(player,csid,option)
end;
