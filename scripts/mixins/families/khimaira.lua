-----------------------------------
-- Khimaira family mixin (LSB ee1f794).
-- 5% chance to bring wings down (AnimationSub 1) on taking a critical hit.
--
-- DSP adaptations:
--   - LSB CRITICAL_TAKE listener is not fired here; use onCriticalHit(mob)
--     like ImpMix (see scripts/mixins/families/imp.lua).
--   - setAnimationSub -> AnimationSub()
--   - math.randomInt -> math.random
-----------------------------------

KhimairaMix = KhimairaMix or {}

-- TODO: Unknown if 5% chance is correct (LSB note).
KhimairaMix.onCriticalHit = function(mob)
    if math.random(100) <= 5 and mob:AnimationSub() == 0 then
        mob:AnimationSub(1)
    end
end

return KhimairaMix
