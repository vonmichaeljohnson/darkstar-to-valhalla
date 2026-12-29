-----------------------------------
--
--    EFFECT_DIVINE_CARESS
--
-----------------------------------

require("scripts/globals/status");

-----------------------------------
-- onEffectGain Action
-----------------------------------

function onEffectGain(target,effect)
    target:addMod(MOD_SLEEPRES,98);
    target:addMod(MOD_POISONRES,98);
    target:addMod(MOD_PARALYZERES,98);
    target:addMod(MOD_BLINDRES,98);
    target:addMod(MOD_SILENCERES,98);
    target:addMod(MOD_VIRUSRES,98);
    target:addMod(MOD_PETRIFYRES,98);
    target:addMod(MOD_BINDRES,98);
    target:addMod(MOD_CURSERES,98);
    target:addMod(MOD_GRAVITYRES,98);
    target:addMod(MOD_SLOWRES,98);
    target:addMod(MOD_STUNRES,98);
    target:addMod(MOD_CHARMRES,98);
    target:addMod(MOD_AMNESIARES,98);
    target:addMod(MOD_LULLABYRES,98);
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
    target:delMod(MOD_SLEEPRES,98);
    target:delMod(MOD_POISONRES,98);
    target:delMod(MOD_PARALYZERES,98);
    target:delMod(MOD_BLINDRES,98);
    target:delMod(MOD_SILENCERES,98);
    target:delMod(MOD_VIRUSRES,98);
    target:delMod(MOD_PETRIFYRES,98);
    target:delMod(MOD_BINDRES,98);
    target:delMod(MOD_CURSERES,98);
    target:delMod(MOD_GRAVITYRES,98);
    target:delMod(MOD_SLOWRES,98);
    target:delMod(MOD_STUNRES,98);
    target:delMod(MOD_CHARMRES,98);
    target:delMod(MOD_AMNESIARES,98);
    target:delMod(MOD_LULLABYRES,98);
end;
