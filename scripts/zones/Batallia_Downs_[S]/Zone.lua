-----------------------------------
--
-- Zone: Batallia_Downs_[S] (84)
--
-----------------------------------
package.loaded["scripts/zones/Batallia_Downs_[S]/TextIDs"] = nil;
-----------------------------------

require("scripts/globals/settings");
require("scripts/zones/Batallia_Downs_[S]/TextIDs");
require("scripts/globals/voidwalker");
require("scripts/globals/missions");
require("scripts/globals/titles");
require("scripts/globals/wotg");
require("scripts/globals/npc_util");

local JEUNOAN_FLAG = 184;

-----------------------------------
-- onInitialize
-----------------------------------

function onInitialize(zone)
    voidwalker.zoneOnInit(zone);
end;

-----------------------------------
-- onZoneIn
-----------------------------------

function onZoneIn(player,prevZone)
    local cs = -1;
    if ((player:getXPos() == 0) and (player:getYPos() == 0) and (player:getZPos() == 0)) then
        player:setPos(-500.451,-39.71,504.894,39);
    end

    -- WotG A Nation on the Brink — post-instance CS chain (LSB ee1f794)
    if (player:getCurrentMission(WOTG) == A_NATION_ON_THE_BRINK) then
        local status = player:getVar("WotgStatus");
        if (status == 2) then
            cs = 4;
        elseif (status == 3) then
            cs = 20;
        elseif (status == 4) then
            cs = 21;
        elseif (status == 5) then
            cs = 22;
        end
    end

    return cs;
end;

-----------------------------------
-- onRegionEnter
-----------------------------------

function onRegionEnter(player,region)
end;

-----------------------------------
-- onEventUpdate
-----------------------------------

function onEventUpdate(player,csid,option)
    --printf("CSID: %u",csid);
    --printf("RESULT: %u",option);
    if (csid == 4 and option == 1) then
        player:updateEvent(player:getCampaignAllegiance(), 0, 1756, 0, 0, 0, 0, 0);
    end
end;

-----------------------------------
-- onEventFinish
-----------------------------------

function onEventFinish(player,csid,option)
    --printf("CSID: %u",csid);
    --printf("RESULT: %u",option);
    if (csid == 4) then
        player:setVar("WotgStatus", 3);
        player:setPos(399.999, 8.3, -269.999, 159);
    elseif (csid == 20) then
        player:setVar("WotgStatus", 4);
        player:setPos(399.999, 8.3, -269.999, 159);
    elseif (csid == 21) then
        player:setVar("WotgStatus", 5);
        player:setPos(399.999, 8.3, -269.999, 159);
    elseif (csid == 22) then
        player:addTitle(BATTLE_OF_JEUNO_VETERAN);
        player:completeMission(WOTG, A_NATION_ON_THE_BRINK);
        player:addMission(WOTG, CROSSROADS_OF_TIME);
        if (npcUtil.giveItem(player, JEUNOAN_FLAG) == false) then
            player:setVar("WotgOption", 1); -- Unclaimed flag
        else
            wotgClearProgress(player);
        end
        -- If unclaimed, leave WotgOption=1 for qm reclaim (not yet ported; note in report)
        if (player:getVar("WotgOption") == 1) then
            player:setVar("WotgStatus", 0);
        end
    end
end;
