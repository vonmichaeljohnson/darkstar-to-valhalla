---------------------------------------------
-- Frozen Mist
-- Family: Ruszor
-- Description: Ice magical AoE. Additional Effect: Terror. Physical-damage shield (ice aura).
-- Source: LSB ee1f794 scripts/actions/mobskills/frozen_mist.lua (adapted to DSP API)
-- LSB physical-only stoneskin (subType 1) -> DSP EFFECT_PHYSICAL_SHIELD power 1 (block physical).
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

    -- Ice aura (LSB AnimationSub 1) + physical block
    mob:AnimationSub(1);
    mob:delStatusEffectSilent(EFFECT_STONESKIN);
    mob:delStatusEffectSilent(EFFECT_PHYSICAL_SHIELD);
    mob:delStatusEffectSilent(EFFECT_MAGIC_SHIELD);
    mob:addStatusEffect(EFFECT_PHYSICAL_SHIELD, 1, 0, 180);

    return dmg;
end;
