---------------------------------------------
--  Somnolence
--
--  Family: Avatar (Diabolos) — Shrouded Maw list 378
--  Description: Dark damage. Additional effect: Weight.
--  Type: Magical (Dark)
--  Utsusemi/Blink absorb: Ignores shadows
--  Notes: LSB ee1f794 id 1904 (anim 1126). Weight power 25 / ~180s (capture).
---------------------------------------------
require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/monstertpmoves");
---------------------------------------------

function onMobSkillCheck(target,mob,skill)
    return 0;
end;

function onMobWeaponSkill(target, mob, skill)
    local dmgmod = 2;
    local info = MobMagicalMove(mob,target,skill,mob:getMainLvl() + 2,ELE_DARK,dmgmod,TP_NO_EFFECT);
    local dmg = MobFinalAdjustments(info.dmg,mob,skill,target,MOBSKILL_MAGICAL,MOBPARAM_DARK,MOBPARAM_IGNORE_SHADOWS);

    target:delHP(dmg);
    MobStatusEffectMove(mob, target, EFFECT_WEIGHT, 25, 0, 180);
    return dmg;
end;
