---------------------------------------------
-- Demoralizing Roar
-- Family: Wivre
-- Description: AoE Attack Down (-50%). Retail: only from beside the mob.
-- Source: LSB ee1f794 scripts/actions/mobskills/demoralizing_roar.lua (adapted to DSP API)
-- LSB isBeside(mob, 64); DSP has no isBeside — side cone via not-front and not-behind.
---------------------------------------------
require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/monstertpmoves");
---------------------------------------------

function onMobSkillCheck(target,mob,skill)
    -- beside(64) ~= not in front cone(64) and not behind cone(64)
    if (mob:isFacing(target, 64) or target:isBehind(mob, 64)) then
        return 1;
    end
    return 0;
end;

function onMobWeaponSkill(target, mob, skill)
    -- LSB TP-scales duration 30-150s; midpoint 90. Power 50% (DSP percent scale).
    local typeEffect = EFFECT_ATTACK_DOWN;
    skill:setMsg(MobStatusEffectMove(mob, target, typeEffect, 50, 0, 90));
    return typeEffect;
end;
