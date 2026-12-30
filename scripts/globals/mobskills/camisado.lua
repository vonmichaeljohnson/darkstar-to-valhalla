---------------------------------------------
--  Camisado
--
--  Family: Avatar (Diabolos) — Shrouded Maw list 378
--  Description: Single-target physical damage. Additional effect: Knockback.
--  Type: Physical (Blunt)
--  Utsusemi/Blink absorb: 1 shadow
--  Notes: LSB ee1f794 id 1903 (anim 141). Capture: always critical; fTP 2.75.
---------------------------------------------
require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/monstertpmoves");
---------------------------------------------

function onMobSkillCheck(target,mob,skill)
    return 0;
end;

function onMobWeaponSkill(target, mob, skill)
    local numhits = 1;
    local accmod = 1;
    local dmgmod = 2.75;
    local info = MobPhysicalMove(mob,target,skill,numhits,accmod,dmgmod,TP_CRIT_VARIES,1,1,1);
    local dmg = MobFinalAdjustments(info.dmg,mob,skill,target,MOBSKILL_PHYSICAL,MOBPARAM_BLUNT,info.hitslanded);

    target:delHP(dmg);
    return dmg;
end;
