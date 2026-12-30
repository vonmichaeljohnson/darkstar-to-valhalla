---------------------------------------------
--  Nether Blast
--
--  Family: Avatar (Diabolos) — Shrouded Maw list 378
--  Description: Dark damage to a single target.
--  Type: Magical / Breath (Dark)
--  Utsusemi/Blink absorb: Ignores shadows
--  Notes: LSB ee1f794 id 1910 (anim 148). JP-wiki pet values: (lvl + additive) * fTP 5.
---------------------------------------------
require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/monstertpmoves");
---------------------------------------------

function onMobSkillCheck(target,mob,skill)
    return 0;
end;

function onMobWeaponSkill(target, mob, skill)
    -- LSB: baseDamage=lvl, additiveDamage=10, fTP=5 → approximate as 5*lvl+10
    local dmgmod = 1;
    local info = MobMagicalMove(mob,target,skill,5 * mob:getMainLvl() + 10,ELE_DARK,dmgmod,TP_NO_EFFECT);
    local dmg = MobFinalAdjustments(info.dmg,mob,skill,target,MOBSKILL_MAGICAL,MOBPARAM_DARK,MOBPARAM_IGNORE_SHADOWS);

    target:delHP(dmg);
    return dmg;
end;
