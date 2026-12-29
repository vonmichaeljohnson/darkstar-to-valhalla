-----------------------------------
--
-- EFFECT_BEWILDERED_DAZE_1..5
-- Lowers target critical hit evasion (raises attackers' crit rate via ENEMYCRITRATE).
-- Power is the crit-rate bonus applied (LSB CRITICAL_HIT_EVASION tiers: 5/7/9/11/13).
--
-----------------------------------

require("scripts/globals/status");

-----------------------------------
-- onEffectGain Action
-----------------------------------

function onEffectGain(target,effect)
    local power = effect:getPower();
    if (power < 1) then
        power = 5;
    end
    target:addMod(MOD_ENEMYCRITRATE, power);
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
    local power = effect:getPower();
    if (power < 1) then
        power = 5;
    end
    target:delMod(MOD_ENEMYCRITRATE, power);
end;
