-----------------------------------
-- Ability: Tactical Switch
-- Swaps TP of master and automaton.
-- Obtained: Puppetmaster Level 79
-- Recast Time: 3:00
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
    if not player:getPet() then
        return msgBasic.REQUIRES_A_PET, 0;
    elseif not player:getPetID() or not (player:getPetID() >= 69 and player:getPetID() <= 72) then
        return msgBasic.NO_EFFECT_ON_PET, 0;
    else
        return 0, 0;
    end
end;

-----------------------------------
-- onUseAbility
-----------------------------------

function onUseAbility(player,target,ability)
    local pet = player:getPet();
    if (pet ~= nil) then
        local currentPlayerTP = player:getTP();
        local currentPetTP = pet:getTP();
        player:setTP(math.min(3000, currentPetTP));
        pet:setTP(math.min(3000, currentPlayerTP));
    end
end;
