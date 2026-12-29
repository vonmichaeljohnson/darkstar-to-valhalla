-----------------------------------
-- Area: Sauromugue Champaign [S]
--  NPC: Bulwark Gate
-- !pos -445 0 342
-- Quest NPC
-----------------------------------
package.loaded["scripts/zones/Sauromugue_Champaign_[S]/TextIDs"] = nil;
-----------------------------------

require("scripts/globals/campaign");
require("scripts/zones/Sauromugue_Champaign_[S]/TextIDs");
require("scripts/globals/titles");
require("scripts/globals/quests");
require("scripts/globals/settings");

require("scripts/globals/keyitems");
require("scripts/globals/missions");

-----------------------------------
-- onTrade Action
-----------------------------------

function onTrade(player,npc,trade)
    if (player:getQuestStatus(CRYSTAL_WAR, KNOT_QUITE_THERE) == QUEST_ACCEPTED and player:getVar("KnotQuiteThere") == 1) then
        if (trade:hasItemQty(2562,1) == true and trade:getGil() == 0 and trade:getItemCount() == 1) then
            player:startEvent(0x006A);
        end
    end
end;

-----------------------------------
-- onTrigger Action
-----------------------------------

function onTrigger(player,npc)
    -- WotG mission 53
    if (player:getCurrentMission(WOTG) == A_TOKEN_OF_TROTH and (player:getQuestStatus(CRYSTAL_WAR, KNOT_QUITE_THERE) ~= QUEST_ACCEPTED or player:getVar("KnotQuiteThere") ~= 0)) then
        if (player:getEquipID(0) ~= 0 or player:getEquipID(1) ~= 0) then -- main / sub weapon slots
            player:startEvent(117, 0, 23, 1756, 0, 0, 0, 1, 1);
        elseif (player:getVar("Wotg53Status") == 0) then
            player:startEvent(115, 98, 5, 1756, 0, 0, 1, 0);
        else
            player:startEvent(116, 98, 5, 1756, 0, 0, 0, 1, 0);
        end
        return;
    end

    if (player:getQuestStatus(CRYSTAL_WAR, KNOT_QUITE_THERE) == QUEST_ACCEPTED) then
        if (player:getVar("KnotQuiteThere") == 0) then
            player:startEvent(0x0069);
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
-- onEventFinish Action
-----------------------------------

function onEventFinish(player,csid,option)
    -- WotG mission 53
    if (csid == 115 and player:getCurrentMission(WOTG) == A_TOKEN_OF_TROTH) then
        player:setVar("Wotg53Status", 1);
    end
    -- WotG mission 53
    if (csid == 116 and player:getCurrentMission(WOTG) == A_TOKEN_OF_TROTH) then
        player:completeMission(WOTG, A_TOKEN_OF_TROTH);
        player:addMission(WOTG, LEST_WE_FORGET);
        player:setVar("Wotg53Status", 0);
        player:delKeyItem(WEDDING_INVITATION);
        -- Reward pending for Lest We Forget
        player:setVar("Wotg54Status", 1);
    end

    -- printf("CSID:",csid);
    -- printf("RESULT:",option);
    if (csid == 0x0069) then
        player:setVar("KnotQuiteThere",1);
    elseif (csid == 0x006A) then
        player:tradeComplete();
        player:setVar("KnotQuiteThere",2);
    end
end;