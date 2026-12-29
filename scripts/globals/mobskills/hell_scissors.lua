---------------------------------------------
--  Hell Scissors
--
--  Family: Scorpio (Hedetet)
--  Description: Damage equal to 95% of target's HP. Resets enmity.
--  Notes: LSB ee1f794 hell_scissors (anim 1965).
---------------------------------------------
require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/monstertpmoves");
---------------------------------------------

function onMobSkillCheck(target,mob,skill)
    return 0;
end;

function onMobWeaponSkill(target, mob, skill)
    local dmg = math.floor(target:getHP() * 0.95);
    dmg = MobFinalAdjustments(dmg, mob, skill, target, MOBSKILL_PHYSICAL, MOBPARAM_SLASH, MOBPARAM_IGNORE_SHADOWS);
    target:delHP(dmg);
    mob:resetEnmity(target);
    return dmg;
end;
