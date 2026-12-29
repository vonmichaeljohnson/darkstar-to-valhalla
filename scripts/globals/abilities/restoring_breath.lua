-----------------------------------
-- Ability: Restoring Breath
-- Orders the wyvern to heal with its breath.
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
    local healingbreath = 624;
    local breathHealRange = 14;

    if (player:getMainLvl() >= 80) then
        healingbreath = 623;
    elseif (player:getMainLvl() >= 40) then
        healingbreath = 626;
    elseif (player:getMainLvl() >= 20) then
        healingbreath = 625;
    end

    local highestHPDiff = -1;
    local healTarget = player;
    local party = player:getParty();

    if (party ~= nil) then
        for _,member in ipairs(party) do
            if (member ~= nil and not member:isDead() and wyvern:checkDistance(member) <= breathHealRange) then
                local maxHPDiff = member:getMaxHP() - member:getHP();
                if (maxHPDiff > highestHPDiff and maxHPDiff > 0) then
                    healTarget = member;
                    highestHPDiff = maxHPDiff;
                end
            end
        end
    end

    wyvern:useJobAbility(healingbreath, healTarget);
end;
