-----------------------------------
-- Tauri family mixin (LSB ee1f794).
-- Normal Tauri use Mortal Ray (502) only once per life.
--
-- DSP adaptations:
--   - WEAPONSKILL_USE passes (mob, target, skillId) only
--   - Gate is also enforced in mortal_ray.lua onMobSkillCheck via
--     getLocalVar("mortalRayUsed") for family 240 (DSP has no
--     onMobMobskillChoose like LSB).
-----------------------------------

require("scripts/globals/mixins")
require("scripts/globals/status")

g_mixins = g_mixins or {}
g_mixins.families = g_mixins.families or {}

local MORTAL_RAY = 502

g_mixins.families.tauri = function(tauriMob)
    tauriMob:addListener("WEAPONSKILL_USE", "TAURI_MORTAL_RAY_USE", function(mob, target, skillId)
        if skillId == MORTAL_RAY then
            mob:setLocalVar("mortalRayUsed", 1)
        end
    end)
end

return g_mixins.families.tauri
