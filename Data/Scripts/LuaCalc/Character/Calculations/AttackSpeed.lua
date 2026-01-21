local AttackSpeedModule = {}

local function calcAttackSpeed_DW(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 20)
    local MagicSpeed = math.floor(Dexterity / 10)
    return PhysiSpeed, MagicSpeed
end
local function calcAttackSpeed_DK(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 15)
    local MagicSpeed = math.floor(Dexterity / 20)
    return PhysiSpeed, MagicSpeed
end
local function calcAttackSpeed_FE(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 50)
    local MagicSpeed = math.floor(Dexterity / 50)
    return PhysiSpeed, MagicSpeed
end
local function calcAttackSpeed_MG(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 15)
    local MagicSpeed = math.floor(Dexterity / 20)
    return PhysiSpeed, MagicSpeed
end
local function calcAttackSpeed_DL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 10)
    local MagicSpeed = math.floor(Dexterity / 10)
    return PhysiSpeed, MagicSpeed
end
local function calcAttackSpeed_SU(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 20)
    local MagicSpeed = math.floor(Dexterity / 20)
    return PhysiSpeed, MagicSpeed
end
local function calcAttackSpeed_RF(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 9)
    local MagicSpeed = math.floor(Dexterity / 9)
    return PhysiSpeed, MagicSpeed
end
local function calcAttackSpeed_GL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 20)
    local MagicSpeed = math.floor(Dexterity / 20)
    return PhysiSpeed, MagicSpeed
end
local function calcAttackSpeed_RW(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 20)
    local MagicSpeed = math.floor(Dexterity / 10)
    return PhysiSpeed, MagicSpeed
end
local function calcAttackSpeed_SL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 15)
    local MagicSpeed = math.floor(Dexterity / 20)
    return PhysiSpeed, MagicSpeed
end
local function calcAttackSpeed_GC(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 20)
    local MagicSpeed = math.floor(Dexterity / 10)
    return PhysiSpeed, MagicSpeed
end
local function calcAttackSpeed_KM(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 4)
    local MagicSpeed = math.floor(Dexterity / 10)
    return PhysiSpeed, MagicSpeed
end
local function calcAttackSpeed_LM(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 4)
    local MagicSpeed = math.floor(Dexterity / 10)
    return PhysiSpeed, MagicSpeed
end
local function calcAttackSpeed_IK(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 10)
    local MagicSpeed = math.floor(Dexterity / 15)
    return PhysiSpeed, MagicSpeed
end
local function calcAttackSpeed_AL(lpObj)
    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local PhysiSpeed = math.floor(Dexterity / 10)
    local MagicSpeed = math.floor(Dexterity / 15)
    return PhysiSpeed, MagicSpeed
end

local ATTACK_SPEED_CALCULATORS_BY_CLASS = {
    [CLASS_DW] = calcAttackSpeed_DW,
    [CLASS_DK] = calcAttackSpeed_DK,
    [CLASS_FE] = calcAttackSpeed_FE,
    [CLASS_MG] = calcAttackSpeed_MG,
    [CLASS_DL] = calcAttackSpeed_DL,
    [CLASS_SU] = calcAttackSpeed_SU,
    [CLASS_RF] = calcAttackSpeed_RF,
    [CLASS_GL] = calcAttackSpeed_GL,
    [CLASS_RW] = calcAttackSpeed_RW,
    [CLASS_SL] = calcAttackSpeed_SL,
    [CLASS_GC] = calcAttackSpeed_GC,
    [CLASS_KM] = calcAttackSpeed_KM,
    [CLASS_LM] = calcAttackSpeed_LM,
    [CLASS_IK] = calcAttackSpeed_IK,
    [CLASS_AL] = calcAttackSpeed_AL
}

function AttackSpeedModule.calculate(aIndex)
    local lpObj = GetUser(aIndex)
    if not lpObj then return 0, 0, 0, 0, 0, 0, 0, 0, 0 end
    local Class = lpObj.Class
    local calculator = ATTACK_SPEED_CALCULATORS_BY_CLASS[Class]
    if calculator then return calculator(lpObj)
    else
        LogAdd(LOG_RED, string.format('[AttackSpeedModule] Class Unk: %d', Class))
        return 0, 0, 0, 0, 0, 0, 0, 0, 0
    end
end

return AttackSpeedModule