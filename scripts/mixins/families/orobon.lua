-----------------------------------
-- Orobon family mixin (LSB ee1f794).
-- 10% chance to break eyestalks (AnimationSub 1) on taking a critical hit.
--
-- DSP adaptations:
--   - LSB CRITICAL_TAKE listener is not fired here; use onCriticalHit(mob)
--     like ImpMix (see scripts/mixins/families/imp.lua).
--   - ITEM_DROPS (Orobon Lure) omitted: DSP has no ITEM_DROPS listener.
--   - setAnimationSub -> AnimationSub()
--   - math.randomInt -> math.random
-----------------------------------

OrobonMix = OrobonMix or {}

OrobonMix.onCriticalHit = function(mob)
    if mob:AnimationSub() == 0 and math.random(100) <= 10 then
        mob:AnimationSub(1)
    end
end

return OrobonMix
