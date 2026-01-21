--[[
    ================================================================
    =     MUDevs Emulator Season 20.2-3 FREE                       =
    =     www.mudevs.com                                           =
    =                                                              =
    =     Released: January 1, 2026                                =
    =     Free for the MU Online community                         =
    ================================================================
--]]

murequire("Define.lua")

local DamageCalculator = murequire("LuaCalc.Character.Calculations.Damage")
local AttackRateCalculator = murequire("LuaCalc.Character.Calculations.AttackRate")
local AttackSpeedCalculator = murequire("LuaCalc.Character.Calculations.AttackSpeed")
local DefenseRateCalculator = murequire("LuaCalc.Character.Calculations.DefenseRate")
local DefenseCalculator = murequire("LuaCalc.Character.Calculations.Defense")
local ElementalCalculator = murequire("LuaCalc.Character.Calculations.Elemental")
local BPCalculator = murequire("LuaCalc.Character.Calculations.BP")
local SDCalculator = murequire("LuaCalc.Character.Calculations.SD")
local PetDefenseCalculator = murequire("LuaCalc.Character.Calculations.PetDefense")
local DamagePenaltyCalculator = murequire("LuaCalc.Character.Calculations.DamagePenalty")
local AutoRecuperationCalculator = murequire("LuaCalc.Character.Calculations.AutoRecuperation")
local ExperienciePenaltyCalculator = murequire("LuaCalc.Character.Calculations.ExperienciePenalty")
local DeathPenaltyCalculator = murequire("LuaCalc.Character.Calculations.DeathPenalty")

function CharacterCalcBasicDamage(aIndex, mode)
    return DamageCalculator.calculate(aIndex, mode)
end

function CharacterCalcBasicAttackRate(aIndex)
    return AttackRateCalculator.calculate(aIndex)
end

function CharacterCalcBasicAttackSpeed(aIndex)
    return AttackSpeedCalculator.calculate(aIndex)
end

function CharacterCalcBasicDefenseSuccessRate(aIndex)
    return DefenseRateCalculator.calculate(aIndex)
end

function CharacterCalcBasicDefense(aIndex)
    return DefenseCalculator.calculate(aIndex)
end

function CharacterCalcElemental(aIndex)
    return ElementalCalculator.calculate(aIndex)
end

function CharacterCalcBP(aIndex)
    return BPCalculator.calculate(aIndex)
end

function CharacterCalcSD(aIndex)
    return SDCalculator.calculate(aIndex)
end

function CharacterCalcDarkHorseDefense(aIndex,PetLevel)
    return PetDefenseCalculator.calculate_normal(aIndex,PetLevel)
end

function CharacterCalcDivineHorseDefense(aIndex,PetLevel)
    return PetDefenseCalculator.calculate_divine(aIndex,PetLevel)
end

function CalcDamagePenalty(aIndex, Type, MonsterLevel, InitDamage)
    return DamagePenaltyCalculator.calculate(aIndex, Type, MonsterLevel, InitDamage)
end

function AutoRecuperationHP(aIndex, mode)
    return AutoRecuperationCalculator.calculate_hp(aIndex, mode)
end

function AutoRecuperationSD(aIndex, mode)
    return AutoRecuperationCalculator.calculate_sd(aIndex, mode)
end

function AutoRecuperationMP(aIndex, mode)
    return AutoRecuperationCalculator.calculate_mp(aIndex, mode)
end

function AutoRecuperationBP(aIndex, safe, mode)
    return AutoRecuperationCalculator.calculate_bp(aIndex, safe, mode)
end

function CharacterExpPenalty(aIndex,bIndex)
    return ExperienciePenaltyCalculator.calculate(aIndex, bIndex)
end

function CharacterDeathPenalty(aIndex,bIndex)
    return DeathPenaltyCalculator.calculate(aIndex, bIndex)
end