---------------------------------------------
-- Granite Skin
-- Family: Wivre
-- Description: Nullifies physical damage (LSB: frontal via DEFENSE_BOOST subpower; DSP has no frontal hook).
-- Source: LSB ee1f794 scripts/actions/mobskills/granite_skin.lua (adapted to DSP API)
-- Implemented with EFFECT_PHYSICAL_SHIELD (power 1 = block all physical) — existing DSP effect.
---------------------------------------------
require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/monstertpmoves");
---------------------------------------------

function onMobSkillCheck(target,mob,skill)
    return 0;
end;

function onMobWeaponSkill(target, mob, skill)
    -- LSB TP-scales 60-120s; midpoint 90
    local typeEffect = EFFECT_PHYSICAL_SHIELD;
    skill:setMsg(MobBuffMove(mob, typeEffect, 1, 0, 90));
    return typeEffect;
end;
