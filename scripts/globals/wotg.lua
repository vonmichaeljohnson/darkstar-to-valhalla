-----------------------------------
-- Wings of the Goddess helpers (DSP-style)
-- Ported from LandSandBoat scripts/missions/wotg/helpers.lua @ ee1f794
-- Does not use LSB's interaction framework.
-----------------------------------

require("scripts/globals/quests");
require("scripts/globals/log_ids");
require("scripts/globals/missions");
require("scripts/globals/keyitems");

-----------------------------------
-- Progress vars (DSP has no setMissionStatus for WotG)
-- Use player:getVar("WotgStatus") / setVar("WotgStatus", n)
-- Clear WotgStatus (and related option/timer vars) on mission complete.
-----------------------------------

function wotgClearProgress(player)
    player:setVar("WotgStatus", 0);
    player:setVar("WotgOption", 0);
    player:setVar("WotgTimer", 0);
    player:setVar("WotgMustZone", 0);
end;

-- WOTG8 (LSB file 08): In the Name of the Father — requires one of these CW quests
function wotgMeetsMission8Reqs(player)
    return player:hasCompletedQuest(CRYSTAL_WAR, FIRE_IN_THE_HOLE) or
        player:hasCompletedQuest(CRYSTAL_WAR, IN_A_HAZE_OF_GLORY) or
        player:hasCompletedQuest(CRYSTAL_WAR, A_FEAST_FOR_GNATS);
end;

-- WOTG15 (LSB file 15): Crossroads of Time
function wotgMeetsMission15Reqs(player)
    return player:hasCompletedQuest(CRYSTAL_WAR, HONOR_UNDER_FIRE) or
        player:hasCompletedQuest(CRYSTAL_WAR, BONDS_THAT_NEVER_DIE) or
        player:hasCompletedQuest(CRYSTAL_WAR, THE_FORBIDDEN_PATH);
end;

-- WOTG26 (LSB file 26): Fate in Haze
function wotgMeetsMission26Reqs(player)
    return player:hasCompletedQuest(CRYSTAL_WAR, WHAT_PRICE_LOYALTY) or
        player:hasCompletedQuest(CRYSTAL_WAR, BLOOD_OF_HEROES) or
        player:hasCompletedQuest(CRYSTAL_WAR, HOWL_FROM_THE_HEAVENS);
end;

-- WOTG38 (LSB file 38): Adieu, Lilisette
function wotgMeetsMission38Reqs(player)
    return player:hasCompletedQuest(CRYSTAL_WAR, BONDS_OF_MYTHRIL) or
        player:hasCompletedQuest(CRYSTAL_WAR, FACE_OF_THE_FUTURE) or
        player:hasCompletedQuest(CRYSTAL_WAR, AT_JOURNEYS_END);
end;

-- Memory fragments for Her Memories (LSB helpers)
function wotgCheckMemoryFragments(player)
    local fragments =
    {
        LARGE_MEMORY_FRAGMENT1,
        LARGE_MEMORY_FRAGMENT2,
        LARGE_MEMORY_FRAGMENT3,
        LARGE_MEMORY_FRAGMENT4,
    };
    local numFragments = 0;
    local i;
    for i = 1, #fragments do
        if (player:hasKeyItem(fragments[i])) then
            numFragments = numFragments + 1;
        end
    end
    if (numFragments == 4) then
        player:completeMission(WOTG, HER_MEMORIES);
        player:addMission(WOTG, FORGET_ME_NOT);
        wotgClearProgress(player);
        return true;
    end
    return false;
end;

function wotgRemoveMemoryFragments(player)
    player:delKeyItem(LARGE_MEMORY_FRAGMENT1);
    player:delKeyItem(LARGE_MEMORY_FRAGMENT2);
    player:delKeyItem(LARGE_MEMORY_FRAGMENT3);
    player:delKeyItem(LARGE_MEMORY_FRAGMENT4);
end;
