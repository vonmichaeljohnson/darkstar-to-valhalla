---------------------------------------------
--  Noctoshield
--
--  Family: Avatar (Diabolos) — Shrouded Maw list 378
--  Description: Grants Phalanx.
--  Type: Magical (Enhancing)
--  Notes: LSB ee1f794 id 1905 (anim 916). Power 13 / 120s (LSB TODO on precision).
---------------------------------------------
require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/monstertpmoves");
---------------------------------------------

function onMobSkillCheck(target,mob,skill)
    return 0;
end;

function onMobWeaponSkill(target, mob, skill)
    skill:setMsg(MobBuffMove(mob, EFFECT_PHALANX, 13, 0, 120));
    return EFFECT_PHALANX;
end;
