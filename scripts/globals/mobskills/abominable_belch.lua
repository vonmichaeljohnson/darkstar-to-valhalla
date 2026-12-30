---------------------------------------------
--  Abominable Belch
--
--  Family: Orobon (Nuhn / Cirein-croin)
--  Description: AoE Silence, Paralysis, and Plague. Ignores shadows.
--  Type: Magical / Status
--  Notes: LSB ee1f794 id 1978. Durations scale with TP (silence/para 30-90,
--         plague 15-75). Plague power 10 tick 3; Paralysis power 25.
---------------------------------------------
require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/monstertpmoves");
---------------------------------------------

function onMobSkillCheck(target,mob,skill)
    return 0;
end;

function onMobWeaponSkill(target, mob, skill)
    local tp = skill:getTP();
    if (tp > 3000) then
        tp = 3000;
    end
    local duration = math.floor(30 + (tp / 3000) * 60); -- 30..90
    local plagueDur = math.floor(15 + (tp / 3000) * 60); -- 15..75

    MobStatusEffectMove(mob, target, EFFECT_PLAGUE, 10, 3, plagueDur);
    MobStatusEffectMove(mob, target, EFFECT_SILENCE, 1, 0, duration);
    skill:setMsg(MobStatusEffectMove(mob, target, EFFECT_PARALYSIS, 25, 0, duration));

    return EFFECT_PLAGUE;
end;
