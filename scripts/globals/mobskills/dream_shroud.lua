---------------------------------------------
--  Dream Shroud
--
--  Family: Avatar (Diabolos) — Shrouded Maw list 378
--  Description: Enhances Magic Attack and Magic Defense (hour-based split).
--  Type: Magical (Enhancing)
--  Notes: LSB ee1f794 id 1907 (anim 1127). MAB = |12-hour|+1; MDB = 14-MAB; 180s.
---------------------------------------------
require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/monstertpmoves");
require("scripts/globals/msg");
---------------------------------------------

function onMobSkillCheck(target,mob,skill)
    return 0;
end;

function onMobWeaponSkill(target, mob, skill)
    local hour = VanadielHour();
    local buffvalue = math.abs(12 - hour) + 1;

    mob:delStatusEffect(EFFECT_MAGIC_ATK_BOOST);
    mob:delStatusEffect(EFFECT_MAGIC_DEF_BOOST);

    MobBuffMove(mob, EFFECT_MAGIC_ATK_BOOST, buffvalue, 0, 180);
    MobBuffMove(mob, EFFECT_MAGIC_DEF_BOOST, 14 - buffvalue, 0, 180);

    skill:setMsg(msgBasic.BUFF);
    return EFFECT_MAGIC_ATK_BOOST;
end;
