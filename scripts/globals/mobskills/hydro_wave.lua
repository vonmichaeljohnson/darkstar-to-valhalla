---------------------------------------------
-- Hydro Wave
-- Family: Ruszor
-- Description: Water magical AoE. Removes 1 equipment piece. Sets water aura anim sub 2.
-- Source: LSB ee1f794 scripts/actions/mobskills/hydro_wave.lua (adapted to DSP API)
-- Water-absorb aura handled by Ruszor mixin on LSB — not present in DSP; AnimationSub only.
---------------------------------------------
require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/monstertpmoves");
---------------------------------------------

function onMobSkillCheck(target,mob,skill)
    return 0;
end;

function onMobWeaponSkill(target, mob, skill)
    local dmgmod = 1;
    local info = MobMagicalMove(mob,target,skill,(mob:getMainLvl()+2)*2.5,ELE_WATER,dmgmod,TP_NO_EFFECT);
    local dmg = MobFinalAdjustments(info.dmg,mob,skill,target,MOBSKILL_MAGICAL,MOBPARAM_WATER,MOBPARAM_WIPE_SHADOWS);
    target:delHP(dmg);

    -- LSB unequipRandomSlots(target, 1)
    local slots = {0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15};
    for i = #slots, 2, -1 do
        local j = math.random(i);
        slots[i], slots[j] = slots[j], slots[i];
    end
    for _, slot in ipairs(slots) do
        if (target:getEquipID(slot) ~= 0) then
            target:unequipItem(slot);
            break;
        end
    end

    mob:AnimationSub(2);
    mob:delStatusEffectSilent(EFFECT_STONESKIN);
    mob:addStatusEffect(EFFECT_STONESKIN, 1500, 0, 180);

    return dmg;
end;
