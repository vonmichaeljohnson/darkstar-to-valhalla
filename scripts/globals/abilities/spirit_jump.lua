-----------------------------------
-- Ability: Spirit Jump
-- Delivers a short jumping attack on a targeted enemy.
-- Effect enhanced when wyvern is present.
-- Obtained: Dragoon Level 77
-- Recast Time: 1:00
-- Duration: Instant
-----------------------------------

require("scripts/globals/settings");
require("scripts/globals/status");
require("scripts/globals/pets");
require("scripts/globals/weaponskills");
require("scripts/globals/msg");

-----------------------------------
-- onAbilityCheck
-----------------------------------

function onAbilityCheck(player,target,ability)
    return 0,0;
end;

-----------------------------------
-- onUseAbility
-----------------------------------

function onUseAbility(player,target,ability,action)
    local params = {};
    params.numHits = 1;
    local ftp = 1 + (player:getStat(MOD_VIT) / 256);
    params.ftp100 = ftp; params.ftp200 = ftp; params.ftp300 = ftp;
    params.str_wsc = 0.0; params.dex_wsc = 0.0; params.vit_wsc = 0.0; params.agi_wsc = 0.0; params.int_wsc = 0.0; params.mnd_wsc = 0.0; params.chr_wsc = 0.0;
    params.crit100 = 0.0; params.crit200 = 0.0; params.crit300 = 0.0;
    params.canCrit = true;
    params.acc100 = 0.0; params.acc200 = 0.0; params.acc300 = 0.0;
    params.atkmulti = (player:getMod(MOD_JUMP_ATT_BONUS) + 100) / 100;
    params.bonusTP = player:getMod(MOD_JUMP_TP_BONUS);

    local wyvern = player:getPet();
    if (wyvern ~= nil and player:getPetID() == PET_WYVERN and wyvern:getHP() > 0) then
        params.atkmulti = params.atkmulti + 0.25;
        params.crit100 = 1.0; params.crit200 = 1.0; params.crit300 = 1.0;
        params.bonusTP = params.bonusTP * 2;
    end

    if (player:getMod(MOD_FORCE_JUMP_CRIT) > 0) then
        params.crit100 = 1.0; params.crit200 = 1.0; params.crit300 = 1.0;
    end

    local taChar = player:getTrickAttackChar(target);
    local damage, criticalHit, tpHits, extraHits = doPhysicalWeaponskill(player, target, 0, 0, true, action, taChar, params);

    if (tpHits + extraHits > 0) then
        if (player:hasStatusEffect(EFFECT_SPIRIT_SURGE) == true) then
            if (target:hasStatusEffect(EFFECT_DEFENSE_DOWN) == false) then
                target:addStatusEffect(EFFECT_DEFENSE_DOWN, 20, 0, 60);
            end
        end
        if (criticalHit) then
            action:speceffect(target:getID(), 38)
        end
        action:speceffect(target:getID(), 32)
    else
        ability:setMsg(msgBasic.USES_BUT_MISSES)
        action:speceffect(target:getID(), 0)
    end

    return damage;
end;
