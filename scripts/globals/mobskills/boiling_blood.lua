---------------------------------------------
-- Boiling Blood
-- Family: Wivre
-- Description: Self Haste + Berserk.
-- Source: LSB ee1f794 scripts/actions/mobskills/boiling_blood.lua (adapted to DSP API)
-- LSB Haste 2500 (25% /10000) -> DSP 1024-scale: floor(2500/10000*1024)=256
-- DSP EFFECT_BERSERK script is fixed ±25% (ignores power); LSB claimed +50% ATK.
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
    MobBuffMove(mob, EFFECT_HASTE, 256, 0, 180);
    skill:setMsg(MobBuffMove(mob, EFFECT_BERSERK, 1, 0, 180));
    return EFFECT_BERSERK;
end;
