local DefenseRateModule = {}

local function calcDefenseRate_DW(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 3)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 2) + (Dexterity / 4))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end
local function calcDefenseRate_DK(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 3)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 2) + (Dexterity / 2))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end
local function calcDefenseRate_FE(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 4)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 2) + (Dexterity / 10))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end
local function calcDefenseRate_MG(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 3)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 2) + (Dexterity / 4))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end
local function calcDefenseRate_DL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 7)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 2) + (Dexterity / 2))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end
local function calcDefenseRate_SU(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 4)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 2) + (Dexterity / 2))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end
local function calcDefenseRate_RF(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 10)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 15 / 10) + (Dexterity / 5))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end
local function calcDefenseRate_GL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 4)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 2) + (Dexterity / 5))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end
local function calcDefenseRate_RW(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 3)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 2) + (Dexterity / 4))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end
local function calcDefenseRate_SL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 3)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 2) + (Dexterity / 3))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end
local function calcDefenseRate_GC(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 3)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 2) + (Dexterity / 4))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end
local function calcDefenseRate_KM(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 3)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 2) + (Dexterity / 0.25))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end
local function calcDefenseRate_LM(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 3)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 2) + (Dexterity / 0.25))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end
local function calcDefenseRate_IK(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 3)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 2) + (Dexterity / 4.0))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end
local function calcDefenseRate_AL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local TotalLevel = lpObj.Level + lpObj.MasterLevel
    
    local DefenseSuccessRate = math.floor(Dexterity / 3)
    local DefenseSuccessRatePvP = math.floor((TotalLevel * 2) + (Dexterity / 3.0))
    return DefenseSuccessRate, DefenseSuccessRatePvP
end


local DEFENSE_RATE_CALCULATORS_BY_CLASS = {
    [CLASS_DW] = calcDefenseRate_DW,
    [CLASS_DK] = calcDefenseRate_DK,
    [CLASS_FE] = calcDefenseRate_FE,
    [CLASS_MG] = calcDefenseRate_MG,
    [CLASS_DL] = calcDefenseRate_DL,
    [CLASS_SU] = calcDefenseRate_SU,
    [CLASS_RF] = calcDefenseRate_RF,
    [CLASS_GL] = calcDefenseRate_GL,
    [CLASS_RW] = calcDefenseRate_RW,
    [CLASS_SL] = calcDefenseRate_SL,
    [CLASS_GC] = calcDefenseRate_GC,
    [CLASS_KM] = calcDefenseRate_KM,
    [CLASS_LM] = calcDefenseRate_LM,
    [CLASS_IK] = calcDefenseRate_IK,
    [CLASS_AL] = calcDefenseRate_AL
}

function DefenseRateModule.calculate(aIndex)
    local lpObj = GetUser(aIndex)
    if not lpObj then return 0, 0 end
    local calculator = DEFENSE_RATE_CALCULATORS_BY_CLASS[lpObj.Class]
    if calculator then return calculator(lpObj) else return 0, 0 end
end

return DefenseRateModule