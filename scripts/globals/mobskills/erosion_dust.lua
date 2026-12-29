---------------------------------------------
-- Erosion Dust
-- Family: Wamoura
-- Description: Fire magical damage. Additional Effect: Dia (LSB: DEF Down via Dia subpower 25).
-- Source: LSB ee1f794 scripts/actions/mobskills/erosion_dust.lua (adapted to DSP API)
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
    local dmgmod = 1;
    local info = MobMagicalMove(mob,target,skill,(mob:getMainLvl()+2)*3.3,ELE_FIRE,dmgmod,TP_NO_EFFECT);
    local dmg = MobFinalAdjustments(info.dmg,mob,skill,target,MOBSKILL_MAGICAL,MOBPARAM_FIRE,MOBPARAM_WIPE_SHADOWS);
    target:delHP(dmg);

    local msg = MobStatusEffectMove(mob, target, EFFECT_DIA, 11, 3, 30);
    if (msg == msgBasic.ENFEEB_IS) then
        local effect = target:getStatusEffect(EFFECT_DIA);
        if (effect ~= nil) then
            effect:setSubPower(25); -- LSB Dia DEF Down subpower
        end
    end

    return dmg;
end;
