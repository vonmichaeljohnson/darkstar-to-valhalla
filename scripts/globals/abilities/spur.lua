-----------------------------------
-- Ability: Spur
-- Grants "Store TP" effect to pets.
-- Obtained: Beastmaster Level 83
-- Recast Time: 3:00
-- Duration: 1:30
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
    else
        if ((player:getPet():getTarget() ~= nil) and (player:isJugPet())) then
            return 0,0;
        else
            return msgBasic.PET_CANNOT_DO_ACTION,0;
        end
    end
end;

-----------------------------------
-- onUseAbility
-----------------------------------

function onUseAbility(player,target,ability)
    local pet = player:getPet();
    if (pet ~= nil) then
        -- Power = Store TP; subPower reserved for attack bonus (JP not wired).
        pet:addStatusEffect(EFFECT_SPUR,20,0,90,0,0);
    end
end;
