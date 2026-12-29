---------------------------------------------
-- Granite Skin
-- Family: Wivre
-- Description: Defense Boost; LSB sets subpower 90 for frontal physical nullify.
-- Source: LSB ee1f794 scripts/actions/mobskills/granite_skin.lua (adapted to DSP API)
-- Frontal-nullify via subpower needs engine/effect support — setSubPower ported; verify live.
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
    skill:setMsg(MobBuffMove(mob, EFFECT_DEFENSE_BOOST, 0, 0, 90));
    local effect = mob:getStatusEffect(EFFECT_DEFENSE_BOOST);
    if (effect ~= nil) then
        effect:setSubPower(90);
    end
    return EFFECT_DEFENSE_BOOST;
end;
