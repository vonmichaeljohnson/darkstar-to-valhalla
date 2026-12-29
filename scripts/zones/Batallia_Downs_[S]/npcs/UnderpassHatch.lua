-----------------------------------
-- Area: Batallia Downs [S]
-- NPC: Underpass Hatch
-- !pos 314.083 -1.160 -181.455 84
-- WotG: A Nation on the Brink (LSB 14 / DSP 13)
-- NPC id 17122263 (name UnderpassHatch) from sql/npc_list.sql
-- Event 3 from LSB ee1f794
--
-- NOTE: Everbloom Hollow instance entry/clear is incomplete in LSB ee1f794
-- (TODO on event 10000). CS chain after instance (status 2+) is wired in Zone.lua
-- for when instance completion is available.
-----------------------------------
package.loaded["scripts/zones/Batallia_Downs_[S]/TextIDs"] = nil;
-----------------------------------
require("scripts/zones/Batallia_Downs_[S]/TextIDs");
require("scripts/globals/missions");
require("scripts/globals/keyitems");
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
    if (player:getCurrentMission(WOTG) == A_NATION_ON_THE_BRINK and player:hasKeyItem(UNDERPASS_HATCH_KEY)) then
        -- Alternate args observed in LSB comments; using primary observed set
        player:startEvent(3, 24, 5, 0, 120, 0, 0, 0, 0);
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
    if (csid == 3) then
        player:setVar("WotgStatus", 1);
        -- Instance entry into Everbloom Hollow not sourced in LSB mission script;
        -- listed as needing in-game / instance wiring.
    end
end;
