local DamagePenaltyModule = {}

function DamagePenaltyModule.calculate(aIndex, Type, MonsterLevel, InitDamage)

    local LABYRINTH_MAP_INDEX = 115
    local LEVEL_PENALTY_THRESHOLD = 400
    local LEVEL_DIFFERENCE_OFFSET = 600
    local MAX_PENALTY_LEVEL_DIFF = 7
    local PENALTY_PERCENT_PER_LEVEL = 10
    local PERCENT_DIVISOR = 100

	local lpObj = GetUser(aIndex)
    if not lpObj then
        return InitDamage
    end
	
	local oLevel = lpObj.Level + lpObj.MasterLevel
	local monsterDifLevel = MonsterLevel + LEVEL_DIFFERENCE_OFFSET
	
	if lpObj.Map == LABYRINTH_MAP_INDEX then
		if oLevel < LEVEL_PENALTY_THRESHOLD or oLevel >= monsterDifLevel then
			return InitDamage
		end
	elseif CheckEnhanceLevel(lpObj) == 0 or oLevel >= monsterDifLevel then
		return InitDamage
	end
	
	local difLevel = monsterDifLevel - oLevel 
	difLevel = math.min(difLevel, MAX_PENALTY_LEVEL_DIFF)
	
	if Type == OBJECT_USER then
        local penalty = (InitDamage * (difLevel * PENALTY_PERCENT_PER_LEVEL) / PERCENT_DIVISOR)
		return math.floor(InitDamage - penalty)
	elseif Type == OBJECT_MONSTER then
        local bonus = (InitDamage * (difLevel * PENALTY_PERCENT_PER_LEVEL) / PERCENT_DIVISOR)
		return math.floor(InitDamage + bonus)
	end
	
	return math.floor(InitDamage)
end

return DamagePenaltyModule