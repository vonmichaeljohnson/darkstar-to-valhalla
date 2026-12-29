-----------------------------------
-- Ability: Striking Flourish
-- Allows you to deliver a twofold attack. Requires at least two finishing moves.
-- Obtained: Dancer Level 89
-- Recast Time: 00:30 (Flourishes III)
-- Duration: 01:00
-- Cost: 2 Finishing Move charges
-----------------------------------

require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/msg");

-----------------------------------
-- onAbilityCheck
-----------------------------------

function onAbilityCheck(player,target,ability)
    if (player:hasStatusEffect(EFFECT_FINISHING_MOVE_2) or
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
    if (player:hasStatusEffect(EFFECT_FINISHING_MOVE_2)) then
        player:delStatusEffect(EFFECT_FINISHING_MOVE_2);
        player:addStatusEffect(EFFECT_STRIKING_FLOURISH,2,0,60);
    elseif (player:hasStatusEffect(EFFECT_FINISHING_MOVE_3)) then
        player:delStatusEffect(EFFECT_FINISHING_MOVE_3);
        player:addStatusEffect(EFFECT_FINISHING_MOVE_1,1,0,7200);
        player:addStatusEffect(EFFECT_STRIKING_FLOURISH,3,0,60);
    elseif (player:hasStatusEffect(EFFECT_FINISHING_MOVE_4)) then
        player:delStatusEffect(EFFECT_FINISHING_MOVE_4);
        player:addStatusEffect(EFFECT_FINISHING_MOVE_2,1,0,7200);
        player:addStatusEffect(EFFECT_STRIKING_FLOURISH,3,0,60);
    elseif (player:hasStatusEffect(EFFECT_FINISHING_MOVE_5)) then
        player:delStatusEffect(EFFECT_FINISHING_MOVE_5);
        player:addStatusEffect(EFFECT_FINISHING_MOVE_3,1,0,7200);
        player:addStatusEffect(EFFECT_STRIKING_FLOURISH,3,0,60);
    end
end;
