-----------------------------------
-- Area: Jugner Forest
-- NPC: Humus-rich Earth
-- !pos -510.535 7.568 289.283 104
-- WotG: Daughter of a Knight (LSB 10 / DSP 9)
-- NPC id 17203889 from sql/npc_list.sql
-- Mob Cernunnos 17203677 from sql/mob_spawn_points.sql
-- Events 33/34 from LSB ee1f794
-----------------------------------
package.loaded["scripts/zones/Jugner_Forest/TextIDs"] = nil;
-----------------------------------
require("scripts/zones/Jugner_Forest/TextIDs");
require("scripts/globals/missions");
require("scripts/globals/keyitems");
require("scripts/globals/settings");
require("scripts/globals/wotg");
require("scripts/globals/npc_util");

local CERNUNNOS_MOB = 17203677;

-----------------------------------
-- onTrade Action
-----------------------------------

function onTrade(player,npc,trade)
end;

-----------------------------------
-- onTrigger Action
-----------------------------------

function onTrigger(player,npc)
    if (player:getCurrentMission(WOTG) ~= DAUGHTER_OF_A_KNIGHT) then
        return;
    end

    local status = player:getVar("WotgStatus");

    if (status == 3) then
        player:startEvent(33, 104, 0, 0, 53);
    elseif (status == 4) then
        if (player:getVar("cernunnosDefeated") == 1) then
            player:startEvent(34, 104, 300, 200, 100, 0, 1648, 0, 0);
        else
            local mob = GetMobByID(CERNUNNOS_MOB);
            if (mob ~= nil and mob:isSpawned() == false) then
                SpawnMob(CERNUNNOS_MOB):updateClaim(player);
            end
            -- DRAWN_UNWANTED_ATTENTION / SENSE_UNUSUAL_PRESENCE TextIDs not verified in DSP
        end
    elseif (status == 5) then
        -- DELIVER_TO_AMAURE TextID not verified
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
    if (csid == 33) then
        player:setVar("WotgStatus", 4);
    elseif (csid == 34) then
        npcUtil.giveKeyItem(player, CERNUNNOS_RESIN);
        player:setVar("cernunnosDefeated", 0);
        player:setVar("WotgStatus", 5);
    end
end;
