local DefenseModule = {}

local function calcDefense_DW(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    return math.floor(Dexterity / 4)
end
local function calcDefense_DK(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    if (CheckEffectByGroup(lpObj, EFFECT_GROUP_STRONG_CONVICTION) ~= 0) then
        return math.floor(Dexterity / 2)
    else
        return math.floor(Dexterity / 3)
    end
end
local function calcDefense_FE(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    return math.floor(Dexterity / 10)
end
local function calcDefense_MG(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    return math.floor(Dexterity / 4)
end
local function calcDefense_DL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    return math.floor(Dexterity / 7)
end
local function calcDefense_SU(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    return math.floor(Dexterity / 3)
end
local function calcDefense_RF(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    return math.floor(Dexterity / 8)
end
local function calcDefense_GL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    return math.floor(Dexterity / 7)
end
local function calcDefense_RW(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    return math.floor(Dexterity / 4)
end
local function calcDefense_SL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    return math.floor(Dexterity / 10)
end
local function calcDefense_GC(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    if (CheckEffectByGroup(lpObj, EFFECT_GROUP_FIXED_FIRE) ~= 0) then
        return math.floor(Dexterity / 8)
    else
        return math.floor(Dexterity / 4)
    end
end
local function calcDefense_KM(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    return math.floor(Dexterity / 3)
end
local function calcDefense_LM(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    return math.floor(Dexterity / 4)
end
local function calcDefense_IK(lpObj)
    local Strength = lpObj.Strength + lpObj.AddStrength
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    return math.floor(Dexterity / 10 + Strength / 5)
end
local function calcDefense_AL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    return math.floor(Dexterity / 2)
end

local DEFENSE_CALCULATORS_BY_CLASS = {
    [CLASS_DW] = calcDefense_DW,
    [CLASS_DK] = calcDefense_DK,
    [CLASS_FE] = calcDefense_FE,
    [CLASS_MG] = calcDefense_MG,
    [CLASS_DL] = calcDefense_DL,
    [CLASS_SU] = calcDefense_SU,
    [CLASS_RF] = calcDefense_RF,
    [CLASS_GL] = calcDefense_GL,
    [CLASS_RW] = calcDefense_RW,
    [CLASS_SL] = calcDefense_SL,
    [CLASS_GC] = calcDefense_GC,
    [CLASS_KM] = calcDefense_KM,
    [CLASS_LM] = calcDefense_LM,
    [CLASS_IK] = calcDefense_IK,
    [CLASS_AL] = calcDefense_AL
}

function DefenseModule.calculate(aIndex)
    local lpObj = GetUser(aIndex)
    if not lpObj then return 0, 0 end
    local calculator = DEFENSE_CALCULATORS_BY_CLASS[lpObj.Class]
    if calculator then return calculator(lpObj) else return 0, 0 end
end

return DefenseModule