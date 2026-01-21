local ElementalModule = {}

local function calcElemental_DW(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Energy = lpObj.Energy + lpObj.AddEnergy
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local ElementalDefense = math.floor(Dexterity / 4)
    local ElementalDamageMin = math.floor(Energy / 9)
    local ElementalDamageMax = math.floor(Energy / 6)
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + (Strength / 4) + ((Dexterity * 3) / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 3)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end
local function calcElemental_DK(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local ElementalDefense = math.floor(Dexterity / 3)
    local ElementalDamageMin = math.floor(Strength / 6)
    local ElementalDamageMax = math.floor(Strength / 4)
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + (Strength / 4) + ((Dexterity * 3) / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 3)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end
local function calcElemental_FE(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local ElementalDefense = math.floor(Dexterity / 10)
    local ElementalDamageMin = math.floor((Strength / 14) + (Dexterity / 8))
    local ElementalDamageMax = math.floor((Strength / 8) + (Dexterity / 4))
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + (Strength / 4) + ((Dexterity * 3) / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 4)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end
local function calcElemental_MG(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Energy = lpObj.Energy + lpObj.AddEnergy
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local ElementalDefense = math.floor(Dexterity / 5)
    local ElementalDamageMin = math.floor((Strength / 10) + (Energy / 14))
    local ElementalDamageMax = math.floor((Strength / 8) + (Energy / 4))
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + (Strength / 4) + ((Dexterity * 3) / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 3)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end
local function calcElemental_DL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Energy = lpObj.Energy + lpObj.AddEnergy
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local ElementalDefense = math.floor(Dexterity / 7)
    local ElementalDamageMin = math.floor((Strength / 10) + (Energy / 14))
    local ElementalDamageMax = math.floor((Strength / 6) + (Energy / 10))
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + (Strength / 4) + ((Dexterity * 3) / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 7)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end
local function calcElemental_SU(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Energy = lpObj.Energy + lpObj.AddEnergy
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local ElementalDefense = math.floor(Dexterity / 3)
    local ElementalDamageMin = math.floor(Energy / 10)
    local ElementalDamageMax = math.floor(Energy / 6)
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + (Strength / 4) + ((Dexterity * 3) / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 4)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end
local function calcElemental_RF(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local ElementalDefense = math.floor(Dexterity / 8)
    local ElementalDamageMin = math.floor((Strength / 10) + (Vitality / 20))
    local ElementalDamageMax = math.floor((Strength / 6) + (Vitality / 15))
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + (Strength / 4) + ((Dexterity * 3) / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 10)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end
local function calcElemental_GL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local ElementalDefense = math.floor(Dexterity / 7)
    local ElementalDamageMin = math.floor((Strength / 10) + (Dexterity / 5))
    local ElementalDamageMax = math.floor((Strength / 6) + (Dexterity / 3))
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 4) / 3) + (Strength / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 4)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end
local function calcElemental_RW(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Energy = lpObj.Energy + lpObj.AddEnergy
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local ElementalDefense = math.floor(Dexterity / 4)
    local ElementalDamageMin = math.floor(Energy / 9)
    local ElementalDamageMax = math.floor(Energy / 6)
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + (Strength / 4) + ((Dexterity * 3) / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 3)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end
local function calcElemental_SL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local ElementalDefense = math.floor(Dexterity / 10)
    local ElementalDamageMin = math.floor((Strength / 10) + (Dexterity / 5))
    local ElementalDamageMax = math.floor((Strength / 6) + (Dexterity / 3))
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 4) / 3) + (Strength / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 4)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end
local function calcElemental_GC(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Energy = lpObj.Energy + lpObj.AddEnergy
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local ElementalDefense = math.floor(Dexterity / 4)
    local ElementalDamageMin = math.floor(Energy / 9)
    local ElementalDamageMax = math.floor(Energy / 6)
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + (Strength / 4) + ((Dexterity * 3) / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 3)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end
local function calcElemental_KM(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Energy = lpObj.Energy + lpObj.AddEnergy
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local ElementalDefense = math.floor(Dexterity / 4)
    local ElementalDamageMin = math.floor(Energy / 9)
    local ElementalDamageMax = math.floor(Energy / 6)
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + (Strength / 4) + ((Dexterity * 3) / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 3)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end
local function calcElemental_LM(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Energy = lpObj.Energy + lpObj.AddEnergy
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local ElementalDefense = math.floor(Dexterity / 4)
    local ElementalDamageMin = math.floor(Energy / 9)
    local ElementalDamageMax = math.floor(Energy / 6)
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + (Strength / 4) + ((Dexterity * 3) / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 3)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end
local function calcElemental_IK(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local ElementalDefense = math.floor(Dexterity / 10)
    local ElementalDamageMin = math.floor((Strength / 10) + (Dexterity / 5))
    local ElementalDamageMax = math.floor((Strength / 6) + (Dexterity / 3))
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 4) / 3) + (Strength / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 4)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end
local function calcElemental_AL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Energy = lpObj.Energy + lpObj.AddEnergy
    local Strength = lpObj.Strength + lpObj.AddStrength
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local ElementalDefense = math.floor(Dexterity / 3)
    local ElementalDamageMin = math.floor(Energy / 6)
    local ElementalDamageMax = math.floor(Energy / 4)
    local ElementalAttackSuccessRate = math.floor((TotalLevel * 5) + (Strength / 4) + ((Dexterity * 3) / 2))
    local ElementalDefenseSuccessRate = math.floor(Dexterity / 3)
    return ElementalDefense, ElementalDamageMin, ElementalDamageMax, ElementalAttackSuccessRate, ElementalDefenseSuccessRate
end


local ELEMENTAL_CALCULATORS_BY_CLASS = {
    [CLASS_DW] = calcElemental_DW,
    [CLASS_DK] = calcElemental_DK,
    [CLASS_FE] = calcElemental_FE,
    [CLASS_MG] = calcElemental_MG,
    [CLASS_DL] = calcElemental_DL,
    [CLASS_SU] = calcElemental_SU,
    [CLASS_RF] = calcElemental_RF,
    [CLASS_GL] = calcElemental_GL,
    [CLASS_RW] = calcElemental_RW,
    [CLASS_SL] = calcElemental_SL,
    [CLASS_GC] = calcElemental_GC,
    [CLASS_KM] = calcElemental_KM,
    [CLASS_LM] = calcElemental_LM,
    [CLASS_IK] = calcElemental_IK,
    [CLASS_AL] = calcElemental_AL	
}

function ElementalModule.calculate(aIndex)
    local lpObj = GetUser(aIndex)
    if not lpObj then return 0, 0, 0, 0, 0 end
    local calculator = ELEMENTAL_CALCULATORS_BY_CLASS[lpObj.Class]
    if calculator then return calculator(lpObj) else return 0, 0, 0, 0, 0 end
end

return ElementalModule