-----------------------------------
--
--    EFFECT_RESTRAINT
--    Power is accumulated by the ability script; clear on lose.
--
-----------------------------------

require("scripts/globals/status");

-----------------------------------
-- onEffectGain Action
-----------------------------------

function onEffectGain(target,effect)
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
    target:delMod(MOD_ALL_WSDMG_FIRST_HIT,effect:getPower());
end;
