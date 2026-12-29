---------------------------------------------
-- Demoralizing Roar
-- Family: Wivre
-- Description: AoE Attack Down (-50%).
-- Source: LSB ee1f794 scripts/actions/mobskills/demoralizing_roar.lua (adapted to DSP API)
-- LSB gates with isBeside (no DSP binding) — positional check omitted; verify in-game.
-- LSB power 500 on 1000-scale (=50%); DSP Attack Down uses percent (sonic_boom=50).
---------------------------------------------
require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/monstertpmoves");
---------------------------------------------

function onMobSkillCheck(target,mob,skill)
    return 0;
end;

function onMobWeaponSkill(target, mob, skill)
    -- LSB TP-scales duration 30-150s; midpoint 90
    local typeEffect = EFFECT_ATTACK_DOWN;
    skill:setMsg(MobStatusEffectMove(mob, target, typeEffect, 50, 0, 90));
    return typeEffect;
end;
