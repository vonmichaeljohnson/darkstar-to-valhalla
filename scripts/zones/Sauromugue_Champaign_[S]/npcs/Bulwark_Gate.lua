-----------------------------------
-- Area: Sauromugue Champaign [S]
--  NPC: Bulwark Gate
-- !pos -445 0 342
-- Quest NPC + WotG: Borne by the Wind, A Nation on the Brink
-- Events 5/6 from LSB ee1f794; 0x69/0x6A existing Knot Quite There
-----------------------------------
package.loaded["scripts/zones/Sauromugue_Champaign_[S]/TextIDs"] = nil;
-----------------------------------

require("scripts/globals/campaign");
require("scripts/zones/Sauromugue_Champaign_[S]/TextIDs");
require("scripts/globals/titles");
require("scripts/globals/quests");
require("scripts/globals/missions");
require("scripts/globals/keyitems");
require("scripts/globals/settings");
require("scripts/globals/wotg");
require("scripts/globals/npc_util");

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
    local wotgMission = player:getCurrentMission(WOTG);

    -- LSB 13 / DSP 12: Borne by the Wind
    if (wotgMission == BORNE_BY_THE_WIND) then
        player:startEvent(5, 98, 0, 2963, 0, 0, 0, 1, 0);
        return;
    end

    -- LSB 14 / DSP 13: A Nation on the Brink — re-issue key if missing
    if (wotgMission == A_NATION_ON_THE_BRINK) then
        if (player:hasKeyItem(UNDERPASS_HATCH_KEY) == false) then
            player:startEvent(6, 98, 23, 1756);
            return;
        end
        -- SURRENDER_CEREMONY_HASTE TextID not verified in DSP; skip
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
    -- printf("CSID:",csid);
    -- printf("RESULT:",option);
    if (csid == 5) then
        npcUtil.giveKeyItem(player, UNDERPASS_HATCH_KEY);
        player:completeMission(WOTG, BORNE_BY_THE_WIND);
        player:addMission(WOTG, A_NATION_ON_THE_BRINK);
        wotgClearProgress(player);
    elseif (csid == 6) then
        npcUtil.giveKeyItem(player, UNDERPASS_HATCH_KEY);
    elseif (csid == 0x0069) then
        player:setVar("KnotQuiteThere",1);
    elseif (csid == 0x006A) then
        player:tradeComplete();
        player:setVar("KnotQuiteThere",2);
    end
end;
