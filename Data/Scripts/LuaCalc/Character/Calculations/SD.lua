local SDModule = {}

function SDModule.calculate(aIndex)

    local SHIELD_MULTIPLIER = 1.2
    local LEVEL_SQUARE_DIVISOR = 30
    local DEFENSE_DIVISOR = 2

	local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0
    end
	
	local Class = lpObj.Class
	
	local Strength = lpObj.Strength + lpObj.AddStrength
	local Dexterity = lpObj.Dexterity + lpObj.AddDexterity
	local Vitality = lpObj.Vitality + lpObj.AddVitality
	local Energy = lpObj.Energy + lpObj.AddEnergy
	local Leadership = lpObj.Leadership + lpObj.AddLeadership
	local TotalLevel = lpObj.Level + lpObj.MasterLevel
	local Defense = lpObj.Defense
	
	local maxShield = Strength + Dexterity + Vitality + Energy

	if Class == CLASS_DL then
		maxShield = maxShield + Leadership
	end

	maxShield = (maxShield * SHIELD_MULTIPLIER) + (TotalLevel * TotalLevel / LEVEL_SQUARE_DIVISOR) + (Defense / DEFENSE_DIVISOR)

	return math.floor(maxShield)
end

return SDModule