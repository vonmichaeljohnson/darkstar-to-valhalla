-----------------------------------
-- Ability: Smiting Breath
-- Orders the wyvern to attack with its breath.
-- Obtained: Dragoon Level 90
-- Recast Time: 1:00
-- Duration: Instant
-----------------------------------

require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/pets");
require("scripts/globals/msg");

-----------------------------------
-- onAbilityCheck
-----------------------------------

function onAbilityCheck(player,target,ability)
    if (player:getPet() == nil) then
        return msgBasic.REQUIRES_A_PET,0;
    elseif (player:getPetID() ~= PET_WYVERN) then
        return msgBasic.NO_EFFECT_ON_PET,0;
    else
        return 0,0;
    end
end;

-----------------------------------
-- onUseAbility
-----------------------------------

function onUseAbility(player,target,ability,action)
    local wyvern = player:getPet();
    local breaths = {};
    local weakness = 0;

    for mod = 0, 5 do
        if (target:getMod(MOD_FIREDEF + mod) < target:getMod(MOD_FIREDEF + weakness)) then
            breaths = {};
            weakness = mod;
            table.insert(breaths, 630 + mod);
        elseif (target:getMod(MOD_FIREDEF + mod) == target:getMod(MOD_FIREDEF + weakness)) then
            table.insert(breaths, 630 + mod);
        end
    end

    if (#breaths == 0) then
        breaths = {630, 631, 632, 633, 634, 635};
    end

    wyvern:useJobAbility(breaths[math.random(#breaths)], target);
end;
