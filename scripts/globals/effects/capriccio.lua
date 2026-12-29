-----------------------------------
--
--    EFFECT_CAPRICCIO
--
-----------------------------------

require("scripts/globals/status");

-----------------------------------
-- onEffectGain Action
-----------------------------------

function onEffectGain(target,effect)
    target:addMod(MOD_PETRIFYRES,effect:getPower());
    target:addMod(MOD_AGI,effect:getSubPower());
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
    target:delMod(MOD_PETRIFYRES,effect:getPower());
    target:delMod(MOD_AGI,effect:getSubPower());
end;
