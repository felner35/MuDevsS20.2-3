local PetDefenseModule = {}

function CharacterCalcGenericPetDefense(lpObj, PetLevel)
    local DEXTERITY_DIVISOR = 20
    local PET_LEVEL_MULTIPLIER = 2
    local DEFENSE_BASE = 5

    local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local defense = (Dexterity / DEXTERITY_DIVISOR) + (PetLevel * PET_LEVEL_MULTIPLIER) + DEFENSE_BASE

    return math.floor(defense)
end

function PetDefenseModule.calculate_normal(aIndex,PetLevel)
    
	local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0
    end

    return CharacterCalcGenericPetDefense(lpObj, PetLevel)
end

function PetDefenseModule.calculate_divine(aIndex,PetLevel)
    
	local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0
    end

    return CharacterCalcGenericPetDefense(lpObj, PetLevel)
end

return PetDefenseModule