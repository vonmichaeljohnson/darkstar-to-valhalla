-----------------------------------
-- Ability: Dragon Breaker
-- Lowers accuracy, evasion, magic accuracy, magic evasion and TP gain.
-- Obtained: Dragoon Level 87
-- Recast Time: 5:00
-- Duration: 3:00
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
    target:addStatusEffect(EFFECT_DRAGON_BREAKER,20,0,180);
end;
