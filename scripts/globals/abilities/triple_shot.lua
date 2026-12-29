-----------------------------------
-- Ability: Triple Shot
-- Occasionally uses three units of ammunition to deal triple damage.
-- Obtained: Corsair Level 87
-- Recast Time: 5:00
-- Duration: 1:30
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
    -- Power is proc rate % (LSB uses 40). Engine triple-shot proc not wired yet;
    -- effect/mod stored for parity with Double Shot.
    player:addStatusEffect(EFFECT_TRIPLE_SHOT, 40, 0, 90);
end;
