-----------------------------------
-- Area: Windurst Waters [S]
-- NPC:  Hampu-Kampu
-- Starts and Finishes Quest: Say It with a Handbag
-- Ported from LSB ee1f794
-- !pos -115.597 -1.000 -158.703 94
-----------------------------------
package.loaded["scripts/zones/Windurst_Waters_[S]/TextIDs"] = nil;
-----------------------------------
require("scripts/zones/Windurst_Waters_[S]/TextIDs");
require("scripts/globals/quests");
require("scripts/globals/keyitems");
require("scripts/globals/npc_util");

local TRAINEES_NEEDLE = 19110; -- sql/item_basic.sql

-----------------------------------
-- onTrade Action
-----------------------------------

function onTrade(player,npc,trade)
end;

-----------------------------------
-- onTrigger Action
-----------------------------------

function onTrigger(player,npc)
    -- SAY_IT_WITH_A_HANDBAG = 41
    -- TORN_PATCHES_OF_LEATHER = 1052
    -- REPAIRED_HANDBAG = 1053
    local sayItWithAHandbag = player:getQuestStatus(CRYSTAL_WAR, SAY_IT_WITH_A_HANDBAG);
    local sayItWithAHandbagCS = player:getVar("sayItWithAHandbagCS");

    if (sayItWithAHandbag == QUEST_COMPLETED) then
        player:startEvent(175);
    elseif (player:hasKeyItem(REPAIRED_HANDBAG) and sayItWithAHandbagCS == 4) then
        player:startEvent(174);
    elseif (player:hasKeyItem(TORN_PATCHES_OF_LEATHER) or sayItWithAHandbagCS == 3) then
        player:startEvent(173);
    elseif (sayItWithAHandbag == QUEST_ACCEPTED and sayItWithAHandbagCS == 1) then
        player:startEvent(172);
    elseif (sayItWithAHandbag == QUEST_ACCEPTED) then
        player:startEvent(170);
    elseif (sayItWithAHandbag == QUEST_AVAILABLE) then
        player:startEvent(169);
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
    if (csid == 174) then
        -- LSB completeQuest takes KI regardless of yes/no option
        if (npcUtil.giveItem(player, TRAINEES_NEEDLE)) then
            player:delKeyItem(REPAIRED_HANDBAG);
            player:completeQuest(CRYSTAL_WAR, SAY_IT_WITH_A_HANDBAG);
            player:setVar("sayItWithAHandbagCS", 0);
            player:setVar("sayItWithAHandbagBonusCS", 1);
        end
    elseif (csid == 172) then
        npcUtil.giveKeyItem(player, TORN_PATCHES_OF_LEATHER);
    elseif (csid == 169) then
        player:addQuest(CRYSTAL_WAR, SAY_IT_WITH_A_HANDBAG);
    end
end;
