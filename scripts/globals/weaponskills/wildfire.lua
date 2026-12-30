-----------------------------------
-- Wildfire
-- Skill Level: N/A
-- Description: Deals fire elemental damage. Enmity generation varies with TP. Armageddon: Aftermath.
-- Acquired permanently by completing the appropriate Walk of Echoes Weapon Skill Trials.
-- Can also be used by equipping Armageddon (85)/(90)/(95)/(99) or Bedlam +1/+2/+3.
-- Aligned with the Soil Gorget & Shadow Gorget.
-- Aligned with the Soil Belt & Shadow Belt.
-- Element: Fire
-- Skillchain Properties: Darkness/Gravitation
-- Modifiers: AGI:60%
-- Damage Multipliers by TP:
--  100%TP    200%TP    300%TP
--  5.5      5.5     5.5
--
-- enmityMult from LSB ee1f794 scripts/actions/weaponskills/marksmanship/wildfire.lua
-- (DAT/BG: 1 - fTP(tp, {0.1, 0.4, 0.75})). Aftermath left TODO — LSB uses
-- xi.aftermath EMPYREAN helper without inline power/duration in this file.
-----------------------------------
require("scripts/globals/magic");
require("scripts/globals/status");
require("scripts/globals/settings");
require("scripts/globals/weaponskills");
-----------------------------------

function onUseWeaponSkill(player, target, wsID, tp, primary, action, taChar)
    local params = {};
    params.ftp100 = 5.5; params.ftp200 = 5.5; params.ftp300 = 5.5;
    params.str_wsc = 0.0; params.dex_wsc = 0.0; params.vit_wsc = 0.0;
    params.agi_wsc = 0.6; params.int_wsc = 0.0; params.mnd_wsc = 0.0;
    params.chr_wsc = 0.0;
    params.ele = ELE_FIRE;
    params.skill = SKILL_MRK;
    params.includemab = true;
    params.enmityMult = 1 - fTP(math.min(tp, 3000), 0.1, 0.4, 0.75);

    -- TODO: Empyrean aftermath for Armageddon (needs sourced AM table / helper port)

    local damage, tpHits, extraHits = doMagicWeaponskill(player, target, wsID, tp, primary, action, params);
    return tpHits, extraHits, criticalHit, damage;
end;
