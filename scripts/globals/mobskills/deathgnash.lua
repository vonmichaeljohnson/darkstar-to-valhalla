---------------------------------------------
--  Deathgnash
--
--  Family: Orobon (Nuhn / Cirein-croin)
--  Description: Chomps a single target, reducing HP to 1 and resets enmity.
--  Type: Physical (Piercing)
--  Notes: LSB ee1f794 id 1977; damage = currentHP-1, ignore shadows.
---------------------------------------------
require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/monstertpmoves");
---------------------------------------------

function onMobSkillCheck(target,mob,skill)
    return 0;
end;

function onMobWeaponSkill(target, mob, skill)
    local currentHP = target:getHP();
    local damage = 0;
    if (currentHP > 1) then
        damage = currentHP - 1;
    end

    local dmg = MobFinalAdjustments(damage, mob, skill, target, MOBSKILL_PHYSICAL, MOBPARAM_PIERCE, MOBPARAM_IGNORE_SHADOWS);
    target:delHP(dmg);
    mob:resetEnmity(target);
    return dmg;
end;
