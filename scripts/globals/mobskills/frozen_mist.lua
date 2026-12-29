---------------------------------------------
-- Frozen Mist
-- Family: Ruszor
-- Description: Ice magical AoE. Additional Effect: Terror. Sets ice aura anim sub 1.
-- Source: LSB ee1f794 scripts/actions/mobskills/frozen_mist.lua (adapted to DSP API)
-- LSB special stoneskin (physical-only absorb) not fully ported — AnimationSub + plain stoneskin.
---------------------------------------------
require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/monstertpmoves");
---------------------------------------------

function onMobSkillCheck(target,mob,skill)
    return 0;
end;

function onMobWeaponSkill(target, mob, skill)
    local dmgmod = 1;
    local info = MobMagicalMove(mob,target,skill,(mob:getMainLvl()+2)*1.5,ELE_ICE,dmgmod,TP_NO_EFFECT);
    local dmg = MobFinalAdjustments(info.dmg,mob,skill,target,MOBSKILL_MAGICAL,MOBPARAM_ICE,MOBPARAM_WIPE_SHADOWS);
    target:delHP(dmg);

    MobStatusEffectMove(mob, target, EFFECT_TERROR, 1, 0, 30);

    -- Ice aura marker (LSB setFinalAnimationSub(1)); physical-absorb stoneskin needs engine work
    mob:AnimationSub(1);
    mob:delStatusEffectSilent(EFFECT_STONESKIN);
    mob:addStatusEffect(EFFECT_STONESKIN, 1500, 0, 180);

    return dmg;
end;
