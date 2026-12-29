-----------------------------------
-- Mimic family mixin (LSB ee1f794).
-- Draws in targets that leave melee range.
--
-- DSP adaptations:
--   - LSB COMBAT_TICK + utils.drawIn replaced with MOBMOD_DRAW_IN (engine
--     draw-in; "only add as a spawn mod" per mob_modifier.h).
-----------------------------------

require("scripts/globals/mixins")
require("scripts/globals/status")

g_mixins = g_mixins or {}
g_mixins.families = g_mixins.families or {}

g_mixins.families.mimic = function(mimicMob)
    mimicMob:addListener("SPAWN", "MIMIC_SPAWN", function(mob)
        mob:setMobMod(MOBMOD_DRAW_IN, 1)
    end)
end

return g_mixins.families.mimic
