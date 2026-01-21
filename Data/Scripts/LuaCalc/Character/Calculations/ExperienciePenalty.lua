murequire("Define.lua")

local ExperiencieModule = {}

local function GetPenaltyMonsterAddLevel(lpTarget)
    if lpTarget.Map == MAP_KARDAMAHAL_TEMPLE then
        --LogAdd(LOG_RED, string.format("[ExpPenalty] Monster in KardamaHal Temple - No penalty applied for monster %d", lpTarget.Index))
        return 600
    end
    --LogAdd(LOG_RED, string.format("[ExpPenalty] No special map - No penalty applied for monster %d", lpTarget.Index))
    return 0
end

function ExperiencieModule.calculate(aIndex, bIndex)
    local lpObj = GetUser(aIndex)
    if not lpObj then
        --LogAdd(LOG_RED, string.format("[ExpPenalty 1] Invalid player index %d", aIndex))
        return 1.0
    end

    local lpTarget = GetUser(bIndex)
    if not lpTarget then
        --LogAdd(LOG_RED, string.format("[ExpPenalty 2] Invalid target index %d", bIndex))
        return 1.0
    end

    local totalLevel = (lpObj.Level or 0) + (lpObj.MasterLevel or 0)
    local monsterLevel = lpTarget.Level or 0
	--LogAdd(LOG_RED, string.format("[ExpPenalty] Calculating penalty for Char:[%s][%s] TotalLevel:%d | Monster:[%d] Level:%d", lpObj.Account, lpObj.Name, totalLevel, bIndex, monsterLevel))
    local offset = GetPenaltyMonsterAddLevel(lpTarget)
    if offset <= 0 then
		--LogAdd(LOG_RED, string.format("[ExpPenalty] No penalty applied for monster %d (offset %d)", bIndex, offset))
        return 1.0
    end

    local levelDiff = monsterLevel + offset - totalLevel	-- totalLevel - (monsterLevel + offset) -> inverso, por si es al revez de la data oficial
	if levelDiff <= 0 then
	   --LogAdd(LOG_RED, string.format("[ExpPenalty] No penalty - Char:[%s][%s] TotalLevel:%d | MonsterLevel:%d Offset:%d | Diff:%d",lpObj.Account, lpObj.Name, totalLevel, monsterLevel, offset, levelDiff))
        return 1.0
	end
	
    local penalty = math.min(levelDiff * 0.10, 0.70)
	
	--LogAdd(LOG_BLACK, string.format("[ExpPenalty] Char:[%s][%s] TotalLevel:%d", lpObj.Account, lpObj.Name, totalLevel))
	--LogAdd(LOG_BLACK, string.format("[ExpPenalty] Monster:[%d] Level:%d Offset:%d", bIndex, monsterLevel, offset))
	--LogAdd(LOG_BLACK, string.format("[ExpPenalty] LevelDiff:%d", levelDiff))
	--LogAdd(LOG_BLACK, string.format("[ExpPenalty] FinalPenalty: %.2f", 1.0 - penalty))

    return 1.0 - penalty
end

LogAdd(LOG_RED, "[ExpPenalty] ExperiencieModule loaded")
return ExperiencieModule
