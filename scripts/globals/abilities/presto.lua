-----------------------------------
-- Ability: Presto
-- Enhances the effect of your next step and grants you an additional finishing move.
-- Obtained: Dancer Level 77
-- Recast Time: 00:15
-- Duration: 00:30
-----------------------------------

require("scripts/globals/settings");
require("scripts/globals/status");

-----------------------------------
-- onAbilityCheck
-----------------------------------

function onAbilityCheck(player,target,ability)
    return 0,0;
end;

-----------------------------------
-- onUseAbility
-----------------------------------

function onUseAbility(player,target,ability)
    target:addStatusEffect(EFFECT_PRESTO,19,0,30);
    return EFFECT_PRESTO;
end;
