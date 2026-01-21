murequire("Define.lua")

local DeathModule = {}

function DeathModule.calculate(aIndex,bIndex)

	local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0
    end
	
	local lpTarget = GetUser(bIndex)
    if not lpTarget then
        return 0
    end
	
	local pk_level = lpObj.PKLevel
	
	if(CheckEffect(lpObj,EFFECT_TALISMAN_OF_GUARDIAN) == true and pk_level <= 3 and CheckDuel(lpObj,lpTarget) == false) then
		return 0,0
	end
	
	local oType = lpObj.Type
	local tType = lpTarget.Type
	
	local enable_drop_items = 0
	if(enable_drop_items == 1) then

		local itemdrop = 1
		
		if(pk_level == 2) then
			itemdrop = math.random(0, 31)
		elseif(pk_level == 3) then
			itemdrop = math.random(0, 15)
		elseif(pk_level == 4) then
			itemdrop = math.random(0, 3)
		elseif(pk_level == 5) then
			itemdrop = math.random(0, 1)
		elseif(pk_level == 6) then
			 itemdrop = (math.random(0, 99) >= 90) and 1 or 0
		else
			 itemdrop = math.random(0, 63)
		end
		
		if (tType == OBJECT_USER and oType == OBJECT_USER and pk_level <= 3) then
			itemdrop = 1
		elseif(tType == OBJECT_MONSTER and oType == OBJECT_USER and pk_level <= 3) then
			itemdrop = 1
		end
		
		if(tType == OBJECT_USER and oType == OBJECT_USER and CheckDuel(lpObj,lpTarget) == true) then
			itemdrop = 1
		end
		
		if(itemdrop == 0) then
		
			local dropresult = false
			
			if(pk_level >= 4) then	-- PK users drop equipped items
				local count = 24	-- number of attempts to drop an equipment item
				
				while count ~= 0 do
					count = count - 1
					local number = math.random(1, INVENTORY_WEAR_SIZE)
					
					local item = lpObj.Inventory[number]
			
					if item:IsItem() == true then
			
						--LogAdd(LOG_BLACK,string.format("[%s][%s] User Die Equipment Item Drop, ItemName:%s",lpObj.Account, lpObj.Name, item:GetName()))
		
						if CGItemDropRecv(lpObj,number,lpObj.X,lpObj.Y, true) == true then
							dropresult = true
							--LogAddTD(string.format("[%s][%s] User Die Equipment Item Drop Success",lpObj.Account, lpObj.Name))
							break
						end
			
						--LogAdd(LOG_BLACK,string.format("[%s][%s] User Die Equipment Item Drop Fail",lpObj.Account, lpObj.Name))
					end
				end
			end
			
			if dropresult == false then	-- PK users drop items in the inventory
				local maxSlot = INVENTORY_SIZE - INVENTORY_WEAR_SIZE;
				local count = maxSlot
		
				while count ~= 0 do
					count = count - 1
					local number = math.random(1, maxSlot) + INVENTORY_WEAR_SIZE
		
					local item = lpObj.Inventory[number]
					local itemType = item.m_Index
					local itemLevel = item.m_Level
		
					if itemType >= GET_ITEM(13, 20) and (itemLevel >= 1 and itemLevel <= 2) then
						goto continue
					end
		
					if item:IsPentagramItem() or item:IsPentagramJewel() then
						goto continue
					end
					
					--LogAdd(LOG_RED,string.format("[%s][%s] User Die Inven Item Drop, ItemName:%s",lpObj.Account, lpObj.Name, item:GetName()))
		
					if CGItemDropRecv(lpObj,number,lpObj.X,lpObj.Y, true) == true then
						dropresult = true
						--LogAdd(LOG_RED,string.format("[%s][%s] User Die Inven Item Drop Success",lpObj.Account, lpObj.Name))
						break
					end
		
					--LogAdd(LOG_RED,string.format("[%s][%s] User Die Inven Item Drop False",lpObj.Account, lpObj.Name))
		
					::continue::
				end
			end
		end
	
	end
	
	--LogAdd(LOG_RED,string.format('[DEATH_PENALTY] [name:%s] -> [name:%s]',lpObj.Name,lpTarget.Name))
	
	local decexp = 0
	
	if(tType ~= OBJECT_USER or oType ~= OBJECT_USER) then
	
		local enable_lose_exp = 0 
		if(enable_lose_exp == 1) then
			
			local function GetNormalDieDecExpRate(level, pk)
				if level <= 10 then
					return 0
				end

				if level <= 150 then
					if pk == 2 then return 20
					elseif pk == 3 then return 10
					elseif pk == 4 then return 50
					elseif pk == 5 then return 100
					elseif pk >= 6 then return 200
					else return 20 end
				elseif level <= 220 then
					if pk == 2 or pk == 3 then return 10
					elseif pk == 4 then return 50
					elseif pk == 5 then return 100
					elseif pk >= 6 then return 200
					else return 10 end
				else
					if pk == 2 or pk == 3 then return 10
					elseif pk == 4 then return 50
					elseif pk == 5 then return 100
					elseif pk >= 6 then return 200
					else return 10 end
				end
			end
		
			local function GetDieDecExpRate(pk_level)

				local pk = pk_level

				if pk <= 3 then
					return 10
				elseif pk == 4 then
					return 50
				elseif pk == 5 then
					return 100
				elseif pk >= 6 then
					return 200
				end

				return 0
			end
			
			local nextExp = lpObj.NextExperience

			local subexp = 0
			local decexprate = 0

			local tmpPKLevel = 3

			if lpObj.PartyNumber < 0 or GetPKPartyPenalty(lpObj) < 5 then
				tmpPKLevel = pk_level
			else
				tmpPKLevel = GetPKPartyPenalty(lpObj)
			end
			
			local isEvolutionLevel = CheckMasterLevel(lpObj) or CheckEnhanceLevel(lpObj) or CheckAbilityLevel(lpObj)

			if isEvolutionLevel then
				nextExp = lpObj.MasterNextExperience
				decexprate = GetDieDecExpRate(pk_level)
			else
				decexprate = GetNormalDieDecExpRate(lpObj.Level, tmpPKLevel)
			end
			
			LogAdd(LOG_BLACK,string.format("[%s][%s] Death reduces Experience me:%d - ne:%d", lpObj.Account, lpObj.Name, math.floor(lpObj.MasterExperience), math.floor(lpObj.Experience)))
			LogAdd(LOG_BLACK,string.format("[%s][%s] Death reduces Experience mne:%d - nne:%d", lpObj.Account, lpObj.Name, math.floor(lpObj.MasterNextExperience), math.floor(lpObj.NextExperience)))
		
			if decexprate > 0 then
				decexp = (nextExp * decexprate) / 1000
			end

			if isEvolutionLevel then
				subexp = lpObj.MasterExperience - decexp
			else
				subexp = lpObj.Experience - decexp
			end

			if not nextExp or subexp < 0 then
				subexp = 0
			end

			LogAdd(LOG_BLACK,string.format("[%s][%s] Death reduces Experience %d - %d - %d", lpObj.Account, lpObj.Name, math.floor(subexp), math.floor(decexp),decexprate))
			
			if isEvolutionLevel then
				lpObj.MasterExperience = math.floor(subexp);
			else
				lpObj.Experience = math.floor(subexp);
			end
		end
		
		local enable_lose_zen = 0
		if(enable_lose_zen == 1 and lpObj.Level > 10) then
		
			local iDownMoneyRate = 4
		
			deczen = (iDownMoneyRate * lpObj.Money) / 100
			
			gObjCharacterReduceZen(lpObj,math.floor(deczen),false,false)
			
			GDWareHouseReducePenaltyMoney(lpObj,iDownMoneyRate);

		end
	end
	
	return math.floor(decexp)
end

return DeathModule