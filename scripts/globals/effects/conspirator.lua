-----------------------------------
--
--    EFFECT_CONSPIRATOR
--
-----------------------------------

require("scripts/globals/status");

-----------------------------------
-- onEffectGain Action
-----------------------------------

function onEffectGain(target,effect)
    -- JP bonus stubbed at 0 in this tree
    target:addMod(MOD_SUBTLE_BLOW,effect:getPower());
    target:addMod(MOD_ACC,effect:getSubPower());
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
    target:delMod(MOD_SUBTLE_BLOW,effect:getPower());
    target:delMod(MOD_ACC,effect:getSubPower());
end;
