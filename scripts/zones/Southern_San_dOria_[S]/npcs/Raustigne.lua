-----------------------------------
-- Area: Southern SandOria [S]
-- NPC: Raustigne
-- @zone 80
-- !pos 4 -2 44
-----------------------------------
package.loaded["scripts/zones/Southern_San_dOria_[S]/TextIDs"] = nil;
require("scripts/zones/Southern_San_dOria_[S]/TextIDs");
require("scripts/globals/quests");
require("scripts/globals/settings");


require("scripts/globals/missions");

-----------------------------------
-- onTrade Action
-----------------------------------

function onTrade(player,npc,trade)
end;

-----------------------------------
-- onTrigger Action
-----------------------------------

function onTrigger(player,npc)
    -- WotG mission 20
    if (player:getCurrentMission(WOTG) == ON_THIN_ICE and (player:getQuestStatus(CRYSTAL_WAR, CLAWS_OF_THE_GRIFFON) ~= QUEST_COMPLETED or player:getVar("BoyAndTheBeast") ~= 0)) then
        player:startEvent(147, player:getCampaignAllegiance(), 16, 1);
        return;
    end


    if (player:getQuestStatus(CRYSTAL_WAR, CLAWS_OF_THE_GRIFFON) == QUEST_COMPLETED and player:getVar("BoyAndTheBeast") == 0) then
        if (player:getCurrentMission(WOTG) == CAIT_SITH or player:hasCompletedMission(WOTG, CAIT_SITH)) then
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
    -- WotG mission 20
    if (csid == 147 and player:getCurrentMission(WOTG) == ON_THIN_ICE) then
        player:completeMission(WOTG, ON_THIN_ICE);
        player:addMission(WOTG, PROOF_OF_VALOR);
    end

    -- printf("CSID: %u",csid);
    -- printf("RESULT: %u",option);
    if (csid == 0x0037) then
        player:setVar("BoyAndTheBeast",1);
    end
end;