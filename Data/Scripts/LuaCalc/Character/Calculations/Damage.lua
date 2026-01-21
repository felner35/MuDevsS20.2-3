--[[
    ================================================================
    =     MUDevs Emulator Season 20.2-3 FREE                       =
    =     www.mudevs.com                                           =
    =                                                              =
    =     Released: January 1, 2026                                =
    =     Free for the MU Online community                         =
    ================================================================
--]]

local DamageModule = {}

local function calcDamage_DW(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Energy = lpObj.Energy + lpObj.AddEnergy
    local PhysiDamageMin = math.floor(Strength / 6); local PhysiDamageMax = math.floor(Strength / 4)
    local MagicDamageMin = math.floor(Energy / 9); local MagicDamageMax = math.floor(Energy / 4)
    return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, 0, 0, 0, 0, 0
end
local function calcDamage_DK(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Energy = lpObj.Energy + lpObj.AddEnergy; local PhysiDamageMin, PhysiDamageMax
    if (CheckEffectByGroup(lpObj, EFFECT_GROUP_STRONG_CONVICTION) ~= 0 and mode == 0) then
        PhysiDamageMin = math.floor(Strength / 9); PhysiDamageMax = math.floor(Strength / 6)
    else
        PhysiDamageMin = math.floor(Strength / 6); PhysiDamageMax = math.floor(Strength / 4)
    end
    local MagicDamageMin = math.floor(Energy / 9); local MagicDamageMax = math.floor(Energy / 4)
    local DamageMultiplierRate0 = math.floor(math.min(500, 200 + (Energy / 10)))
    return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, 0, 0, DamageMultiplierRate0, 0, 0
end
local function calcDamage_FE(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Dexterity = lpObj.Dexterity + lpObj.AddDexterity; local Energy = lpObj.Energy + lpObj.AddEnergy; local PhysiDamageMin, PhysiDamageMax
    local rItem = lpObj.Inventory[ITEM_SLOT_HAND_RIGHT]
    if rItem and rItem:IsItem() then
        local rIndex = rItem.m_Index
        if ((rIndex >= GET_ITEM(4, 0) and rIndex < GET_ITEM(5, 0) and rIndex ~= GET_ITEM(4, 15)) or (rIndex >= GET_ITEM(4, 0) and rIndex < GET_ITEM(5, 0) and rIndex ~= GET_ITEM(4, 7))) then
            if (rItem.m_IsValidItem == 1) then
                PhysiDamageMin = math.floor((Strength / 14) + (Dexterity / 7)); PhysiDamageMax = math.floor((Strength / 8) + (Dexterity / 4))
            else
                PhysiDamageMin = math.floor((Strength + Dexterity) / 7); PhysiDamageMax = math.floor((Strength + Dexterity) / 4)
            end
        else
            PhysiDamageMin = math.floor((Strength + Dexterity) / 7); PhysiDamageMax = math.floor((Strength + Dexterity) / 4)
        end
    else
        PhysiDamageMin = math.floor((Strength + Dexterity) / 7); PhysiDamageMax = math.floor((Strength + Dexterity) / 4)
    end
    local MagicDamageMin = math.floor(Energy / 9); local MagicDamageMax = math.floor(Energy / 4)
    return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, 0, 0, 0, 0, 0
end
local function calcDamage_MG(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Energy = lpObj.Energy + lpObj.AddEnergy
    local PhysiDamageMin = math.floor((Strength / 6) + (Energy / 12)); local PhysiDamageMax = math.floor((Strength / 4) + (Energy / 8))
    local MagicDamageMin = math.floor(Energy / 9); local MagicDamageMax = math.floor(Energy / 4)
    return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, 0, 0, 0, 0, 0
end
local function calcDamage_DL(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Energy = lpObj.Energy + lpObj.AddEnergy; local Leadership = lpObj.Leadership + lpObj.AddLeadership
    local PhysiDamageMin = math.floor((Leadership / 7) + (Energy / 14) + (Strength / 7)); local PhysiDamageMax = math.floor((Leadership / 5) + (Energy / 10) + (Strength / 7))
    local MagicDamageMin = math.floor(Energy / 9); local MagicDamageMax = math.floor(Energy / 4)
    local DamageMultiplierRate0 = math.floor(math.min(500, 250 + (Energy / 20) + (Leadership / 20)))
    return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, 0, 0, DamageMultiplierRate0, 0, 0
end
local function calcDamage_SU(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Dexterity = lpObj.Dexterity + lpObj.AddDexterity; local Energy = lpObj.Energy + lpObj.AddEnergy
    local PhysiDamageMin = math.floor((Strength + Dexterity) / 7); local PhysiDamageMax = math.floor((Strength + Dexterity) / 4); local MagicDamageMin, MagicDamageMax, CurseDamageMin, CurseDamageMax
    if (CheckEffectByGroup(lpObj, EFFECT_GROUP_DARKNESS) ~= 0 and mode == 0) then
        MagicDamageMin = math.floor(Energy / 18); MagicDamageMax = math.floor(Energy / 10); CurseDamageMin = math.floor(Energy / 9); CurseDamageMax = math.floor(Energy / 4)
    else
        MagicDamageMin = math.floor(Energy / 9); MagicDamageMax = math.floor(Energy / 4); CurseDamageMin = math.floor(Energy / 18); CurseDamageMax = math.floor(Energy / 10)
    end
    return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, CurseDamageMin, CurseDamageMax, 0, 0, 0
end
local function calcDamage_RF(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Dexterity = lpObj.Dexterity + lpObj.AddDexterity; local Vitality = lpObj.Vitality + lpObj.AddVitality; local Energy = lpObj.Energy + lpObj.AddEnergy
    local PhysiDamageMin = math.floor((Strength / 7) + (Vitality / 15)); local PhysiDamageMax = math.floor((Strength / 5) + (Vitality / 12))
    local MagicDamageMin = math.floor(Energy / 9); local MagicDamageMax = math.floor(Energy / 4)
    local DamageMultiplierRate0 = math.floor(math.min(500, 50 + (Vitality / 10))); local DamageMultiplierRate1 = math.floor(math.min(500, 50 + (Energy / 10)))
    local DamageMultiplierRate2 = math.floor(math.min(500, 100 + (Dexterity / 8) + (Energy / 10)))
    return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, 0, 0, DamageMultiplierRate0, DamageMultiplierRate1, DamageMultiplierRate2
end
local function calcDamage_GL(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Dexterity = lpObj.Dexterity + lpObj.AddDexterity; local Energy = lpObj.Energy + lpObj.AddEnergy
    local PhysiDamageMin = math.floor((Strength / 8) + (Dexterity / 10)); local PhysiDamageMax = math.floor((Strength / 4) + (Dexterity / 6))
    local MagicDamageMin = math.floor(Energy / 9); local MagicDamageMax = math.floor(Energy / 4)
    local DamageMultiplierRate0 = math.floor(math.min(500, 100 + (Strength / 10))); local DamageMultiplierRate1 = math.floor(math.min(500, 100 + (Dexterity / 10)))
    return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, 0, 0, DamageMultiplierRate0, DamageMultiplierRate1, 0
end
local function calcDamage_RW(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Energy = lpObj.Energy + lpObj.AddEnergy
    local PhysiDamageMin = math.floor(Strength / 6); local PhysiDamageMax = math.floor(Strength / 4)
    local MagicDamageMin = math.floor(Energy / 9); local MagicDamageMax = math.floor(Energy / 4)
	local DamageMultiplierRate0 = math.floor(math.min(500, 170 + (Energy / 40)))
	return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, 0, 0, DamageMultiplierRate0, 0, 0
end
local function calcDamage_SL(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Dexterity = lpObj.Dexterity + lpObj.AddDexterity; local Energy = lpObj.Energy + lpObj.AddEnergy
    local PhysiDamageMin = math.floor((Strength / 9) + (Dexterity / 20)); local PhysiDamageMax = math.floor((Strength / 5) + (Dexterity / 14))
    local MagicDamageMin = math.floor(Energy / 9); local MagicDamageMax = math.floor(Energy / 4)
    local DamageMultiplierRate0 = math.floor(math.min(500, 120 + (Strength / 8) + (Dexterity / 28)))
    return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, 0, 0, DamageMultiplierRate0, 0, 0
end
local function calcDamage_GC(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Energy = lpObj.Energy + lpObj.AddEnergy; local MagicDamageMin, MagicDamageMax
    local PhysiDamageMin = math.floor(Strength / 8); local PhysiDamageMax = math.floor(Strength / 5)
    if (CheckEffectByGroup(lpObj, EFFECT_GROUP_FIXED_FIRE) ~= 0) then
        MagicDamageMin = math.floor(Energy / 6); MagicDamageMax = math.floor(Energy / 3)
    else
        MagicDamageMin = math.floor(Energy / 8); MagicDamageMax = math.floor(Energy / 4)
    end
    return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, 0, 0, 0, 0, 0
end
local function calcDamage_KM(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Energy = lpObj.Energy + lpObj.AddEnergy
    local PhysiDamageMin = math.floor(Strength / 8); local PhysiDamageMax = math.floor(Strength / 4)
    local MagicDamageMin = math.floor(Energy / 5); local MagicDamageMax = math.floor(Energy / 3)
    local DamageMultiplierRate0 = math.floor(math.min(500, 200 + (Energy / 50)))
    return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, 0, 0, DamageMultiplierRate0, 0, 0
end
local function calcDamage_LM(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Energy = lpObj.Energy + lpObj.AddEnergy
    local PhysiDamageMin = math.floor(Strength / 8); local PhysiDamageMax = math.floor(Strength / 4)
    local MagicDamageMin = math.floor(Energy / 5); local MagicDamageMax = math.floor(Energy / 3)
    local DamageMultiplierRate0 = math.floor(math.min(500, 140 + (Energy / 100)))
    return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, 0, 0, DamageMultiplierRate0, 0, 0
end
local function calcDamage_IK(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Dexterity = lpObj.Dexterity + lpObj.AddDexterity; local Energy = lpObj.Energy + lpObj.AddEnergy
    local PhysiDamageMin = math.floor(Dexterity / 9 + Strength / 11); local PhysiDamageMax = math.floor(Dexterity / 6 + Strength / 9)
    local MagicDamageMin = math.floor(Energy / 9); local MagicDamageMax = math.floor(Energy / 4)
    local DamageMultiplierRate0 = math.floor(math.min(500, 200 + (Strength / 30) + (Dexterity / 30)))
    return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, 0, 0, DamageMultiplierRate0, 0, 0
end
local function calcDamage_AL(lpObj, mode)
    local Strength = lpObj.Strength + lpObj.AddStrength; local Energy = lpObj.Energy + lpObj.AddEnergy
    local PhysiDamageMin = math.floor(Strength / 8); local PhysiDamageMax = math.floor(Strength / 4)
    local MagicDamageMin = math.floor(Energy / 4); local MagicDamageMax = math.floor(Energy / 3)
    local DamageMultiplierRate0 = math.floor(math.min(500, 165 + (Energy / 65)))
    return PhysiDamageMin, PhysiDamageMax, MagicDamageMin, MagicDamageMax, 0, 0, DamageMultiplierRate0, 0, 0
end

local DAMAGE_CALCULATORS_BY_CLASS = {
    [CLASS_DW] = calcDamage_DW, [CLASS_DK] = calcDamage_DK, [CLASS_FE] = calcDamage_FE,
    [CLASS_MG] = calcDamage_MG, [CLASS_DL] = calcDamage_DL, [CLASS_SU] = calcDamage_SU,
    [CLASS_RF] = calcDamage_RF, [CLASS_GL] = calcDamage_GL, [CLASS_RW] = calcDamage_RW,
    [CLASS_SL] = calcDamage_SL, [CLASS_GC] = calcDamage_GC, [CLASS_KM] = calcDamage_KM,
    [CLASS_LM] = calcDamage_LM, [CLASS_IK] = calcDamage_IK, [CLASS_AL] = calcDamage_AL
}

function DamageModule.calculate(aIndex, mode)
    local lpObj = GetUser(aIndex)
    if not lpObj then return 0, 0, 0, 0, 0, 0, 0, 0, 0 end
    local Class = lpObj.Class
    local calculator = DAMAGE_CALCULATORS_BY_CLASS[Class]
    if calculator then return calculator(lpObj, mode)
    else
        LogAdd(LOG_RED, string.format('[DamageModule] Class Unk: %d', Class))
        return 0, 0, 0, 0, 0, 0, 0, 0, 0
    end
end

return DamageModule