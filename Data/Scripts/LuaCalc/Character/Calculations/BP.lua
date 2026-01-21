local BPModule = {}

local function calcBP_DW(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    return math.floor((Strength * 0.20) + (Dexterity * 0.40) + (Vitality * 0.30) + (Energy * 0.20))
end
local function calcBP_DK(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    return math.floor((Strength * 0.15) + (Dexterity * 0.40) + (Vitality * 0.30) + (Energy * 0.20))
end
local function calcBP_FE(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    return math.floor((Strength * 0.30) + (Dexterity * 0.20) + (Vitality * 0.30) + (Energy * 0.20))
end
local function calcBP_MG(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    return math.floor((Strength * 0.20) + (Dexterity * 0.25) + (Vitality * 0.30) + (Energy * 0.15))
end
local function calcBP_DL(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    local Leadership = lpObj.Leadership + lpObj.AddLeadership
    return math.floor((Strength * 0.30) + (Dexterity * 0.20) + (Vitality * 0.10) + (Energy * 0.15) + (Leadership * 0.30))
end
local function calcBP_SU(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    return math.floor((Strength * 0.20) + (Dexterity * 0.25) + (Vitality * 0.30) + (Energy * 0.15))
end
local function calcBP_RF(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    return math.floor((Strength * 0.15) + (Dexterity * 0.20) + (Vitality * 0.30) + (Energy * 1.00))
end
local function calcBP_GL(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    return math.floor((Strength * 0.15) + (Dexterity * 0.20) + (Vitality * 0.30) + (Energy * 1.00))
end
local function calcBP_RW(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    return math.floor((Strength * 0.20) + (Dexterity * 0.40) + (Vitality * 0.30) + (Energy * 0.20))
end
local function calcBP_SL(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    return math.floor((Strength * 0.15) + (Dexterity * 0.20) + (Vitality * 0.30) + (Energy * 1.00))
end
local function calcBP_GC(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    return math.floor((Strength * 0.20) + (Dexterity * 0.40) + (Vitality * 0.30) + (Energy * 0.20))
end
local function calcBP_KM(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    return math.floor((Strength * 0.20) + (Dexterity * 0.40) + (Vitality * 0.30) + (Energy * 0.20))
end
local function calcBP_LM(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    return math.floor((Strength * 0.20) + (Dexterity * 0.40) + (Vitality * 0.30) + (Energy * 0.20))
end
local function calcBP_IK(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    return math.floor((Strength * 0.35) + (Dexterity * 0.40) + (Vitality * 0.30) + (Energy * 0.20))
end
local function calcBP_AL(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local Vitality = lpObj.Vitality + lpObj.AddVitality
    local Energy = lpObj.Energy + lpObj.AddEnergy
    return math.floor((Strength * 0.20) + (Dexterity * 0.40) + (Vitality * 0.30) + (Energy * 0.20))
end


local BP_CALCULATORS_BY_CLASS = {
    [CLASS_DW] = calcBP_DW,
    [CLASS_DK] = calcBP_DK,
    [CLASS_FE] = calcBP_FE,
    [CLASS_MG] = calcBP_MG,
    [CLASS_DL] = calcBP_DL,
    [CLASS_SU] = calcBP_SU,
    [CLASS_RF] = calcBP_RF,
    [CLASS_GL] = calcBP_GL,
    [CLASS_RW] = calcBP_RW,
    [CLASS_SL] = calcBP_SL,
    [CLASS_GC] = calcBP_GC,
    [CLASS_KM] = calcBP_KM,
    [CLASS_LM] = calcBP_LM,
    [CLASS_IK] = calcBP_IK,
    [CLASS_AL] = calcBP_AL
}

function BPModule.calculate(aIndex)
    local lpObj = GetUser(aIndex)
    if not lpObj then return 0, 0 end
    local calculator = BP_CALCULATORS_BY_CLASS[lpObj.Class]
    if calculator then return calculator(lpObj) else return 0, 0 end
end

return BPModule