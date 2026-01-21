local AutoRecuperationModule = {}

function AutoRecuperationModule.calculate_hp(aIndex, mode)

    local RESTING_RATE_BONUS = 3.0
    local INACTIVITY_TIME_MS = 5000
    local INACTIVITY_RATE_BONUS = 5.0
    local PERCENT_DIVISOR = 100.0

	local lpObj = GetUser(aIndex)
    if not lpObj then return 0.0 end

	if mode == 0 and CheckEffect(lpObj, EFFECT_PARALYSIS) then
		return 0.0
	end

	local rate = 0.0
	
	if lpObj.Rest ~= 0 and mode == 0 then
		rate = RESTING_RATE_BONUS
	end
	
	if mode == 0 then
		if (GetTickCount() - lpObj.HPAutoRecuperationTime) > INACTIVITY_TIME_MS then
			rate = rate + INACTIVITY_RATE_BONUS
		end
	end
	
	rate = rate + lpObj.HPRecoveryRate + lpObj.EffectOption.AddHPRecoveryRate
	
	if rate == 0.0 then
		return 0.0
	end
	
	local recoveryLife = (lpObj.MaxLife + lpObj.AddLife) * rate / PERCENT_DIVISOR
	recoveryLife = recoveryLife + lpObj.HPRecovery + lpObj.EffectOption.AddHPRecovery
			
	return recoveryLife
end

function AutoRecuperationModule.calculate_mp(aIndex, mode)

    local RESTING_RATE = 3.0
    local NORMAL_RATE = 0.037
    local INACTIVITY_TIME_MS = 5000
    local INACTIVITY_RATE_BONUS_PERCENT = 3
    local PERCENT_DIVISOR = 100.0

	local lpObj = GetUser(aIndex)
    if not lpObj then return 0.0 end

	if mode == 0 and CheckEffect(lpObj, EFFECT_PARALYSIS) then
		return 0.0
	end
	
	local rate
	
	if lpObj.Rest ~= 0 and mode == 0 then
		rate = RESTING_RATE
	else
		rate = NORMAL_RATE
	end
	
	if mode == 0 then
		if (GetTickCount() - lpObj.MPAutoRecuperationTime) > INACTIVITY_TIME_MS then
			rate = rate + (INACTIVITY_RATE_BONUS_PERCENT / PERCENT_DIVISOR)
		end
	end
	
	rate = rate + (lpObj.MPRecoveryRate / PERCENT_DIVISOR)
	rate = rate + (lpObj.EffectOption.AddMPRecoveryRate / PERCENT_DIVISOR)
	
	if rate == 0.0 then
		return 0.0
	end
	
	local recoveryMana = (lpObj.MaxMana + lpObj.AddMana) * rate
	recoveryMana = recoveryMana + lpObj.MPRecovery + lpObj.EffectOption.AddMPRecovery
			
	return recoveryMana
end

function AutoRecuperationModule.calculate_sd(aIndex, mode)

    local BASE_DIVISOR = 30
    local RATE_BASE = 100
    local TIME_DIVISOR = 25
    local LONG_INACTIVITY_MS = 25000  
    local MEDIUM_INACTIVITY_MS = 15000 
    local SHORT_INACTIVITY_MS = 10000 
    local LONG_INACTIVITY_MULTIPLIER = 3
    local MEDIUM_INACTIVITY_MULTIPLIER = 2.5
    local SHORT_INACTIVITY_MULTIPLIER = 2
    local FLAT_RECOVERY_BONUS = 1
    local PERCENT_DIVISOR = 100


	local lpObj = GetUser(aIndex)
    if not lpObj then return 0.0 end
	
	local baseRecovery = (lpObj.MaxShield + lpObj.AddShield) / BASE_DIVISOR
	local rateMultiplier = (lpObj.SDRecoveryRate + lpObj.EffectOption.AddSDRecoveryRate) + RATE_BASE
	local recoveryPerTick = ((baseRecovery * rateMultiplier) / PERCENT_DIVISOR) / TIME_DIVISOR
	
	local recoverySD = 0
	
	if mode == 0 then
		local timeSinceLastRecovery = GetTickCount() - lpObj.SDAutoRecuperationTime
		
		if (timeSinceLastRecovery >= LONG_INACTIVITY_MS) then
			recoverySD = recoveryPerTick * LONG_INACTIVITY_MULTIPLIER
		elseif (timeSinceLastRecovery >= MEDIUM_INACTIVITY_MS) then
			recoverySD = recoveryPerTick * MEDIUM_INACTIVITY_MULTIPLIER
		elseif (timeSinceLastRecovery >= SHORT_INACTIVITY_MS) then
			recoverySD = recoveryPerTick * SHORT_INACTIVITY_MULTIPLIER
		else
			return 0.0
		end
	else
		recoverySD = recoveryPerTick * MEDIUM_INACTIVITY_MULTIPLIER
	end
	
	recoverySD = recoverySD + FLAT_RECOVERY_BONUS
	
	if recoverySD == 0.0 then
		return 0.0
	end
	
	recoverySD = recoverySD + lpObj.SDRecovery + lpObj.EffectOption.AddSDRecovery
	recoverySD = (recoverySD * lpObj.SDRecoverySpeedRate / PERCENT_DIVISOR) + recoverySD
	
	return math.floor(recoverySD)
end

function AutoRecuperationModule.calculate_bp(aIndex, safe, mode)
   
    local BASE_RECOVERY_POINT = 2
    local SAFE_ZONE_RECOVERY_POINT = 5
    local EVENT_RECOVERY_POINT = 12
    local EVENT_SAFE_ZONE_RECOVERY_POINT = 15
    local DEFAULT_RECOVERY_PERCENT = 3
    local DK_RECOVERY_PERCENT = 5
    local INACTIVITY_TIME_MS = 5000 -- 5 segundos
    local INACTIVITY_RECOVERY_PERCENT = 3
    local PERCENT_DIVISOR = 100

	local lpObj = GetUser(aIndex)
    if not lpObj then return 0 end
	
	if mode == 0 and CheckEffect(lpObj, EFFECT_PARALYSIS) then
		return 0
	end
	
	local addBPPoint = BASE_RECOVERY_POINT
	if safe == 1 then
		addBPPoint = SAFE_ZONE_RECOVERY_POINT
	end
	
	if CheckEffect(lpObj, EFFECT_CHRISTMAS7) then
		addBPPoint = EVENT_RECOVERY_POINT
		if safe == 1 then
			addBPPoint = EVENT_SAFE_ZONE_RECOVERY_POINT
		end
	end
	
    local maxBP = lpObj.MaxBP + lpObj.AddBP
	local recoveryPercent = DEFAULT_RECOVERY_PERCENT

	if lpObj.Class == CLASS_DK then
		recoveryPercent = DK_RECOVERY_PERCENT
	end

    local recoveryBP = addBPPoint + (maxBP * recoveryPercent / PERCENT_DIVISOR)
	
	if mode == 0 then
		if (GetTickCount() - lpObj.BPAutoRecuperationTime) > INACTIVITY_TIME_MS then
			recoveryBP = recoveryBP + (maxBP * INACTIVITY_RECOVERY_PERCENT / PERCENT_DIVISOR)
		end
	end
	
	recoveryBP = recoveryBP + (maxBP * (lpObj.BPRecoveryRate + lpObj.EffectOption.AddBPRecoveryRate) / PERCENT_DIVISOR)
	recoveryBP = recoveryBP + lpObj.BPRecovery + lpObj.EffectOption.AddBPRecovery
			
	return math.floor(recoveryBP)
end

return AutoRecuperationModule