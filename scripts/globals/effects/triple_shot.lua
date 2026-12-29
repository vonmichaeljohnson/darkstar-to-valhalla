-----------------------------------
--
-- EFFECT_TRIPLE_SHOT
--
-----------------------------------

require("scripts/globals/status");

-----------------------------------
-- onEffectGain Action
-----------------------------------

function onEffectGain(target,effect)
    -- MOD_TRIPLE_SHOT_RATE not present; reuse DOUBLE_SHOT_RATE storage is wrong.
    -- Keep effect so duration/UI work; combat proc needs engine support.
end;

-----------------------------------
-- onEffectTick Action
-----------------------------------

function onEffectTick(target,effect)
end;

-----------------------------------
-- onEffectLose Action
-----------------------------------

function onEffectLose(target,effect)
end;
