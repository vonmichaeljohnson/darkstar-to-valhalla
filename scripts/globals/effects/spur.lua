-----------------------------------
--
-- EFFECT_SPUR
-- Store TP (power) and Attack (subPower) for pets.
--
-----------------------------------

require("scripts/globals/status");

-----------------------------------
-- onEffectGain Action
-----------------------------------

function onEffectGain(target,effect)
    target:addMod(MOD_STORETP, effect:getPower());
    local att = effect:getSubPower();
    if (att > 0) then
        target:addMod(MOD_ATT, att);
    end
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
    target:delMod(MOD_STORETP, effect:getPower());
    local att = effect:getSubPower();
    if (att > 0) then
        target:delMod(MOD_ATT, att);
    end
end;
