-----------------------------------
-- Area: Southern SandOria [S]
-- NPC: Raustigne
-- @zone 80
-- !pos 4 -2 44
-- Quests + WotG: Dancers in Distress, A Spoonful of Sugar
-- Event IDs from LSB ee1f794
-----------------------------------
package.loaded["scripts/zones/Southern_San_dOria_[S]/TextIDs"] = nil;
require("scripts/zones/Southern_San_dOria_[S]/TextIDs");
require("scripts/globals/quests");
require("scripts/globals/missions");
require("scripts/globals/settings");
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
    local wotgStatus = player:getVar("WotgStatus");

    -- LSB 09 / DSP 8: Dancers in Distress — talk to Raustigne (status 0)
    if (wotgMission == DANCERS_IN_DISTRESS and wotgStatus == 0) then
        player:startEvent(86, player:getCampaignAllegiance(), 10, 1, 1, 3, 4, 8, 3);

    -- LSB 11 / DSP 10: A Spoonful of Sugar
    elseif (wotgMission == A_SPOONFUL_OF_SUGAR) then
        player:startEvent(87, player:getCampaignAllegiance(), 7, 0, 0, 0, 0, 3, 4095);

    elseif (player:getQuestStatus(CRYSTAL_WAR, CLAWS_OF_THE_GRIFFON) == QUEST_COMPLETED and player:getVar("BoyAndTheBeast") == 0) then
        if (wotgMission == CAIT_SITH or player:hasCompletedMission(WOTG, CAIT_SITH)) then
            player:startEvent(0x0037);
        end
    else
        player:startEvent(0x0025E);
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
    if (csid == 86) then
        player:setVar("WotgStatus", 1);
    elseif (csid == 87) then
        player:completeMission(WOTG, A_SPOONFUL_OF_SUGAR);
        player:addMission(WOTG, AFFAIRS_OF_STATE);
        wotgClearProgress(player);
    elseif (csid == 0x0037) then
        player:setVar("BoyAndTheBeast",1);
    end
end;
