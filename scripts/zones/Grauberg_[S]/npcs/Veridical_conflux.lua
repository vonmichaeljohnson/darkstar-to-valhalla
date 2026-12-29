-----------------------------------
-- Area: Grauberg [S]
-- NPC: Veridical Conflux (17142630)
-- Ported from LandSandBoat ee1f794
-----------------------------------
require("scripts/globals/missions");

-----------------------------------
-- onTrade
-----------------------------------

function onTrade(player,npc,trade)
end;

-----------------------------------
-- onTrigger
-----------------------------------

function onTrigger(player,npc)
    -- WotG mission 47
    if (player:getCurrentMission(WOTG) == WHISPERS_OF_DAWN) then
        local hasWeapons = (player:getEquipID(0) ~= 0 or player:getEquipID(1) ~= 0) and 1 or 0; -- main / sub weapon slots
        player:startEvent(26, 89, 23, 1756, 0, 0, 8323073, 0, hasWeapons);
        return;
    end
    -- WotG mission 48
    if (player:getCurrentMission(WOTG) == A_DREAMY_INTERLUDE and player:getLocalVar("Wotg48MustZone") == 0 and player:getVar("Wotg48Timer") <= (VanadielYear() * 360 + VanadielDayOfTheYear())) then
        player:startEvent(36, 89, 1, 596904, 1000, 0, 8323089, 0, 0);
        return;
    end
    -- WotG mission 48
    if (player:getCurrentMission(WOTG) == A_DREAMY_INTERLUDE and player:getLocalVar("Wotg48Seen") == 0) then
        player:setLocalVar("Wotg48Seen", 1);
        player:startEvent(27, 89, 12354, 59449, 120, 0, 8323089, 0, 0);
        return;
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
    -- WotG mission 47
    if (csid == 26 and player:getCurrentMission(WOTG) == WHISPERS_OF_DAWN) then
        if (option == 1) then
            player:setVar("Wotg48Timer", (VanadielYear() * 360 + VanadielDayOfTheYear()) + 1);
            player:setLocalVar("Wotg48MustZone", 1);
            player:completeMission(WOTG, WHISPERS_OF_DAWN);
            player:addMission(WOTG, A_DREAMY_INTERLUDE);
        end
    end
    -- WotG mission 48
    if (csid == 36 and player:getCurrentMission(WOTG) == A_DREAMY_INTERLUDE) then
        player:completeMission(WOTG, A_DREAMY_INTERLUDE);
        player:addMission(WOTG, CAIT_IN_THE_WOODS);
        player:setVar("Wotg48Timer", 0);
    end
end;
