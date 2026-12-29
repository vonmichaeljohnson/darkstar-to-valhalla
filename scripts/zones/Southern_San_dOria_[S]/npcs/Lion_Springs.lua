-----------------------------------
-- Area: Southern SandOria [S]
-- NPC: Door:Lion Springs
-- @zone 80
-- !pos 96 0 106
-- WotG: Queen of the Dance, In the Name of the Father, Dancers in Distress (flavor)
-- Event IDs from LSB ee1f794 (68/70 match existing Queen of the Dance)
-----------------------------------
package.loaded["scripts/zones/Southern_San_dOria_[S]/TextIDs"] = nil;
-----------------------------------
require("scripts/globals/quests");
require("scripts/globals/missions");
require("scripts/globals/settings");
require("scripts/globals/keyitems");
require("scripts/globals/wotg");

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

    -- LSB 08 / DSP 7: In the Name of the Father
    if (wotgMission == IN_THE_NAME_OF_THE_FATHER and wotgMeetsMission8Reqs(player)) then
        -- Observed args from LSB: allegiance, 13, 0, 1, 3, 4, 8, 3
        player:startEvent(85, player:getCampaignAllegiance(), 13, 0, 1, 3, 4, 8, 3);

    -- Existing: The Queen of the Dance
    elseif (wotgMission == THE_QUEEN_OF_THE_DANCE) then
        if (player:getVar("QueenOfTheDance") == 0) then
            player:startEvent(0x0044);
        elseif (player:getVar("QueenOfTheDance") == 2) then
            player:startEvent(0x0046);
        end
    end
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
    if (csid == 85) then
        player:completeMission(WOTG, IN_THE_NAME_OF_THE_FATHER);
        player:addMission(WOTG, DANCERS_IN_DISTRESS);
        wotgClearProgress(player);
    elseif (csid == 0x0044) then
        player:setVar("QueenOfTheDance",1);
    elseif (csid == 0x0046) then
        player:startEvent(0x0098);
    elseif (csid == 0x0098) then
        player:startEvent(0x0099);
    elseif (csid == 0x0099) then
        player:completeMission(WOTG, THE_QUEEN_OF_THE_DANCE);
        player:addMission(WOTG, WHILE_THE_CAT_IS_AWAY);
        player:delKeyItem(MAYAKOV_SHOW_TICKET);
        player:setVar("QueenOfTheDance",0);
    end
end;
