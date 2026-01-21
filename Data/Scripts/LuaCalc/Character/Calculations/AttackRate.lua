-- Data\Scripts\LuaCalc\CharacterCalculations\AttackRate.lua
local AttackRateModule = {}

local function calcAttackRate_DW(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local AttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 3) / 2) + (Strength / 4))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 3) + (Dexterity * 4))
    return AttackSuccessRate, AttackSuccessRatePvP
end
local function calcAttackRate_DK(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local AttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 3) / 2) + (Strength / 4))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 3) + ((Dexterity * 45) / 10))
    return AttackSuccessRate, AttackSuccessRatePvP
end
local function calcAttackRate_FE(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local AttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 3) / 2) + (Strength / 4))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 3) + ((Dexterity * 6) / 10))
    return AttackSuccessRate, AttackSuccessRatePvP
end
local function calcAttackRate_MG(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local AttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 3) / 2) + (Strength / 4))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 3) + ((Dexterity * 35) / 10))
    return AttackSuccessRate, AttackSuccessRatePvP
end
local function calcAttackRate_DL(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Leadership = lpObj.Leadership + lpObj.AddLeadership
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local AttackSuccessRate = math.floor((TotalLevel * 5) + (Leadership / 15) + (Strength / 4) + ((Dexterity * 2) / 3))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 3) + (Dexterity * 4))
    return AttackSuccessRate, AttackSuccessRatePvP
end
local function calcAttackRate_SU(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local AttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 3) / 2) + (Strength / 4))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 3) + ((Dexterity * 35) / 10))
    return AttackSuccessRate, AttackSuccessRatePvP
end
local function calcAttackRate_RF(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local AttackSuccessRate = math.floor((TotalLevel * 3) + ((Dexterity * 5) / 4) + (Strength / 6))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 26 / 10) + (Dexterity * 36 / 10))
    return AttackSuccessRate, AttackSuccessRatePvP
end
local function calcAttackRate_GL(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local AttackSuccessRate = math.floor((TotalLevel * 3) + (Dexterity * 4 / 4) + (Strength / 4))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 3) + (Dexterity * 2))
    return AttackSuccessRate, AttackSuccessRatePvP
end
local function calcAttackRate_RW(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local AttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 3) / 2) + (Strength / 4))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 3) + (Dexterity * 4))
    return AttackSuccessRate, AttackSuccessRatePvP
end
local function calcAttackRate_SL(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local AttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 3) / 2) + (Strength / 4))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 3) + ((Dexterity * 5) / 2))
    return AttackSuccessRate, AttackSuccessRatePvP
end
local function calcAttackRate_GC(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local AttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 3) / 2) + (Strength / 4))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 3) + (Dexterity * 4))
    return AttackSuccessRate, AttackSuccessRatePvP
end
local function calcAttackRate_KM(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local AttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 3) / 2) + (Strength / 4))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 3) + (Dexterity * 4))
    return AttackSuccessRate, AttackSuccessRatePvP
end
local function calcAttackRate_LM(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local AttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 3) / 2) + (Strength / 2))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 3) + (Dexterity * 4))
    return AttackSuccessRate, AttackSuccessRatePvP
end
local function calcAttackRate_IK(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local AttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 3) / 2) + (Strength / 4))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 3) + (Dexterity * 2.5))
    return AttackSuccessRate, AttackSuccessRatePvP
end
local function calcAttackRate_AL(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel

    local AttackSuccessRate = math.floor((TotalLevel * 5) + ((Dexterity * 3) / 2) + (Strength / 4))
    local AttackSuccessRatePvP = math.floor((TotalLevel * 3) + (Dexterity * 4))
    return AttackSuccessRate, AttackSuccessRatePvP
end

local ATTACK_RATE_CALCULATORS_BY_CLASS = {
    [CLASS_DW] = calcAttackRate_DW,
    [CLASS_DK] = calcAttackRate_DK,
    [CLASS_FE] = calcAttackRate_FE,
    [CLASS_MG] = calcAttackRate_MG,
    [CLASS_DL] = calcAttackRate_DL,
    [CLASS_SU] = calcAttackRate_SU,
    [CLASS_RF] = calcAttackRate_RF,
    [CLASS_GL] = calcAttackRate_GL,
    [CLASS_RW] = calcAttackRate_RW,
    [CLASS_SL] = calcAttackRate_SL,
    [CLASS_GC] = calcAttackRate_GC,
    [CLASS_KM] = calcAttackRate_KM,
    [CLASS_LM] = calcAttackRate_LM,
    [CLASS_IK] = calcAttackRate_IK,
    [CLASS_AL] = calcAttackRate_AL
}

function AttackRateModule.calculate(aIndex)
    local lpObj = GetUser(aIndex)
    if not lpObj then return 0, 0 end
    local calculator = ATTACK_RATE_CALCULATORS_BY_CLASS[lpObj.Class]
    if calculator then return calculator(lpObj) else return 0, 0 end
end

return AttackRateModule