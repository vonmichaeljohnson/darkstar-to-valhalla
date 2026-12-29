-----------------------------------
--
--    EFFECT_FLASHY_SHOT
--
-----------------------------------

require("scripts/globals/status");

-----------------------------------
-- onEffectGain Action
-----------------------------------

function onEffectGain(target,effect)
    local boost = target:getMerit(MERIT_FLASHY_SHOT);
    target:addMod(MOD_RATTP,boost);
    target:addMod(MOD_ENMITY,50);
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
    local boost = target:getMerit(MERIT_FLASHY_SHOT);
    target:delMod(MOD_RATTP,boost);
    target:delMod(MOD_ENMITY,50);
end;
