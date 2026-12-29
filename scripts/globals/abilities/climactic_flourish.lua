-----------------------------------
-- Ability: Climactic Flourish
-- Allows you to deal critical hits. Requires at least one finishing move.
-- Obtained: Dancer Level 80
-- Recast Time: 01:30 (Flourishes III)
-- Duration: 01:00
-- Cost: all Finishing Move charges
-----------------------------------

require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/msg");

-----------------------------------
-- onAbilityCheck
-----------------------------------

function onAbilityCheck(player,target,ability)
    if (player:hasStatusEffect(EFFECT_FINISHING_MOVE_1) or
        player:hasStatusEffect(EFFECT_FINISHING_MOVE_2) or
        player:hasStatusEffect(EFFECT_FINISHING_MOVE_3) or
        player:hasStatusEffect(EFFECT_FINISHING_MOVE_4) or
        player:hasStatusEffect(EFFECT_FINISHING_MOVE_5)) then
        return 0,0;
    else
        return msgBasic.NO_FINISHINGMOVES,0;
    end
end;

-----------------------------------
-- onUseAbility
-----------------------------------

function onUseAbility(player,target,ability)
    player:delStatusEffect(EFFECT_FINISHING_MOVE_1);
    player:delStatusEffect(EFFECT_FINISHING_MOVE_2);
    player:delStatusEffect(EFFECT_FINISHING_MOVE_3);
    player:delStatusEffect(EFFECT_FINISHING_MOVE_4);
    player:delStatusEffect(EFFECT_FINISHING_MOVE_5);

    -- Power is number of guaranteed critical hits (LSB uses 3; merits/JP not wired).
    player:addStatusEffect(EFFECT_CLIMACTIC_FLOURISH,3,0,60);
end;
