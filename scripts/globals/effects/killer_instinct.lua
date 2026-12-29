-----------------------------------
--
--    EFFECT_KILLER_INSTINCT
--    subPower = pet ecosystem (SYSTEM_*); maps to the opposing killer mod.
--
-----------------------------------

require("scripts/globals/status");

local ecosystemCorrelationMap = {
    [SYSTEM_AMORPH]   = MOD_BIRD_KILLER,
    [SYSTEM_AQUAN]    = MOD_AMORPH_KILLER,
    [SYSTEM_BEAST]    = MOD_LIZARD_KILLER,
    [SYSTEM_BIRD]     = MOD_AQUAN_KILLER,
    [SYSTEM_LIZARD]   = MOD_VERMIN_KILLER,
    [SYSTEM_PLANTOID] = MOD_BEAST_KILLER,
    [SYSTEM_VERMIN]   = MOD_PLANTOID_KILLER,
};

-----------------------------------
-- onEffectGain Action
-----------------------------------

function onEffectGain(target,effect)
    local mod = ecosystemCorrelationMap[effect:getSubPower()];
    if (mod ~= nil) then
        target:addMod(mod,effect:getPower());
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
    local mod = ecosystemCorrelationMap[effect:getSubPower()];
    if (mod ~= nil) then
        target:delMod(mod,effect:getPower());
    end
end;
