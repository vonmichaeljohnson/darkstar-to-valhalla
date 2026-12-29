-----------------------------------
-- Area: Southern San d'Oria
-- NPC:  Amaura
-- Involved in Quest: The Medicine Woman, To Cure a Cough
-- WotG: Daughter of a Knight (LSB 10 / DSP 9)
-- @zone 230
-- !pos -85 -6 89
-- Events 935-941 from LSB ee1f794
-----------------------------------
package.loaded["scripts/zones/Southern_San_dOria/TextIDs"] = nil;
-----------------------------------

require("scripts/globals/settings");
require("scripts/globals/titles");
require("scripts/globals/keyitems");
require("scripts/globals/quests");
require("scripts/globals/missions");
require("scripts/globals/wotg");
require("scripts/globals/npc_util");
require("scripts/zones/Southern_San_dOria/TextIDs");

local CERNUNNOS_BULB = 2728;

-----------------------------------
-- onTrade Action
-----------------------------------

function onTrade(player,npc,trade)

    -- WotG Daughter of a Knight: trade Cernunnos Bulb (do not consume — LSB keeps the bulb)
    if (player:getCurrentMission(WOTG) == DAUGHTER_OF_A_KNIGHT and player:getVar("WotgStatus") == 1) then
        if (trade:hasItemQty(CERNUNNOS_BULB, 1) and trade:getItemCount() == 1) then
            player:startEvent(937, 0, 2);
            return;
        end
    end

    if (player:hasKeyItem(AMAURAS_FORMULA) == true) then
        if (trade:hasItemQty(920,1) == true and trade:hasItemQty(642,1) == true and trade:hasItemQty(846,1) == true and trade:getItemCount() == 3) then
            player:startEvent(0x027D);
        end
    end

end;

-----------------------------------
-- onTrigger Action
-----------------------------------

function onTrigger(player,npc)

    -- WotG Daughter of a Knight (additive; checked before nation quests)
    if (player:getCurrentMission(WOTG) == DAUGHTER_OF_A_KNIGHT) then
        local status = player:getVar("WotgStatus");
        if (status == 0) then
            player:startEvent(935, 0, 2);
            return;
        elseif (status == 1) then
            if (player:getVar("WotgOption") == 0) then
                player:startEvent(936);
                return;
            end
        elseif (status == 3) then
            player:startEvent(938); -- oncePerZone not available; event is harmless reminder
            return;
        elseif (status == 5) then
            player:startEvent(939, 0, 0, 0, 31, 0, 0, 1);
            return;
        elseif (status == 6) then
            if (player:needToZone() == false and player:getVar("WotgTimer") ~= VanadielDayOfTheYear()) then
                player:startEvent(941);
                return;
            elseif (player:getVar("WotgOption") == 0) then
                player:startEvent(940);
                return;
            end
        end
    end

    medicineWoman = player:getQuestStatus(SANDORIA,THE_MEDICINE_WOMAN);
    toCureaCough = player:getQuestStatus(SANDORIA,TO_CURE_A_COUGH);

    if (medicineWoman == QUEST_ACCEPTED) then
        amaurasFormulaKI = player:hasKeyItem(AMAURAS_FORMULA);
        coldMedicine = player:hasKeyItem(COLD_MEDICINE);

        if (amaurasFormulaKI == false and coldMedicine == false) then
            player:startEvent(0x027C);
        else
            player:startEvent(0x0282);
        end
    elseif (player:getVar("DiaryPage") == 3 or toCureaCough == QUEST_ACCEPTED) then
        if (player:hasKeyItem(THYME_MOSS) == false and player:hasKeyItem(COUGH_MEDICINE) == false) then
            player:startEvent(0x0285); -- need thyme moss for cough med
        elseif (player:hasKeyItem(THYME_MOSS) == true) then
            player:startEvent(0x0286); -- receive cough med for Nenne
        end
    else
        player:startEvent(0x0282);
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

    if (csid == 935) then
        player:setVar("WotgStatus", 1);
    elseif (csid == 936) then
        player:setVar("WotgOption", 1);
    elseif (csid == 937) then
        -- Do not tradeComplete — player keeps CERNUNNOS_BULB (LSB)
        player:setVar("WotgStatus", 2);
    elseif (csid == 939) then
        player:delKeyItem(CERNUNNOS_RESIN);
        player:setVar("WotgStatus", 6);
        player:setVar("WotgTimer", VanadielDayOfTheYear());
        player:setVar("WotgOption", 0);
        player:needToZone(true);
    elseif (csid == 940) then
        player:setVar("WotgOption", 1);
        player:needToZone(true);
    elseif (csid == 941) then
        npcUtil.giveKeyItem(player, BOTTLE_OF_TREANT_TONIC);
        player:completeMission(WOTG, DAUGHTER_OF_A_KNIGHT);
        player:addMission(WOTG, A_SPOONFUL_OF_SUGAR);
        wotgClearProgress(player);
    elseif (csid == 0x027C and option == 0) then
        player:addKeyItem(AMAURAS_FORMULA);
        player:messageSpecial(KEYITEM_OBTAINED,AMAURAS_FORMULA);
    elseif (csid == 0x027D) then
        player:tradeComplete();
        player:delKeyItem(AMAURAS_FORMULA);
        player:addKeyItem(COLD_MEDICINE);
        player:messageSpecial(KEYITEM_OBTAINED,COLD_MEDICINE);
    elseif (csid == 0x0285) then
        player:addQuest(SANDORIA,TO_CURE_A_COUGH);
    elseif (csid == 0x0286) then
        player:delKeyItem(THYME_MOSS);
        player:addKeyItem(COUGH_MEDICINE);
        player:messageSpecial(KEYITEM_OBTAINED,COUGH_MEDICINE);
    end

end;
