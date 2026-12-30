-----------------------------------
-- Myrkr
-- Staff weapon skill
-- Restores MP and removes up to three status ailments curable by -na spells or Erase.
-- Amount of MP restored varies with TP.
-- Hvergelmir: Aftermath.
-- MP restored: percentage of max MP
-- 100%TP    200%TP    300%TP
-- 20%       40%       60%
--
-- MP fTP kept as Valhalla/LSB (0.2 / 0.4 / 0.6).
-- Ailment list + remove-up-to-3 from LSB ee1f794
-- scripts/actions/weaponskills/staff/myrkr.lua (naAilments / removeMultipleEffects).
-- Aftermath left TODO — LSB uses xi.aftermath EMPYREAN helper without inline values here.
-----------------------------------
require("scripts/globals/status");
require("scripts/globals/settings");
require("scripts/globals/weaponskills");

local naAilments = {
    EFFECT_POISON,
    EFFECT_PARALYSIS,
    EFFECT_BLINDNESS,
    EFFECT_SILENCE,
    EFFECT_PETRIFICATION,
    EFFECT_DISEASE,
    EFFECT_PLAGUE,
    EFFECT_CURSE_I,
};

function onUseWeaponSkill(player, target, wsID, tp, primary, action, taChar)
    -- Remove up to three -na/Erase-curable ailments (LSB removeMultipleEffects count=3, random=1).
    local candidates = {};
    for i = 1, #naAilments do
        if (player:hasStatusEffect(naAilments[i])) then
            candidates[#candidates + 1] = naAilments[i];
        end
    end
    -- Shuffle then take up to 3 (LSB random=1).
    for i = #candidates, 2, -1 do
        local j = math.random(i);
        candidates[i], candidates[j] = candidates[j], candidates[i];
    end
    local removed = 0;
    for i = 1, #candidates do
        if (removed >= 3) then
            break;
        end
        if (player:delStatusEffect(candidates[i])) then
            removed = removed + 1;
        end
    end

    -- TODO: Empyrean aftermath for Hvergelmir (needs sourced AM table / helper port)

    local ftpmp = fTP(tp, 0.2, 0.4, 0.6);
    return 1, 0, false, (ftpmp * player:getMaxMP());
end
