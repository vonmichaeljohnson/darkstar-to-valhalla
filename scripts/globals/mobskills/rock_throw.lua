---------------------------------------------
-- Rock Throw
-- Family: Avatar (Titan)
-- Source: LSB ee1f794 scripts/actions/mobskills/rock_throw.lua (adapted to DSP API)
---------------------------------------------
require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/monstertpmoves");
---------------------------------------------

function onMobSkillCheck(target,mob,skill)
    return 0;
end;

function onMobWeaponSkill(target, mob, skill)
    local numhits = 1;
    local accmod = 1;
    local dmgmod = 3.5;
    local info = MobRangedMove(mob,target,skill,numhits,accmod,dmgmod,TP_NO_EFFECT);
    local dmg = MobFinalAdjustments(info.dmg,mob,skill,target,MOBSKILL_RANGED,MOBPARAM_BLUNT,info.hitslanded);
    MobStatusEffectMove(mob, target, EFFECT_SLOW, 3000, 0, 120);
    target:delHP(dmg);
    return dmg;
end;
