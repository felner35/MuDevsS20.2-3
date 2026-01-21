murequire("Define.lua")

local GENERIC_PHYSICAL_SKILLS = {
    [SKILL_FALLING_SLASH] = true, [SKILL_LUNGE] = true, [SKILL_UPPERCUT] = true,
    [SKILL_CYCLONE] = true, [SKILL_SLASH] = true, [SKILL_TWISTING_SLASH] = true,
    [SKILL_RAGEFUL_BLOW] = true, [SKILL_DEATH_STAB] = true, [SKILL_CRESCENT_MOON_SLASH] = true,
    [SKILL_STAR_FALL] = true, [SKILL_IMPALE] = true, [SKILL_FIRE_BREATH] = true,
    [SKILL_ICE_ARROW] = true, [SKILL_PENETRATION] = true, [SKILL_FIRE_SLASH] = true,
    [SKILL_POWER_SLASH] = true, [SKILL_SPIRAL_SLASH] = true, [SKILL_FROZEN_STAB] = true,
    [SKILL_SWORD_SLASH] = true, [SKILL_CHARGE] = true, [SKILL_BLOOD_STORM] = true,
    [SKILL_SWORD_INERTIA] = true, [SKILL_BAT_FLOCK] = true, [SKILL_PIERCE_ATTACK] = true,
    [SKILL_MAGICAL_SHOT] = true, [SKILL_SHININ_BRID] = true, [SKILL_DRAGON_VIOLENT] = true,
    [SKILL_SPEAR_STORM] = true, [SKILL_REFLECTION_BARRIER] = true, [SKILL_MARVEL_BURST] = true,
    [SKILL_UNLEASH_MARVEL] = true, [SKILL_ULTIMATE_FORCE] = true, [SKILL_CHARGE_SLASH] = true,
    [SKILL_WINDGLAIVE] = true, [SKILL_BLADESTORM] = true, [SKILL_ILLUSION_AVATAR_ATTACK] = true,
}

local DL_FORCE_SKILLS = {
    [SKILL_FORCE] = true, [SKILL_FIRE_BURST] = true, [SKILL_EARTHQUAKE] = true,
    [SKILL_ELECTRIC_SPARK] = true, [SKILL_FIRE_BLAST] = true, [SKILL_FIRE_SCREAM] = true,
    [SKILL_BIRDS] = true, [SKILL_SPIRIT_BLAST] = true,
}

local function handleGenericPhysicalDamage(ctx)
    local MountIndex = GetMountIndex(ctx.lpObj)
    if (ctx.skill ~= SKILL_IMPALE or MountIndex == GET_ITEM(13, 2) or MountIndex == GET_ITEM(13, 3) or MountIndex == GET_ITEM(13, 37)) then
        if (ctx.oClass == CLASS_DK) then
            return (ctx.InitDamage * ctx.lpObj.DKDamageMultiplierRate) / 100
		elseif (ctx.oClass == CLASS_SL) then
            return (ctx.InitDamage * ctx.lpObj.SLDamageMultiplierRate) / 100
        elseif (ctx.oClass == CLASS_KM) then
            return (ctx.InitDamage * ctx.lpObj.KMDamageMultiplierRate) / 100
        elseif (ctx.oClass == CLASS_LM) then
            return (ctx.InitDamage * ctx.lpObj.LMDamageMultiplierRate) / 100
        elseif (ctx.oClass == CLASS_IK) then
            return (ctx.InitDamage * ctx.lpObj.IKDamageMultiplierRate) / 100
        else
            return (ctx.InitDamage * 200) / 100
        end
    end
    return ctx.InitDamage
end

local function handleDLForceDamage(ctx)
    return (ctx.InitDamage * ctx.lpObj.DLDamageMultiplierRate) / 100
end

local SKILL_DAMAGE_HANDLERS = {
    [SKILL_PLASMA_STORM] = function(ctx)
        local addDamageByLevel = 0
        if (ctx.oLevel > 300) then
            addDamageByLevel = (ctx.oLevel - 300) + ctx.oMasterLevel
        end
        return (ctx.InitDamage * (200 + (addDamageByLevel / 5))) / 100
    end,
    [SKILL_CHAIN_LIGHTNING] = function(ctx)
        local damagePercent = 100
        if (ctx.count == 2) then damagePercent = 70
        elseif (ctx.count == 3) then damagePercent = 50 end
        return (ctx.InitDamage * damagePercent) / 100
    end,
    [SKILL_RAKLION_SELUPAN1] = function(ctx) return (ctx.InitDamage * 200) / 100 end,
    [SKILL_RAKLION_SELUPAN2] = function(ctx) return (ctx.InitDamage * 220) / 100 end,
    [SKILL_RAKLION_SELUPAN3] = function(ctx) return (ctx.InitDamage * 230) / 100 end,
    [SKILL_RAKLION_SELUPAN4] = function(ctx) return (ctx.InitDamage * 250) / 100 end,
    [SKILL_LARGE_RING_BLOWER] = function(ctx) return (ctx.InitDamage * ctx.lpObj.RFDamageMultiplierRate[1]) / 100 end,
    [SKILL_UPPER_BEAST] = function(ctx) return (ctx.InitDamage * ctx.lpObj.RFDamageMultiplierRate[1]) / 100 end,
    [SKILL_PHOENIX_SHOT] = function(ctx) return (ctx.InitDamage * ctx.lpObj.RFDamageMultiplierRate[1]) / 100 end,
    [SKILL_CHAIN_DRIVER] = function(ctx)
        local damage = (ctx.InitDamage + (ctx.Vitality / 10))
        return (damage * ctx.lpObj.RFDamageMultiplierRate[1]) / 100
    end,
    [SKILL_DARK_SIDE] = function(ctx)
        local damage = (ctx.InitDamage + (ctx.Dexterity / 8) + (ctx.Energy / 10))
        return (damage * ctx.lpObj.RFDamageMultiplierRate[2]) / 100
    end,
    [SKILL_DRAGON_LORE] = function(ctx)
        local damage = (ctx.InitDamage + (ctx.Energy / 10))
        return (damage * ctx.lpObj.RFDamageMultiplierRate[2]) / 100
    end,
    [SKILL_DRAGON_SLAYER] = function(ctx)
        local damage = (ctx.InitDamage * ctx.lpObj.RFDamageMultiplierRate[2]) / 100
        if (ctx.tType == OBJECT_USER) then
            damage = ((damage + 100) * 3)
        end
        return damage
    end,
    [SKILL_CHARGE] = function(ctx) return (ctx.InitDamage * (150 + ctx.lpObj.RFDamageMultiplierRate[1])) / 100 end,
    [SKILL_SPIRIT_HOOK] = function(ctx)
        local damage = (ctx.InitDamage + (ctx.Energy / 10))
        return (damage * ctx.lpObj.RFDamageMultiplierRate[1]) / 100
    end,
    [SKILL_SHININGPEAK] = function(ctx) return (ctx.InitDamage * ((ctx.lpObj.GLDamageChastisementRate + ctx.lpObj.GLDamageAttackRageRate) * 0.8) / 100) end,
    [SKILL_HARSH_STRIKE] = function(ctx)
        local damage = (ctx.InitDamage * ctx.lpObj.GLDamageChastisementRate) / 100
        if (ctx.count == 2) then damage = damage * 1.1
        elseif (ctx.count == 3) then damage = damage * 0.6 end
        return damage
    end,
    [SKILL_BRECHE] = function(ctx)
        local damage = (ctx.InitDamage * ctx.lpObj.GLDamageChastisementRate) / 100
        return (damage * 0.5)
    end,
    [SKILL_WILDBREATH] = function(ctx) return (ctx.InitDamage * ctx.lpObj.GLDamageChastisementRate) / 100 end,
    [SKILL_SPIN_STEP] = function(ctx)
        local damage = (ctx.InitDamage * ctx.lpObj.GLDamageAttackRageRate) / 100
        SkillSpinStepExplosion(ctx.lpObj, ctx.lpTarget, ctx.skill, damage * 0.7)
        return damage
    end,
    [SKILL_MAGIC_PIN] = function(ctx)
        local damage = (ctx.InitDamage * ctx.lpObj.GLDamageAttackRageRate) / 100
        if (ctx.count == 1) then damage = damage * 0.8
        elseif (ctx.count == 2) then damage = damage * 1.0
        elseif (ctx.count == 3) then
            damage = damage * 1.1
            GCSkillAttackSend(ctx.lpObj, SKILL_MAGIC_PIN_EXPLOSION, ctx.lpTarget, 1)
        end
        return damage
    end,
    [SKILL_FIRE_BLOW] = function(ctx)
        if (ctx.oClass == CLASS_DL or ctx.oClass == CLASS_MG or ctx.oClass == CLASS_RF) then return ctx.InitDamage * 2
        else return ctx.InitDamage * (ctx.Energy / 10 + 200) / 100 end
    end,
    [SKILL_SWORD_BLOW] = function(ctx) return ctx.InitDamage * (ctx.Energy / 10 + 200) / 100 end,
    [SKILL_ICE_BLOOD] = function(ctx)
        local damage
        if (ctx.oClass == CLASS_DL or ctx.oClass == CLASS_MG or ctx.oClass == CLASS_RF) then
            damage = ctx.InitDamage * 2
            if (ctx.oClass == CLASS_MG and ctx.lpObj.SkillExplosionCount >= 3 and CheckEffectByGroup(ctx.lpObj, EFFECT_GROUP_MAGIC_GLADIADOR_CHARGE) == 1) then
                SkillMagicGladiatorExplosion(ctx.lpObj, SKILL_ICE_BLOOD_EXPLOSION, damage * 0.7)
            end
        else
            damage = ctx.InitDamage * (ctx.Energy / 10 + 200) / 100
        end
        AddEffect(ctx.lpTarget, 0, EFFECT_FROZEN_STAB, 10, 0, 0, 0, 0, 0, 0, 0, ctx.aIndex, 6)
        return damage
    end,
    [SKILL_FIRE_BLOOD] = function(ctx)
        local damage
        if (ctx.oClass == CLASS_DL or ctx.oClass == CLASS_MG or ctx.oClass == CLASS_RF) then
            damage = ctx.InitDamage * 2
            if (ctx.oClass == CLASS_MG and ctx.lpObj.SkillExplosionCount >= 3 and CheckEffectByGroup(ctx.lpObj, EFFECT_GROUP_MAGIC_GLADIADOR_CHARGE) == 1) then
                SkillMagicGladiatorExplosion(ctx.lpObj, SKILL_FIRE_BLOOD_EXPLOSION, damage * 0.7)
            end
        else
            damage = ctx.InitDamage * (ctx.Energy / 10 + 200) / 100
        end
        local effectDMG = (ctx.Strength * 0.1)
        AddEffect(ctx.lpTarget, 0, EFFECT_DRAGON_ROAR_ENHANCED, 10, ctx.aIndex, 1, SET_NUMBERHW(effectDMG), SET_NUMBERLW(effectDMG), 0, 0, 0, ctx.aIndex, 6)
        return damage
    end,
    [SKILL_WIND_SOUL] = function(ctx) return ctx.InitDamage * (ctx.Energy / 25 + 200) / 100 end,
    [SKILL_DARK_PHOENIX_SHOT] = function(ctx) return ctx.InitDamage * (ctx.Dexterity / 10 + 50) / 100 end,
    [SKILL_CHAOS_BLADE] = function(ctx)
        local damage = ctx.InitDamage * (ctx.Strength / 10 + 50) / 100
        if (ctx.lpObj.SkillExplosionCount >= 3 and CheckEffectByGroup(ctx.lpObj, EFFECT_GROUP_MAGIC_GLADIADOR_CHARGE) == 1) then
            SkillMagicGladiatorExplosion(ctx.lpObj, SKILL_CHAOS_BLADE_EXPLOSION, damage * 0.7)
        end
        return damage
    end,
    [SKILL_HARVOK_SPEAR] = function(ctx)
        local damage = ctx.InitDamage * (ctx.Energy / 25 + 200) / 100
        if (ctx.lpObj.SkillExplosionCount >= 3 and CheckEffectByGroup(ctx.lpObj, EFFECT_GROUP_MAGIC_GLADIADOR_CHARGE) == 1) then
            SkillMagicGladiatorExplosion(ctx.lpObj, SKILL_HAVOK_SPEAR_NOVA, damage * 0.7)
        end
        return damage
    end,
    [SKILL_OVERSTING] = function(ctx)
        local damage = (ctx.InitDamage * ctx.lpObj.GLDamageAttackRageRate) / 100
        return damage / ctx.lpObj.RageFighterSkillCount
    end,
	[SKILL_RUNE_SPHERE] = function(ctx)
		local damage = (ctx.InitDamage * ctx.lpObj.RWDamageMultiplierRate) / 100
        return damage
	end,
	[SKILL_RUNE_PRAISE] = function(ctx)
		local damage = (ctx.InitDamage * ctx.lpObj.RWDamageMultiplierRate) / 100
        return damage
	end,
}

function SkillDamageProc(aIndex, bIndex, skill, count, combo, InitDamage)

    local lpObj = GetUser(aIndex)
    local lpTarget = GetUser(bIndex)

    if not lpObj or not lpTarget then
        return InitDamage
    end

    local context = {
        lpObj = lpObj,
        lpTarget = lpTarget,
        aIndex = aIndex,
        bIndex = bIndex,
        skill = skill,
        count = count,
        combo = combo,
        InitDamage = InitDamage,
        oClass = lpObj.Class,
        oLevel = lpObj.Level,
        oMasterLevel = lpObj.MasterLevel,
        Strength = lpObj.Strength + lpObj.AddStrength,
        Dexterity = lpObj.Dexterity + lpObj.AddDexterity,
        Vitality = lpObj.Vitality + lpObj.AddVitality,
        Energy = lpObj.Energy + lpObj.AddEnergy,
        tType = lpTarget.Type,
    }

    local handler = SKILL_DAMAGE_HANDLERS[skill]

    if handler then
        return handler(context)
    elseif GENERIC_PHYSICAL_SKILLS[skill] then
        return handleGenericPhysicalDamage(context)
    elseif DL_FORCE_SKILLS[skill] then
        return handleDLForceDamage(context)
    end

    return InitDamage
end

local SKILL_DIVISORS = {

    [SKILL_UPPER_BEAST] = 2, [SKILL_DARK_SIDE] = 2, [SKILL_HARSH_STRIKE] = 2,
    [SKILL_FIRE_BLOW] = 2, [SKILL_SOUL_SAKER] = 2, [SKILL_FOCUS_SHOT] = 2,
    [SKILL_FIRE_BEAST] = 2, [SKILL_AQUA_BEAST] = 2, [SKILL_ICE_BLOOD] = 2,
    [SKILL_FIRE_BLOOD] = 2, [SKILL_DARK_BLAST] = 2, [SKILL_METEOR_STRIKE_MG] = 2,
    [SKILL_WIND_SOUL] = 2, [SKILL_DARK_PHOENIX_SHOT] = 2, [SKILL_SWORD_BLOW] = 2,
    [SKILL_SHOCK_BLAST] = 2, [SKILL_BAT_FLOCK] = 2, [SKILL_METEOR_STRIKE] = 2,
    [SKILL_METEOR_STORM] = 2, [SKILL_MAGICAL_SHOT] = 2, [SKILL_SHININ_BRID] = 2,
    [SKILL_DRAGON_VIOLENT] = 2, [SKILL_MARVEL_BURST] = 2, [SKILL_CHARGE_SLASH] = 2,
    [SKILL_WINDGLAIVE] = 2, [SKILL_ILLUSION_AVATAR_ATTACK] = 2,[SKILL_RUNE_SPHERE]=2,

    [SKILL_MAGIC_PIN] = 3, [SKILL_SPEAR_STORM] = 3, [SKILL_ULTIMATE_FORCE] = 3,
    [SKILL_RAINING_ARROW] = 3, [SKILL_HOLY_BOLT] = 3, [SKILL_BLADESTORM] = 3,
    [SKILL_OVERSTING] = 3,

    [SKILL_LARGE_RING_BLOWER] = 4, [SKILL_CHAIN_DRIVER] = 4, [SKILL_DRAGON_LORE] = 4,
    [SKILL_SPIRIT_HOOK] = 4, [SKILL_PIERCE_ATTACK] = 4, [SKILL_RED_STORM] = 4,
    [SKILL_ICE_BREAK] = 4, [SKILL_ICE_BLAST] = 4, [SKILL_BURSTING_FLARE] = 4,
	[SKILL_RUNE_PRAISE] = 4,

    [SKILL_CHAOS_BLADE] = 5, [SKILL_HARVOK_SPEAR] = 5, [SKILL_DEATH_SCYTHE] = 5,
    [SKILL_WILDBREATH] = 5,
}

function DamageVisualSplit(aIndex, bIndex, count, skill, effect)
     local divisor = SKILL_DIVISORS[skill]

    if not divisor then
        return -1
    end

    local bVal = (count % divisor)
	
    return (bVal == 0) and 0x20 or 0x10
end

local MAGIC_CLASSES = {
	[CLASS_DW] = true, [CLASS_MG] = true, [CLASS_SU] = true,
	[CLASS_RW] = true, [CLASS_GC] = true, [CLASS_KM] = true,
	[CLASS_LM] = true, [CLASS_AL] = true,
}

local SU_CURSED_SKILLS = {
	[SKILL_SAHAMUTT] = true, [SKILL_NEIL] = true,
	[SKILL_GHOST_PHANTOM] = true, [SKILL_DEATH_SCYTHE] = true,
}

local PHYSICAL_SKILL_EXCEPTIONS = {
	[SKILL_FALLING_SLASH] = true, [SKILL_LUNGE] = true, [SKILL_UPPERCUT] = true,
	[SKILL_CYCLONE] = true, [SKILL_SLASH] = true, [SKILL_TWISTING_SLASH] = true,
	[SKILL_IMPALE] = true, [SKILL_FIRE_SLASH] = true, [SKILL_POWER_SLASH] = true,
	[SKILL_SPIRAL_SLASH] = true, [SKILL_SWORD_SLASH] = true, [SKILL_BLOOD_STORM] = true,
	[SKILL_CHAOS_BLADE] = true, [SKILL_FIRE_BLOOD] = true,
}

function GetSkillDamageTypeBYClass(aIndex, skill)

	local lpObj = GetUser(aIndex)
    if not lpObj then
        return SKILL_DAMAGE_PHYSI
    end
    
	local Class = lpObj.Class

	if skill == SKILL_PLASMA_STORM then
		return SKILL_DAMAGE_FENRIR
	end
    
	if Class == CLASS_SU and SU_CURSED_SKILLS[skill] then
		return SKILL_DAMAGE_CURSED
	end
    
	if MAGIC_CLASSES[Class] then
		if skill ~= SKILL_NONE and not PHYSICAL_SKILL_EXCEPTIONS[skill] then
			return SKILL_DAMAGE_WIZARD
		end
	end

	return SKILL_DAMAGE_PHYSI
end

local MANA_SHIELD_RATES_BY_CLASS = {
    [CLASS_DW] = 100, [CLASS_DK] = 100, [CLASS_FE] = 100,
    [CLASS_MG] = 100, [CLASS_DL] = 100, [CLASS_SU] = 100,
    [CLASS_RF] = 100, [CLASS_GL] = 100, [CLASS_RW] = 100,
    [CLASS_SL] = 100, [CLASS_GC] = 100, [CLASS_KM] = 100,
    [CLASS_LM] = 100, [CLASS_IK] = 100, [CLASS_AL] = 100,
}

function SkillManaShield(aIndex, bIndex, SkillIndex)	-- SKILL_MANA_SHIELD
	
	local PERCENT_DIVISOR = 100
   
    local VALUE_BASE = 10
    local DEXTERITY_DIVISOR = 50
    local ENERGY_DIVISOR_FOR_VALUE = 200
    local MAX_RATE = 50
    local DURATION_BASE = 60
    local ENERGY_DIVISOR_FOR_DURATION = 40
    local DEFAULT_RATE = 100

    local lpObj = GetUser(aIndex)
    local lpTarget = GetUser(bIndex)

    if not lpObj or not lpTarget then
        return 0, 0, 0
    end
	
	local dexterity = lpObj.Dexterity + lpObj.AddDexterity
	local energy = lpObj.Energy + lpObj.AddEnergy

	local value1 = VALUE_BASE + (dexterity / DEXTERITY_DIVISOR) + (energy / ENERGY_DIVISOR_FOR_VALUE)
    value1 = value1 + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_MANA_SHIELD_IMPROVED)
	value1 = math.min(value1, MAX_RATE)
	
	local valueRate = DEFAULT_RATE
	if lpTarget.Type == OBJECT_USER then
		valueRate = MANA_SHIELD_RATES_BY_CLASS[lpTarget.Class] or DEFAULT_RATE
	end
	value1 = (value1 * valueRate) / PERCENT_DIVISOR
	
	local value2 = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_MANA_SHIELD_MASTERED)

	local count = DURATION_BASE + (energy / ENERGY_DIVISOR_FOR_DURATION) + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_MANA_SHIELD_ENHANCED)
	
	return value1, value2, count
end

function SkillHeal(aIndex, bIndex, SkillIndex, SkillGroup)	-- SKILL_HEAL

    local VALUE_BASE = 5
    local ENERGY_DIVISOR = 5
    local PERCENT_DIVISOR = 100

    local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0 
    end

	local energy = lpObj.Energy + lpObj.AddEnergy

	local value = VALUE_BASE + (energy / ENERGY_DIVISOR)

	value = value + (value * GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_HEAL_IMPROVED)) / PERCENT_DIVISOR
	
	value = value + GetEnhanceSkillValue(lpObj, ENHANCE_SKILL_ADD_HEAL_ENHANCE, SkillGroup)
	
	value = value + lpObj.SetOptionIncHealEffect

	return value
end

local GREATER_DEFENSE_RATES_BY_CLASS = {
    [CLASS_DW] = 100, [CLASS_DK] = 100, [CLASS_FE] = 100,
    [CLASS_MG] = 100, [CLASS_DL] = 100, [CLASS_SU] = 100,
    [CLASS_RF] = 100, [CLASS_GL] = 100, [CLASS_RW] = 100,
    [CLASS_SL] = 100, [CLASS_GC] = 100, [CLASS_KM] = 100,
    [CLASS_LM] = 100, [CLASS_IK] = 100, [CLASS_AL] = 100,
}

function SkillGreaterDefense(aIndex, bIndex, SkillIndex, SkillGroup)	-- SKILL_GREATER_DEFENSE

	local DEFAULT_RATE = 100

    local VALUE_BASE = 2
    local ENERGY_DIVISOR = 8
    local PERCENT_DIVISOR = 100
    local DURATION_BASE = 60
    local FINAL_MULTIPLIER = 2
   
    local lpObj = GetUser(aIndex)
    local lpTarget = GetUser(bIndex)

    if not lpObj or not lpTarget then
        return 0, 0
    end

    local energy = lpObj.Energy + lpObj.AddEnergy

	local value = VALUE_BASE + (energy / ENERGY_DIVISOR)
	value = value + (value * GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_GREATER_DEFENSE_IMPROVED)) / PERCENT_DIVISOR
	value = value + (value * GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_GREATER_DEFENSE_ENHANCED)) / PERCENT_DIVISOR
	value = value + GetEnhanceSkillValue(lpObj, ENHANCE_SKILL_ADD_GREATER_DEFENSE_ENHANCE, SkillGroup)

	if lpObj.SetOptionGreaterDefence > 0 then
		value = value + (value * lpObj.SetOptionGreaterDefence) / PERCENT_DIVISOR
	end
	
    local valueRate = DEFAULT_RATE
    if lpTarget.Type == OBJECT_USER then
        valueRate = GREATER_DEFENSE_RATES_BY_CLASS[lpTarget.Class] or DEFAULT_RATE
    end

	value = (value * valueRate) / PERCENT_DIVISOR
	
	local count = DURATION_BASE + GetMasterSkillLevel(lpObj, MASTER_SKILL_ADD_GREATER_DEFENSE_ENHANCED)
	value = value * FINAL_MULTIPLIER

	return value, count
end

local GREATER_DAMAGE_RATES_BY_CLASS = {
    [CLASS_DW] = 100, [CLASS_DK] = 100, [CLASS_FE] = 100,
    [CLASS_MG] = 100, [CLASS_DL] = 100, [CLASS_SU] = 100,
    [CLASS_RF] = 100, [CLASS_GL] = 100, [CLASS_RW] = 100,
    [CLASS_SL] = 100, [CLASS_GC] = 100, [CLASS_KM] = 100,
    [CLASS_LM] = 100, [CLASS_IK] = 100, [CLASS_AL] = 100,
}

function SkillGreaterDamage(aIndex, bIndex, SkillIndex, SkillGroup)	-- SKILL_GREATER_DAMAGE

	local DEFAULT_RATE = 100
	
    local VALUE_BASE = 3
    local ENERGY_DIVISOR = 7
    local PERCENT_DIVISOR = 100
    local DURATION_BASE = 60
   
    local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0, 0
    end

    local energy = lpObj.Energy + lpObj.AddEnergy

	local value = VALUE_BASE + (energy / ENERGY_DIVISOR)
	
	value = value + (value * GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_GREATER_DAMAGE_IMPROVED)) / PERCENT_DIVISOR
	value = value + (value * GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_GREATER_DAMAGE_ENHANCED)) / PERCENT_DIVISOR
	value = value + GetEnhanceSkillValue(lpObj, ENHANCE_SKILL_ADD_GREATER_DAMAGE_ENHANCE, SkillGroup)

	if lpObj.SetOptionGreaterDamage > 0 then
		value = value + (value * lpObj.SetOptionGreaterDamage) / PERCENT_DIVISOR
	end

    local valueRate = DEFAULT_RATE
    if lpObj.Type == OBJECT_USER then
        valueRate = GREATER_DAMAGE_RATES_BY_CLASS[lpObj.Class] or DEFAULT_RATE
    end

	value = (value * valueRate) / PERCENT_DIVISOR
	
	local count = DURATION_BASE + GetMasterSkillLevel(lpObj, MASTER_SKILL_ADD_GREATER_DAMAGE_ENHANCED)
	
	return value, count
end

local GREATER_LIFE_RATES_BY_CLASS = {
    [CLASS_DW] = 100, [CLASS_DK] = 100, [CLASS_FE] = 100,
    [CLASS_MG] = 100, [CLASS_DL] = 100, [CLASS_SU] = 100,
    [CLASS_RF] = 100, [CLASS_GL] = 100, [CLASS_RW] = 100,
    [CLASS_SL] = 100, [CLASS_GC] = 100, [CLASS_KM] = 100,
    [CLASS_LM] = 100, [CLASS_IK] = 100, [CLASS_AL] = 100,
}

function SkillGreaterLife(aIndex, bIndex, SkillIndex) -- SKILL_GREATER_LIFE

	local DEFAULT_RATE = 100

    local VALUE_BASE = 12
    local VITALITY_DIVISOR = 100
    local ENERGY_DIVISOR_FOR_VALUE = 20
    local MAX_LIFE_RATE = 100
    local DURATION_BASE = 60
    local ENERGY_DIVISOR_FOR_DURATION = 10
	
    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local vitality = lpObj.Vitality + lpObj.AddVitality
    local energy = lpObj.Energy + lpObj.AddEnergy
    local skillEffect = GetSkillEffect(SkillIndex)
    local baseValue1 = VALUE_BASE + (vitality / VITALITY_DIVISOR) + (energy / ENERGY_DIVISOR_FOR_VALUE)
    baseValue1 = baseValue1 + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_GREATER_LIFE_IMPROVED)
    baseValue1 = math.min(baseValue1, MAX_LIFE_RATE)
    local value2 = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_GREATER_LIFE_ENHANCED)
    local value3 = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_GREATER_LIFE_MASTERED)
    local duration = DURATION_BASE + (energy / ENERGY_DIVISOR_FOR_DURATION)

    local function applyEffectToTarget(lpTarget)
        local targetIndex = lpTarget.Index 
        local valueRate = DEFAULT_RATE
		if lpTarget.Type == OBJECT_USER then
			valueRate = GREATER_LIFE_RATES_BY_CLASS[lpTarget.Class] or DEFAULT_RATE
		end
        local finalValue1 = (baseValue1 * valueRate) / 100
        AddEffect(lpTarget, 0, skillEffect, duration, finalValue1, value2, value3, 0, 0, 0, 0, aIndex, -1)
        GCSkillAttackSend(lpObj, SkillIndex, lpTarget, 1)
    end

    if IsParty(lpObj) then
        for i = 0, MAX_PARTY_USER, 1 do
            local cIndex = GetMemberIndex(lpObj, i)
            
            if OBJECT_RANGE(cIndex) then
                local lpTarget = GetUser(cIndex)

                if lpTarget 
                    and gObjCheckWarStatus(lpObj, lpTarget) ~= 1
                    and gObjCheckDuelStatus(lpObj, lpTarget) ~= 1
                    and CheckSkillRadio(lpObj, SkillIndex, lpObj.X,lpObj.Y,lpTarget.X,lpTarget.Y) ~= 0 then
                    applyEffectToTarget(lpTarget)
                end
            end
        end
    else
        applyEffectToTarget(lpObj)
    end
end

function SkillGreaterCriticalDamage(aIndex, bIndex, SkillIndex) -- SKILL_GREATER_CRITICAL_DAMAGE

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local energy = lpObj.Energy + lpObj.AddEnergy
    local skillEffect = GetSkillEffect(SkillIndex)

    local value1 = 5
    value1 = value1 + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_GREATER_CRITICAL_DAMAGE_IMPROVED)
    
    local count = 60 + (energy / 30)

    local function applyEffectToTarget(lpTarget)
        AddEffect(lpTarget, 0, skillEffect, count, value1, value1, 0, 0, 0, 0, 0, aIndex, -1)
        GCSkillAttackSend(lpObj, SkillIndex, lpTarget, 1)
    end

    if not IsParty(lpObj) then
        applyEffectToTarget(lpObj)
    else
        for i = 0, MAX_PARTY_USER, 1 do
            local cIndex = GetMemberIndex(lpObj, i)
            
            if OBJECT_RANGE(cIndex) then
                local lpTarget = GetUser(cIndex)

                if lpTarget 
                    and gObjCheckWarStatus(lpObj, lpTarget) ~= 1
                    and gObjCheckDuelStatus(lpObj, lpTarget) ~= 1
                    and CheckSkillRadio(lpObj, SkillIndex, lpObj.X, lpObj.Y, lpTarget.X, lpTarget.Y) ~= 0 then
                    
                    applyEffectToTarget(lpTarget)
                end
            end
        end
    end
end

 local REFLECT_RATES_BY_CLASS = {
    [CLASS_DW] = 100, [CLASS_DK] = 100, [CLASS_FE] = 100,
    [CLASS_MG] = 100, [CLASS_DL] = 100, [CLASS_SU] = 100,
    [CLASS_RF] = 100, [CLASS_GL] = 100, [CLASS_RW] = 100,
    [CLASS_SL] = 100, [CLASS_GC] = 100, [CLASS_KM] = 100,
    [CLASS_LM] = 100, [CLASS_IK] = 100, [CLASS_AL] = 100,
}

function SkillDamageReflect(aIndex, bIndex, SkillIndex) -- SKILL_DAMAGE_REFLECT

    local DEFAULT_RATE = 100
   
    local VALUE_BASE = 30
    local ENERGY_DIVISOR_FOR_VALUE = 42
    local MAX_REFLECT_RATE = 50
    local DURATION_BASE = 30
    local ENERGY_DIVISOR_FOR_DURATION = 25

    local lpObj = GetUser(aIndex)
    local lpTarget = GetUser(bIndex)

    if not lpObj or not lpTarget then return end

    local energy = lpObj.Energy + lpObj.AddEnergy
    
    local value = VALUE_BASE + (energy / ENERGY_DIVISOR_FOR_VALUE)
    value = math.min(value, MAX_REFLECT_RATE) -- Se usa math.min para un código más limpio.
    
    local valueRate = DEFAULT_RATE
    if lpTarget.Type == OBJECT_USER then
        valueRate = REFLECT_RATES_BY_CLASS[lpTarget.Class] or DEFAULT_RATE
    end

    value = (value * valueRate) / 100

    local count = DURATION_BASE + (energy / ENERGY_DIVISOR_FOR_DURATION)
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpTarget, 0, skillEffect, count, value, 0, 0, 0, 0, 0, 0, aIndex, -1)
end

function SkillSwordPower(aIndex, bIndex, SkillIndex) -- SKILL_SWORD_POWER

    local ATTACK_SPEED_BASE = 28
    local DURATION_BASE = 30
    local ENERGY_DIVISOR_FOR_DURATION = 60

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local magicDamage = GetFormulaSwordPowerMagicDamage(lpObj)
    local defense = GetFormulaSwordPowerDefenseRate(lpObj)
    --local attackSpeed = GetFormulaSwordPowerAttackSpeed(lpObj)
   
    local addEnhancedValue = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_SWORD_POWER_ENHANCED)
    
    local hpDecrease = 0
    if addEnhancedValue == 0 then
        hpDecrease = GetFormulaSwordPowerLifeReduction(lpObj)
    end
    
    local attackSpeed = ATTACK_SPEED_BASE + addEnhancedValue
    local count = DURATION_BASE + (energy / ENERGY_DIVISOR_FOR_DURATION)
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, count, magicDamage, defense, attackSpeed, hpDecrease, 0, 0, 0, -1, -1)
end

function SkillSwordPowerGetDefense(aIndex, Value, InitDefence) -- SKILL_SWORD_POWER

    local DEXTERITY_DIVISOR = 3
	
	local lpObj = GetUser(aIndex)
    if not lpObj then
        return InitDefence 
    end

    local dexterity = lpObj.Dexterity + lpObj.AddDexterity

    return InitDefence - (dexterity / DEXTERITY_DIVISOR * Value / 100)
end

function SkillSwordPowerGetPhysiDamage(aIndex, Value, InitDamageMin, InitDamageMax) -- SKILL_SWORD_POWER

    local MAX_RATE = 100
    local STAT_DIVISOR_MIN = 8
    local STAT_DIVISOR_MAX = 4
	
	local lpObj = GetUser(aIndex)
    if not lpObj then
        return InitDamageMin, InitDamageMax
    end

    Value = math.min(Value, MAX_RATE)
    
    local strength = lpObj.Strength + lpObj.AddStrength
    local dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local totalStats = strength + dexterity

    local finalDamageMin = InitDamageMin + (totalStats / STAT_DIVISOR_MIN * Value / 100)
    local finalDamageMax = InitDamageMax + (totalStats / STAT_DIVISOR_MAX * Value / 100)

    local masterValue = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_SWORD_POWER_MASTERED)
    finalDamageMin = finalDamageMin + masterValue
    finalDamageMax = finalDamageMax + masterValue
    
    return finalDamageMin, finalDamageMax
end

function SkillSwordPowerGetMagicDamage(aIndex, Value, InitDamageMin, InitDamageMax) -- SKILL_SWORD_POWER

    local MAX_RATE = 100
    local ENERGY_DIVISOR_MIN = 9
    local ENERGY_DIVISOR_MAX = 4
	
	local lpObj = GetUser(aIndex)
    if not lpObj then
        return InitDamageMin, InitDamageMax
    end

    Value = Value + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_SWORD_POWER_ENHANCED)
    Value = math.min(Value, MAX_RATE) 
	
    local energy = lpObj.Energy + lpObj.AddEnergy

    local finalDamageMin = InitDamageMin + (energy / ENERGY_DIVISOR_MIN * Value / 100)
    local finalDamageMax = InitDamageMax + (energy / ENERGY_DIVISOR_MAX * Value / 100)

    local masterValue = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_SWORD_POWER_MASTERED)
    finalDamageMin = finalDamageMin + masterValue
    finalDamageMax = finalDamageMax + masterValue
    
    return finalDamageMin, finalDamageMax
end

function SkillSwordPowerGetCurseDamage(aIndex, Value, InitDamageMin, InitDamageMax) -- SKILL_SWORD_POWER

    local MAX_RATE = 100
    local ENERGY_DIVISOR_MIN = 9
    local ENERGY_DIVISOR_MAX = 4
	
	local lpObj = GetUser(aIndex)
    if not lpObj then
        return InitDamageMin, InitDamageMax
    end

    Value = Value + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_SWORD_POWER_IMPROVED)
    Value = math.min(Value, MAX_RATE)
    
    local energy = lpObj.Energy + lpObj.AddEnergy

    local finalDamageMin = InitDamageMin + (energy / ENERGY_DIVISOR_MIN * Value / 100)
    local finalDamageMax = InitDamageMax + (energy / ENERGY_DIVISOR_MAX * Value / 100)

    local masterValue = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_SWORD_POWER_MASTERED)
    finalDamageMin = finalDamageMin + masterValue
    finalDamageMax = finalDamageMax + masterValue
    
    return finalDamageMin, finalDamageMax
end

function SkillSleep(aIndex, bIndex, SkillIndex) -- SKILL_SLEEP

    local RATE_BASE = 15
    local ENERGY_DIVISOR_FOR_RATE = 37
    local DURATION_BASE = 1
    local ENERGY_DIVISOR_FOR_DURATION = 250
    local MAX_DURATION = 5

    local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0, 0 
    end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local rate = RATE_BASE + (energy / ENERGY_DIVISOR_FOR_RATE)
    
    local spellBook = lpObj.Inventory[2]
    if spellBook then
        rate = rate + spellBook:GetBookSuccessRate()
    end
    
    rate = rate + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_SLEEP_IMPROVED)

    local count = DURATION_BASE + (energy / ENERGY_DIVISOR_FOR_DURATION)
    count = math.min(count, MAX_DURATION)
    
    return rate, count
end

function SkillLesserDefense(aIndex) -- SKILL_LESSER_DEFENSE

    local RATE_BASE = 32
    local ENERGY_DIVISOR_FOR_RATE = 50
    local VALUE_BASE = 12
    local ENERGY_DIVISOR_FOR_VALUE = 110
    local MAX_VALUE_RATE = 40
    local DURATION_BASE = 5
    local ENERGY_DIVISOR_FOR_DURATION = 300

    local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0, 0, 0, 0
    end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local rate = RATE_BASE + (energy / ENERGY_DIVISOR_FOR_RATE)
    
    local spellBook = lpObj.Inventory[2]
    if spellBook then
        rate = rate + spellBook:GetBookSuccessRate()
    end

    local value = VALUE_BASE + (energy / ENERGY_DIVISOR_FOR_VALUE)
    value = math.min(value, MAX_VALUE_RATE)
    
    local eValue = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_LESSER_DEFENCE_ENHANCED)

    local count = DURATION_BASE + (energy / ENERGY_DIVISOR_FOR_DURATION)
    count = count + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_LESSER_DEFENSE_IMPROVED)
    
    return rate, value, eValue, count
end

function SkillLesserDamage(aIndex) -- SKILL_LESSER_DAMAGE

    local RATE_BASE = 32
    local ENERGY_DIVISOR_FOR_RATE = 50
    local VALUE_BASE = 3
    local ENERGY_DIVISOR_FOR_VALUE = 93
    local MAX_VALUE_RATE = 40
    local DURATION_BASE = 5
    local ENERGY_DIVISOR_FOR_DURATION = 300

    local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0, 0, 0, 0
    end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local rate = RATE_BASE + (energy / ENERGY_DIVISOR_FOR_RATE)
    
    local spellBook = lpObj.Inventory[2]
    if spellBook then
        rate = rate + spellBook:GetBookSuccessRate()
    end

    local value = VALUE_BASE + (energy / ENERGY_DIVISOR_FOR_VALUE)
    value = math.min(value, MAX_VALUE_RATE)
    
    local eValue = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_LESSER_DAMAGE_ENHANCED)

    local count = DURATION_BASE + (energy / ENERGY_DIVISOR_FOR_DURATION)
    count = count + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_LESSER_DAMAGE_IMPROVED)
    
    return rate, value, eValue, count
end

function SkillMagicCircle(aIndex, bIndex, SkillIndex) -- SKILL_MAGIC_CIRCLE

    local ENERGY_DIVISOR_MIN = 9
    local CIRCLE_CONST_A = 20
    local ENERGY_DIVISOR_MAX = 4
    local DURATION = 1800

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local value1 = (energy / ENERGY_DIVISOR_MIN * CIRCLE_CONST_A) / 100
    
    local value2 = (energy / ENERGY_DIVISOR_MAX * GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_MAGIC_CIRCLE_IMPROVED)) / 100
    local value3 = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_MAGIC_CIRCLE_ENHANCED)

    local count = DURATION
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, count, value1, value2, value3, 0, 0, 0, 0, bIndex, -1)

end

function SkillShieldRecover(aIndex, bIndex, SkillIndex, SkillLevel) -- SKILL_SHIELD_RECOVER

    local SKILL_LEVEL_OFFSET = 1
    local RECOVER_MULTIPLIER = 2
    local ENERGY_DIVISOR = 6

    local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0
    end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local value = ((SkillLevel + SKILL_LEVEL_OFFSET) * RECOVER_MULTIPLIER) + (energy / ENERGY_DIVISOR)
    
    return value
end

function SkillGreaterIgnoreDefenseRate(aIndex, bIndex, SkillIndex) -- SKILL_GREATER_IGNORE_DEFENSE_RATE

    local VALUE_BASE = 0
    local ENERGY_DIVISOR_FOR_VALUE = 100
    local DURATION_BASE = 60
    local ENERGY_DIVISOR_FOR_DURATION = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return 0 end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local value = VALUE_BASE + (energy / ENERGY_DIVISOR_FOR_VALUE)
    local count = DURATION_BASE + (energy / ENERGY_DIVISOR_FOR_DURATION)
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, count, value, 0, 0, 0, 0, 0, 0, bIndex, -1)
    
    return value
end

function SkillFitness(aIndex, bIndex, SkillIndex) -- SKILL_FITNESS

    local VALUE_BASE = 16
    local ENERGY_DIVISOR_FOR_VALUE = 10
    local DURATION_BASE = 60
    local ENERGY_DIVISOR_FOR_DURATION = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local energy = lpObj.Energy + lpObj.AddEnergy
    local skillEffect = GetSkillEffect(SkillIndex)

    local value = VALUE_BASE + (energy / ENERGY_DIVISOR_FOR_VALUE)
    value = value + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_FITNESS_IMPROVED)

    local count = DURATION_BASE + (energy / ENERGY_DIVISOR_FOR_DURATION)

    local function applyEffectToTarget(lpTarget)
        AddEffect(lpTarget, 0, skillEffect, count, value, 0, 0, 0, 0, 0, 0, aIndex, -1)
        GCSkillAttackSend(lpObj, SkillIndex, lpTarget, 1)
    end

    if not IsParty(lpObj) then
        applyEffectToTarget(lpObj)
    else
        for i = 0, MAX_PARTY_USER, 1 do
            local cIndex = GetMemberIndex(lpObj, i)
            
            if OBJECT_RANGE(cIndex) then
                local lpTarget = GetUser(cIndex)

                if lpTarget and CheckSkillRadio(lpObj, SkillIndex, lpObj.X, lpObj.Y, lpTarget.X, lpTarget.Y) ~= 0 then
                    applyEffectToTarget(lpTarget)
                end
            end
        end
    end
end

function SkillGreaterDefenseSuccessRate(aIndex, bIndex, SkillIndex) -- SKILL_GREATER_DEFENSE_SUCCESS_RATE

    local VALUE_BASE = 2
    local ENERGY_DIVISOR_FOR_VALUE = 10
    local DURATION_BASE = 60
    local ENERGY_DIVISOR_FOR_DURATION = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local energy = lpObj.Energy + lpObj.AddEnergy
    local skillEffect = GetSkillEffect(SkillIndex)

    local value1 = VALUE_BASE + (energy / ENERGY_DIVISOR_FOR_VALUE)
    value1 = value1 + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_GREATER_DEFENSE_SUCCESS_RATE_IMPROVED)

    local value2 = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_GREATER_DEFENSE_SUCCESS_RATE_ENHANCED)
    
    local count = DURATION_BASE + (energy / ENERGY_DIVISOR_FOR_DURATION)

    local function applyEffectToTarget(lpTarget)
        AddEffect(lpTarget, 0, skillEffect, count, value1, value2, 0, 0, 0, 0, 0, aIndex, -1)
        GCSkillAttackSend(lpObj, SkillIndex, lpTarget, 1)
    end

    if not IsParty(lpObj) then
        applyEffectToTarget(lpObj)
    else
        for i = 0, MAX_PARTY_USER, 1 do
            local cIndex = GetMemberIndex(lpObj, i)
            
            if OBJECT_RANGE(cIndex) then
                local lpTarget = GetUser(cIndex)

                if lpTarget 
                    and gObjCheckWarStatus(lpObj, lpTarget) ~= 1
                    and gObjCheckDuelStatus(lpObj, lpTarget) ~= 1
                    and CheckSkillRadio(lpObj, SkillIndex, lpObj.X, lpObj.Y, lpTarget.X, lpTarget.Y) ~= 0 then
                    
                    applyEffectToTarget(lpTarget)
                end
            end
        end
    end
end

function SkillCircleShield(aIndex, SkillIndex) -- SKILL_CIRCLE_SHIELD

    local VALUE_BASE = 10
    local DURATION = 30

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local value = VALUE_BASE + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_CIRCLE_SHIELD_IMPROVED)
    
    local count = DURATION
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, count, 0, 0, 0, 0, 0, 0, value, -1, -1)
end

function SkillObsidian(aIndex, SkillIndex) -- SKILL_OBSIDIAN

    local STRENGTH_DIVISOR = 20
    local PERCENT_DIVISOR = 100
    local SOLO_DURATION = 360
    local PARTY_DURATION = 120
    local MAX_DISTANCE = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local strength = lpObj.Strength + lpObj.AddStrength
    local skillEffect = GetSkillEffect(SkillIndex)

    local addSkillDam = strength / STRENGTH_DIVISOR
    addSkillDam = addSkillDam + lpObj.AddObsidianEnhancement

    local masterValue = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_OBSIDIAN_IMPROVED)
    addSkillDam = addSkillDam + (addSkillDam * (masterValue / PERCENT_DIVISOR))

    local function applyEffectToTarget(lpTarget, duration)
        AddEffect(lpTarget, 0, skillEffect, duration, addSkillDam, 0, 0, 0, 0, 0, addSkillDam, aIndex, -1)
        GCSkillAttackSend(lpObj, SkillIndex, lpTarget, 1)
    end

    if not IsParty(lpObj) then
        applyEffectToTarget(lpObj, SOLO_DURATION)
    else
        for i = 0, MAX_PARTY_USER, 1 do
            local cIndex = GetMemberIndex(lpObj, i)
            
            if OBJECT_RANGE(cIndex) then
                local lpTarget = GetUser(cIndex)

                if lpTarget 
                    and lpObj.Map == lpTarget.Map 
                    and gObjCalcDistance(lpObj, lpTarget) < MAX_DISTANCE then
                    
                    applyEffectToTarget(lpTarget, PARTY_DURATION)
                end
            end
        end
    end
end

function SkillWarth(aIndex, SkillIndex) -- SKILL_WRATH

    local DURATION = -10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local addDamage = 0
    local addCombatPower = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_WRATH_IMPROVED)
    local addSubDefense = 0
    
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, DURATION, addDamage, addCombatPower, addSubDefense, 0, 0, 0, 0, -1, -1)

end

function SkillPartyHeal(aIndex, SkillIndex, SkillGroup) -- SKILL_PARTY_HEAL

    local VALUE_BASE = 5
    local ENERGY_DIVISOR = 5
    local PERCENT_DIVISOR = 100

    local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0
    end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local value = VALUE_BASE + (energy / ENERGY_DIVISOR)

    value = value + (value * GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_PARTY_HEAL_IMPROVED) / PERCENT_DIVISOR)
    
    value = value + GetEnhanceSkillValue(lpObj, ENHANCE_SKILL_ADD_PARTY_HEALING_ENHANCE, SkillGroup)
    
    value = value + lpObj.SetOptionIncPartyHealEffect
    
    return value
end

function SkillBless(aIndex, bIndex, SkillIndex, SkillGroup) -- SKILL_BLESS

    local ENERGY_DIVISOR = 100
    local PERCENT_DIVISOR = 100
    local DURATION = 300

    local lpObj = GetUser(aIndex)
    local lpTarget = GetUser(bIndex)
	
    if not lpObj or not lpTarget then
        return 0
    end

    local energy = lpObj.Energy + lpObj.AddEnergy
    local value = energy / ENERGY_DIVISOR
    
    value = value + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_BLESS_IMPROVED)
    value = value + GetEnhanceSkillValue(lpObj, ENHANCE_SKILL_ADD_BLESS_ENHANCE, SkillGroup)

    local setOptionBless = lpObj.SetOptionBless
    if setOptionBless > 0 then
        value = value + (value * setOptionBless) / PERCENT_DIVISOR
    end

    local count = DURATION
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpTarget, 0, skillEffect, count, value, 0, 0, 0, 0, 0, 0, aIndex, -1)
    
    return value
end

function SkillBlind(aIndex, bIndex, SkillIndex) -- SKILL_BLIND

    local RATE_BASE = 20
    local ENERGY_DIVISOR = 25
    local SUCCESS_CHANCE_MAX = 100
    local MASTERED_DURATION = 2
    local NORMAL_DURATION = 5
    local NORMAL_VALUE = 50

    local lpObj = GetUser(aIndex)
    local lpTarget = GetUser(bIndex)

    if not lpObj or not lpTarget then
        return 0
    end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local rate = RATE_BASE + (energy / ENERGY_DIVISOR)
    if GetLargeRand(SUCCESS_CHANCE_MAX) >= rate then
        return 0
    end

    if CheckEffect(lpTarget, EFFECT_IRON_DEFENSE) or CheckEffect(lpTarget, EFFECT_IRON_DEFENSE_IMPROVED) then
        return 0 -- El objetivo es inmune
    end

    local skillEffect = GetSkillEffect(SkillIndex)
    
    if SkillIndex == MASTER_SKILL_ADD_BLIND_IMPROVED and GetLargeRand(SUCCESS_CHANCE_MAX) < GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_BLIND_IMPROVED) then
        AddEffect(lpTarget, 0, skillEffect, MASTERED_DURATION, 0, 0, 0, 0, 0, 0, 0, aIndex, -1)
    else
        AddEffect(lpTarget, 0, skillEffect, NORMAL_DURATION, NORMAL_VALUE, 0, 0, 0, 0, 0, 0, aIndex, -1)
    end
    
    return 1
end

function SkillIronDefense(aIndex, bIndex, SkillIndex) -- SKILL_IRON_DEFENSE

    local VALUE_BASE = 800
    local DURATION = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local masterValue = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_IRON_DEFENSE_IMPROVED)
    
    local value1 = VALUE_BASE + masterValue
    local value2 = VALUE_BASE + masterValue
    
    local count = DURATION
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, count, value1, value2, 0, 0, 0, 0, 0, bIndex, -1)
    
end

function SkillBloodHowling(aIndex, bIndex, SkillIndex) -- SKILL_BLOOD_HOWLING

    local DURATION = 60

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, DURATION, 0, 0, 0, 0, 0, 0, 0, bIndex, -1)
    
end

function SkillMight(aIndex, SkillIndex)	-- SKILL_MIGHT

    local ENERGY_DIVISOR_FOR_VALUE = 30
    local VALUE2_BASE = 20
    local DURATION_BASE = 15
    local ENERGY_DIVISOR_FOR_DURATION = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local value1 = energy / ENERGY_DIVISOR_FOR_VALUE
    local value2 = VALUE2_BASE

    local count = DURATION_BASE + (energy / ENERGY_DIVISOR_FOR_DURATION)
    count = count + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_MIGHT_IMPROVED)
    
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, count, value1, value2, 0, 0, 0, 0, value1, -1, -1)
    
end

function SkillHastle(aIndex, SkillIndex) -- SKILL_HASTLE

    local DURATION_BASE = 15
    local ENERGY_DIVISOR_FOR_DURATION = 10
    local ENERGY_DIVISOR_FOR_VALUE = 30
    local VALUE2_CONST = 20
    local MAX_DISTANCE = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local energy = lpObj.Energy + lpObj.AddEnergy
    local skillEffect = GetSkillEffect(SkillIndex)

    local count = (DURATION_BASE + (energy / ENERGY_DIVISOR_FOR_DURATION)) + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_HASTE_IMPROVED)
    local value1 = energy / ENERGY_DIVISOR_FOR_VALUE

    local function applyEffectToTarget(lpTarget)
        AddEffect(lpTarget, 0, skillEffect, count, value1, VALUE2_CONST, 0, 0, 0, 0, 0, aIndex, -1)
        GCSkillAttackSend(lpObj, SkillIndex, lpTarget, 1)
    end

    applyEffectToTarget(lpObj)

    if IsParty(lpObj) then
        for i = 0, MAX_PARTY_USER, 1 do
            local cIndex = GetMemberIndex(lpObj, i)
            
            if cIndex ~= aIndex and OBJECT_RANGE(cIndex) then
                local lpTarget = GetUser(cIndex)

                if lpTarget 
                    and lpObj.Map == lpTarget.Map 
                    and gObjCalcDistance(lpObj, lpTarget) < MAX_DISTANCE then
                    
                    applyEffectToTarget(lpTarget)
                end
            end
        end
    end
end

function SkillDarkness(aIndex, SkillIndex) -- SKILL_DARKNESS

    local ATTACK_SPEED = 28
    local DURATION_BASE = 30
    local ENERGY_DIVISOR = 60

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local curseDamage = GetFormulaDarknessCurseDamage(lpObj)
    
    local addDefense = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_DARKNES_ENHANCED)
    local defense = GetFormulaDarknessDefense(lpObj) + addDefense

    local hpDecrease = 0
    if addDefense == 0 then
        hpDecrease = GetFormulaDarknessLifeReduction(lpObj)
    end
    
    local attackSpeed = ATTACK_SPEED
    local count = DURATION_BASE + (energy / ENERGY_DIVISOR)
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, count, curseDamage, defense, attackSpeed, hpDecrease, 0, 0, 0, -1, -1)

end

function SkillBatFlockEffect(aIndex, bIndex, SkillIndex, Damage) -- SKILL_BAT_FLOCK

    local DURATION_BASE = 10
    local EFFECT_TYPE = 2
    local lpObj = GetUser(aIndex)
    local lpTarget = GetUser(bIndex)

    if not lpObj or not lpTarget then
        return
    end

    local count = DURATION_BASE + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_BAT_FLOCK_ENHANCED)
	
    local buffDamage = GetFormulaBatFlockDOTDamage(lpObj) + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_BAT_FLOCK_IMPROVED)
    
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpTarget, 0, skillEffect, count, aIndex, EFFECT_TYPE, SET_NUMBERHW(buffDamage), SET_NUMBERLW(buffDamage), 0, 0, 0, aIndex, -1)
    
end

function SkillDetection(aIndex, SkillIndex) -- SKILL_DETECTION

    local DURATION = 60
    local VIEW_RANGE_BASE = 45

    local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0
    end

    local viewRange = VIEW_RANGE_BASE + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_DETECTION_IMPROVED)
    
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, DURATION, 0, 0, 0, 0, 0, 0, 0, -1, -1)
    
    return viewRange
end

function SkillDemolish(aIndex, SkillIndex) -- SKILL_DEMOLISH

    local VALUE1_BASE = 20
    local STRENGTH_DIVISOR = 50
    local VALUE2_SOLO = 3
    local DURATION = 60
    local MAX_DISTANCE = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local strength = lpObj.Strength + lpObj.AddStrength
    local skillEffect = GetSkillEffect(SkillIndex)

    local value1 = VALUE1_BASE + (strength / STRENGTH_DIVISOR)
    value1 = value1 + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_DEMOLISH_ENHANCED)
    
    local count = DURATION

    local function applyEffectToTarget(lpTarget, v2)
        AddEffect(lpTarget, 0, skillEffect, count, value1, v2, 0, 0, 0, 0, value1, aIndex, -1)
        GCSkillAttackSend(lpObj, SkillIndex, lpTarget, 1)
    end

    applyEffectToTarget(lpObj, VALUE2_SOLO)

    if IsParty(lpObj) then
        for i = 0, MAX_PARTY_USER, 1 do
            local cIndex = GetMemberIndex(lpObj, i)
            
            if cIndex ~= aIndex and OBJECT_RANGE(cIndex) then
                local lpTarget = GetUser(cIndex)

                if lpTarget 
                    and lpObj.Map == lpTarget.Map 
                    and gObjCalcDistance(lpObj, lpTarget) < MAX_DISTANCE then
                    
                    applyEffectToTarget(lpTarget, 0)
                end
            end
        end
    end
end

function SkillEvasion(aIndex) -- SKILL_EVASION

    local DURATION = 7

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    AddEffect(lpObj, 0, EFFECT_EVASION, DURATION, 0, 0, 0, 0, 0, 0, 0, -1, -1)
    
end

function SkillBurst(aIndex, SkillIndex) -- SKILL_BURST

    local DURATION = 60
    local VALUE = 5

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, DURATION, VALUE, 0, 0, 0, 0, 0, VALUE, -1, -1)
    
end

function SkillArchangelWill(aIndex, SkillIndex) -- SKILL_ARCHANGEL_WILL

    local DURATION = 90
    local VALUE1 = 200
    local VALUE2 = 50
    local MAX_DISTANCE = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local skillEffect = GetSkillEffect(SkillIndex)
    
    local function applyEffectToTarget(lpTarget)
        AddEffect(lpTarget, 0, skillEffect, DURATION, VALUE1, VALUE2, 0, 0, 0, 0, 0, aIndex, -1)
        GCSkillAttackSend(lpObj, SkillIndex, lpTarget, 1)
    end

    applyEffectToTarget(lpObj)

    if IsParty(lpObj) then
        for i = 0, MAX_PARTY_USER, 1 do
            local cIndex = GetMemberIndex(lpObj, i)
            
            if cIndex ~= aIndex and OBJECT_RANGE(cIndex) then
                local lpTarget = GetUser(cIndex)

                if lpTarget 
                    and lpObj.Map == lpTarget.Map 
                    and gObjCalcDistance(lpObj, lpTarget) < MAX_DISTANCE then
                    
                    applyEffectToTarget(lpTarget)
                end
            end
        end
    end
end

function SkillSwordFury(aIndex, SkillIndex) -- SKILL_SWORD_FURY

    local DURATION = 60

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, DURATION, 0, 0, 0, 0, 0, 0, 0, -1, -1)
    
end

function SkillStrongConviction(aIndex, SkillIndex) -- SKILL_STRONG_CONVICTION

    local DURATION = 120
    local ELEMENTAL_DEFENSE_BASE = 30
    local DEXTERITY_DIVISOR = 60
    local BASE_DEFENSE_BASE = 35

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local dexterity = lpObj.Dexterity + lpObj.AddDexterity

    local addElementalDefence = ELEMENTAL_DEFENSE_BASE + (dexterity / DEXTERITY_DIVISOR)

    local addBaseDefense = BASE_DEFENSE_BASE + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_SKILL_STRONG_CONVICTION_IMPROVED)
    
    local count = DURATION
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, count, addElementalDefence, addBaseDefense, 0, 0, 0, 0, 0, -1, -1)
    
end

function SkillSolidProtection(aIndex, SkillIndex, SkillGroup) -- SKILL_SOLID_PROTECTION

    local DURATION = 300
    local PARTY_DAMAGE_BASE = 250
    local LIFE_DECREASE_PERCENT = 5
    local PERCENT_DIVISOR = 100
    local MAX_DISTANCE = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local skillEffect = GetSkillEffect(SkillIndex)
    
    local addPartyDamage = PARTY_DAMAGE_BASE + lpObj.SetOptionIncPartyMembDamage
    addPartyDamage = addPartyDamage + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_SKILL_SOLID_PROTECTION_MASTERY) + GetEnhanceSkillValue(lpObj, ENHANCE_SKILL_ADD_SOLID_PROTECTION_ENHANCE_PARTY_DMG, SkillGroup)
    
    local addPartyDefence = GetEnhanceSkillValue(lpObj, ENHANCE_SKILL_ADD_SOLID_PROTECTION_ENHANCE_DEFENSE_PARTY, SkillGroup)

    local addMaxLife = 0 
	
    if IsParty(lpObj) then
        for i = 0, MAX_PARTY_USER, 1 do
            local cIndex = GetMemberIndex(lpObj, i)
            
            if cIndex ~= aIndex and OBJECT_RANGE(cIndex) then
                local lpTarget = GetUser(cIndex)

                if lpTarget 
                    and lpObj.Map == lpTarget.Map 
                    and gObjCalcDistance(lpObj, lpTarget) < MAX_DISTANCE then
                    
                    local decLife = (lpTarget.MaxLife * LIFE_DECREASE_PERCENT) / PERCENT_DIVISOR
                    addMaxLife = addMaxLife + decLife
                    
                    AddEffect(lpTarget, 0, skillEffect, DURATION, addPartyDamage, LIFE_DECREASE_PERCENT, addPartyDefence, 0, 0, aIndex, 0, aIndex, -1)
                    GCSkillAttackSend(lpObj, SkillIndex, lpTarget, 1)
                end
            end
        end
    end
    
    local addDefence = GetEnhanceSkillValue(lpObj, ENHANCE_SKILL_ADD_SOLID_PROTECTION_ENHANCE_DEFENSE, SkillGroup)
    local addBaseDefense = GetEnhanceSkillValue(lpObj, ENHANCE_SKILL_ADD_SOLID_PROTECTION_ENHANCE, SkillGroup)
    
    local masterMalLifePercent = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_SKILL_SOLID_PROTECTION_IMPROVED) + lpObj.SetOptionIncHPConvertionRate + GetEnhanceSkillValue(lpObj, ENHANCE_SKILL_ADD_SOLID_PROTECTION_ENHANCE_HP_CONVERT_RATE, SkillGroup)
    
    local addMasterMaxLife = (addMaxLife * masterMalLifePercent / PERCENT_DIVISOR) + GetEnhanceSkillValue(lpObj, ENHANCE_SKILL_ADD_SOLID_PROTECTION_ENHANCE_MAX_HP, SkillGroup)
    
    AddEffect(lpObj, 0, skillEffect, DURATION, 0, 0, addDefence, addBaseDefense, addMasterMaxLife, -1, 0, aIndex, -1)
    GCSkillAttackSend(lpObj, SkillIndex, lpObj, 1)
end

function SkillSolidProtectionAbsorbDamage(aIndex, SkillGroup, InitDamage) -- SKILL_SOLID_PROTECTION

    local CONVERT_RATE_BASE = 5
    local PERCENT_DIVISOR = 100

    local lpObj = GetUser(aIndex)
    if not lpObj then
        return InitDamage, 0
    end

    local convertionRate = CONVERT_RATE_BASE + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_SKILL_SOLID_PROTECTION_ENHANCED)

    if SkillGroup ~= 0xFF then
        convertionRate = convertionRate + GetEnhanceSkillValue(lpObj, ENHANCE_SKILL_ADD_SOLID_PROTECTION_ENHANCE_DAMAGE_CONVERT_RATE, SkillGroup)
    end

    local absorbDamage = (InitDamage * convertionRate) / PERCENT_DIVISOR
    local finalDamage = math.max(0, InitDamage - absorbDamage)
    
    lpObj.Life = math.max(0, lpObj.Life - absorbDamage)
    
    return finalDamage, absorbDamage
end

function SkillSpiralCharge(aIndex, SkillIndex) -- SKILL_SPIRAL_CHARGE

    local DURATION_BASE = 60
    local ENERGY_DIVISOR = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local count = DURATION_BASE + (energy / ENERGY_DIVISOR)
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, count, 0, 0, 0, 0, 0, -1, 0, -1, -1)
    GCSkillAttackSend(lpObj, SkillIndex, lpObj, 1)
end

function SkillCrusherCharge(aIndex, SkillIndex) -- EFFECT_CRUSHER_CHARGE

    local DURATION_BASE = 60
    local ENERGY_DIVISOR = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local count = DURATION_BASE + (energy / ENERGY_DIVISOR)
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, count, 0, 0, 0, 0, 0, -1, 0, -1, -1)
    GCSkillAttackSend(lpObj, SkillIndex, lpObj, 1)
end

function SkillElementalCharge(aIndex, SkillIndex) -- SKILL_ELEMENTAL_CHARGE

    local DURATION_BASE = 60
    local ENERGY_DIVISOR = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local count = DURATION_BASE + (energy / ENERGY_DIVISOR)
    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpObj, 0, skillEffect, count, 0, 0, 0, 0, 0, -1, 0, -1, -1)
    GCSkillAttackSend(lpObj, SkillIndex, lpObj, 1)
end

function SkillFixedFire(aIndex, SkillIndex) -- SKILL_FIXED_FIRE
	
    local DURATION_BASE = 60
    local ENERGY_DIVISOR = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local energy = lpObj.Energy + lpObj.AddEnergy
	
	local count = DURATION_BASE + (energy / ENERGY_DIVISOR)
	
	local value1 = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_FIXED_FIRE_IMPROVED)
	local value2 = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_FIXED_FIRE_ENHANCED)
	
    local skillEffect = GetSkillEffect(SkillIndex)
	
	AddEffect(lpObj, 0, skillEffect, count, value1, value2, 0, 0, 0, -1, 0, -1, -1)
	GCSkillAttackSend(lpObj, SkillIndex, lpObj, 1)
end

function ReflectionBarrier(aIndex, bIndex, SkillIndex) -- SKILL_REFLECTION_BARRIER
	
    local DURATION_BASE = 60
    local ENERGY_DIVISOR = 10

    local lpObj = GetUser(aIndex)
    local lpTarget = GetUser(bIndex) 

    if not lpObj or not lpTarget then
        return
    end

    local energy = lpObj.Energy + lpObj.AddEnergy
    
    local count = DURATION_BASE + (energy / ENERGY_DIVISOR) + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_REFLECTION_BARRIER_ENHANCED)
	local value1 = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_REFLECTION_BARRIER_MASTERY)
	
    local skillEffect = GetSkillEffect(SkillIndex)

	AddEffect(lpTarget, 0, skillEffect, count, value1, 0, 0, 0, 0, -1, 0, -1, aIndex)
	GCSkillAttackSend(lpObj, SkillIndex, lpTarget, 1)
end

function SkillBeginnerCare(aIndex, bIndex, SkillIndex)	-- SKILL_BEGINNER_CARE

    local VALUE_BASE = 5
    local ENERGY_DIVISOR = 10
    local PERCENT_DIVISOR = 100

    local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0
    end

    local energy = lpObj.Energy + lpObj.AddEnergy

	local value = VALUE_BASE + (energy / ENERGY_DIVISOR)
	
	value = value + (value * GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_BEGINNER_HEAL_IMPROVED)) / PERCENT_DIVISOR
	
	return value
end

function SkillBeginnerRecover(aIndex, bIndex, SkillIndex, SkillLevel) -- SKILL_BEGINNER_RECOVERY

    local SKILL_LEVEL_OFFSET = 1
    local RECOVER_MULTIPLIER = 2
    local ENERGY_DIVISOR = 12

    local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0
    end

    local energy = lpObj.Energy + lpObj.AddEnergy

    local value = ((SkillLevel + SKILL_LEVEL_OFFSET) * RECOVER_MULTIPLIER) + (energy / ENERGY_DIVISOR)
    
    return value
end

local BEGINNER_GREATER_DEFENSE_RATES_BY_CLASS = {
    [CLASS_DW] = 100, [CLASS_DK] = 100, [CLASS_FE] = 100,
    [CLASS_MG] = 100, [CLASS_DL] = 100, [CLASS_SU] = 100,
    [CLASS_RF] = 100, [CLASS_GL] = 100, [CLASS_RW] = 100,
    [CLASS_SL] = 100, [CLASS_GC] = 100, [CLASS_KM] = 100,
    [CLASS_LM] = 100, [CLASS_IK] = 100, [CLASS_AL] = 100,
}

function SkillBeginnerGreaterDefense(aIndex, bIndex, SkillIndex)	-- SKILL_BEGGINER_GREATER_DEFENSE

	local DEFAULT_RATE = 100
    
    local VALUE_BASE = 2
    local ENERGY_DIVISOR = 16
    local PERCENT_DIVISOR = 100
    local DURATION_BASE = 60
    local FINAL_MULTIPLIER = 2
    
    local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0, 0
    end

    local energy = lpObj.Energy + lpObj.AddEnergy

	local value = VALUE_BASE + (energy / ENERGY_DIVISOR)
	
	value = value + (value * GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_BEGINNER_GREATER_DEFENSE_IMPROVED)) / PERCENT_DIVISOR
	value = value + (value * GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_BEGINNER_GREATER_DEFENSE_ENHANCED)) / PERCENT_DIVISOR
	
    if lpObj.SetOptionGreaterDefence > 0 then
		value = value + (value * lpObj.SetOptionGreaterDefence) / PERCENT_DIVISOR
	end

    local valueRate = DEFAULT_RATE
    if lpObj.Type == OBJECT_USER then
        valueRate = BEGINNER_GREATER_DEFENSE_RATES_BY_CLASS[lpObj.Class] or DEFAULT_RATE
    end

	value = (value * valueRate) / PERCENT_DIVISOR
	
	local count = DURATION_BASE + GetMasterSkillLevel(lpObj, MASTER_SKILL_ADD_BEGINNER_GREATER_DEFENSE_ENHANCED)
	
	value = value * FINAL_MULTIPLIER
	
	return value, count
end

local BEGINNER_GREATER_DAMAGE_RATES_BY_CLASS = {
    [CLASS_DW] = 100, [CLASS_DK] = 100, [CLASS_FE] = 100,
    [CLASS_MG] = 100, [CLASS_DL] = 100, [CLASS_SU] = 100,
    [CLASS_RF] = 100, [CLASS_GL] = 100, [CLASS_RW] = 100,
    [CLASS_SL] = 100, [CLASS_GC] = 100, [CLASS_KM] = 100,
    [CLASS_LM] = 100, [CLASS_IK] = 100, [CLASS_AL] = 100,
}

function SkillBeginnerGreaterDamage(aIndex, bIndex, SkillIndex)	-- SKILL_BEGGINER_GREATER_DAMAGE
 
	local DEFAULT_RATE = 100
   
    local VALUE_BASE = 3
    local ENERGY_DIVISOR = 14
    local PERCENT_DIVISOR = 100
    local DURATION_BASE = 60
  
    local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0, 0
    end

    local energy = lpObj.Energy + lpObj.AddEnergy

	local value = VALUE_BASE + (energy / ENERGY_DIVISOR)
	
	value = value + (value * GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_BEGINNER_GREATER_DAMAGE_IMPROVED)) / PERCENT_DIVISOR
	value = value + (value * GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_BEGINNER_GREATER_DAMAGE_ENHANCED)) / PERCENT_DIVISOR
	
	if lpObj.SetOptionGreaterDamage > 0 then
		value = value + (value * lpObj.SetOptionGreaterDamage) / PERCENT_DIVISOR
	end

    local valueRate = DEFAULT_RATE
    if lpObj.Type == OBJECT_USER then
        valueRate = BEGINNER_GREATER_DAMAGE_RATES_BY_CLASS[lpObj.Class] or DEFAULT_RATE
    end

	value = (value * valueRate) / PERCENT_DIVISOR
	
	local count = DURATION_BASE + GetMasterSkillLevel(lpObj, MASTER_SKILL_ADD_BEGINNER_GREATER_DAMAGE_ENHANCED)
	
	return value, count
end

function SkillBeginnerBless(aIndex, bIndex, SkillIndex, SkillGroup) -- SKILL_BEGINNER_BLESS

    local ENERGY_DIVISOR = 200
    local PERCENT_DIVISOR = 100
    local DURATION = 300

    local lpObj = GetUser(aIndex)
    local lpTarget = GetUser(bIndex)

    if not lpObj or not lpTarget then
        return 0
    end
    
    local energy = lpObj.Energy + lpObj.AddEnergy

    local value = energy / ENERGY_DIVISOR

    value = value + GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_BEGINNER_BLESS_IMPROVED)
    
    if lpObj.SetOptionBless > 0 then
        value = value + (value * lpObj.SetOptionBless) / PERCENT_DIVISOR
    end

    local skillEffect = GetSkillEffect(SkillIndex)

    AddEffect(lpTarget, 0, skillEffect, DURATION, value, 0, 0, 0, 0, 0, 0, aIndex, -1)
    
    return value
end

function ReflectiveBarrierBondgage(aIndex, bIndex, effectIndex) -- EFFECT_REFLECTIVE_BARRIER_BONDAGE

    local DURATION = 10
    local EFFECT_TYPE = 2
    local LIFE_MULTIPLIER = 3
    local PERCENT_DIVISOR = 100

    local lpObj = GetUser(aIndex)
    local lpTarget = GetUser(bIndex)

    if not lpTarget then 
        return
    end

    local buffDamage = (lpTarget.Life * LIFE_MULTIPLIER) / PERCENT_DIVISOR
    
    AddEffect(lpTarget, 0, effectIndex, DURATION, aIndex, EFFECT_TYPE, SET_NUMBERHW(buffDamage), SET_NUMBERLW(buffDamage), 0, 0, 0, aIndex, -1)
    
end

function SkillDexBooster(aIndex, SkillIndex) -- SKILL_DEX_BOSSTER

    local DURATION = 300

	local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local skillEffect = GetSkillEffect(SkillIndex)

	AddEffect(lpObj, 0, skillEffect, DURATION, 0, 0, 0, 0, 0, 0, 0, aIndex, -1)
    
end

local ELEMENTAL_DAMAGE_RATES_BY_CLASS = {
    [CLASS_DW] = 100, [CLASS_DK] = 100, [CLASS_FE] = 100,
    [CLASS_MG] = 100, [CLASS_DL] = 100, [CLASS_SU] = 100,
    [CLASS_RF] = 100, [CLASS_GL] = 100, [CLASS_RW] = 100,
    [CLASS_SL] = 100, [CLASS_GC] = 100, [CLASS_KM] = 100,
    [CLASS_LM] = 100, [CLASS_IK] = 100, [CLASS_AL] = 100,
}

function SkillElementalDamageEnhanced(aIndex, bIndex, SkillIndex, SkillGroup)	-- SKILL_ELEMENTAL_DAMAGE
	
	local DEFAULT_RATE = 100
	
    local VALUE_BASE = 3
    local ENERGY_DIVISOR = 10
    local DURATION = 60
    local PERCENT_DIVISOR = 100
    
    local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0, 0
    end

    local energy = lpObj.Energy + lpObj.AddEnergy

	local value = VALUE_BASE + (energy / ENERGY_DIVISOR)
	
	value = value + GetEnhanceSkillValue(lpObj, ENHANCE_SKILL_ADD_ELEMENTAL_DAMAGE_ENHANCE, SkillGroup)

    local valueRate = DEFAULT_RATE
    if lpObj.Type == OBJECT_USER then
        valueRate = ELEMENTAL_DAMAGE_RATES_BY_CLASS[lpObj.Class] or DEFAULT_RATE
    end

	value = (value * valueRate) / PERCENT_DIVISOR
	
	local count = DURATION
	
	return value, count
end

local ELEMENTAL_DEFENSE_RATES_BY_CLASS = {
    [CLASS_DW] = 100, [CLASS_DK] = 100, [CLASS_FE] = 100,
    [CLASS_MG] = 100, [CLASS_DL] = 100, [CLASS_SU] = 100,
    [CLASS_RF] = 100, [CLASS_GL] = 100, [CLASS_RW] = 100,
    [CLASS_SL] = 100, [CLASS_GC] = 100, [CLASS_KM] = 100,
    [CLASS_LM] = 100, [CLASS_IK] = 100, [CLASS_AL] = 100,
}

function SkillElementalDefenseEnhanced(aIndex, bIndex, SkillIndex, SkillGroup)	-- SKILL_ELEMENTAL_DEFENSE
	
	local DEFAULT_RATE = 100

    local VALUE_BASE = 2
    local ENERGY_DIVISOR = 12
    local PERCENT_DIVISOR = 100
    local DURATION = 60
    local FINAL_MULTIPLIER = 2
    
    local lpObj = GetUser(aIndex)
    if not lpObj then
        return 0, 0
    end

    local energy = lpObj.Energy + lpObj.AddEnergy

	local value = VALUE_BASE + (energy / ENERGY_DIVISOR)
	
	value = value + GetEnhanceSkillValue(lpObj, ENHANCE_SKILL_ADD_ELEMENTAL_DEFENSE_ENHANCE, SkillGroup)

	value = value + (value * lpObj.ShieldElementalEnhancement / PERCENT_DIVISOR)

    local valueRate = DEFAULT_RATE
    if lpObj.Type == OBJECT_USER then
        valueRate = ELEMENTAL_DEFENSE_RATES_BY_CLASS[lpObj.Class] or DEFAULT_RATE
    end

	value = (value * valueRate) / PERCENT_DIVISOR
	
	local count = DURATION
	value = value * FINAL_MULTIPLIER
	
	return value, count
end

function SkillIllusionBlade(aIndex, SkillIndex) -- SKILL_ILLUSION_BLADE

    local VALUE1 = 110
    local DURATION = 300

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

	local value2 = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_SKILL_ILLUSION_BLADE_IMPROVED)
	local value3 = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_SKILL_ILLUSION_BLADE_ENHANCED)
	
    local skillEffect = GetSkillEffect(SkillIndex)

	AddEffect(lpObj, 0, skillEffect, DURATION, VALUE1, value2, value3, 0, 0, 0, 0, aIndex, -1)
    
end

function SkillDivineForce(aIndex, SkillIndex) -- SKILL_DIVINE_FORCE

    local VALUE1 = 100
    local DURATION = 3

	local lpObj = GetUser(aIndex)
    if not lpObj then return end

	local value2 = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_DIVINE_FORCE_IMPROVED)
	
    local skillEffect = GetSkillEffect(SkillIndex)

	AddEffect(lpObj, 0, skillEffect, DURATION, VALUE1, value2, 0, 0, 0, 0, 0, aIndex, -1)

end

function SkillDivineAura(aIndex, SkillIndex) -- SKILL_DIVINE_AURA

    local VALUE1 = 500
    local DURATION = 3

	local lpObj = GetUser(aIndex)
    if not lpObj then return end

	local value2 = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_DIVINE_AURA_IMPROVED)
	
    local skillEffect = GetSkillEffect(SkillIndex)

	AddEffect(lpObj, 0, skillEffect, DURATION, VALUE1, value2, 0, 0, 0, 0, 0, aIndex, -1)
	
end

function SkillCrowForces(aIndex, SkillIndex) -- SKILL_CROW_FORCE

    local DURATION_BASE = 60
    local ENERGY_DIVISOR = 30
    local MAX_DISTANCE = 10

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local energy = lpObj.Energy + lpObj.AddEnergy
    local skillEffect = GetSkillEffect(SkillIndex)

    local value1 = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_CROW_FORCE_IMPROVED)
    local count = DURATION_BASE + (energy / ENERGY_DIVISOR)

    local function applyEffectToTarget(lpTarget)
        AddEffect(lpTarget, 0, skillEffect, count, value1, 0, 0, 0, 0, 0, 0, aIndex, -1)
        GCSkillAttackSend(lpObj, SkillIndex, lpTarget, 1)
    end

    if not IsParty(lpObj) then
        applyEffectToTarget(lpObj)
    else
        for i = 0, MAX_PARTY_USER, 1 do
            local cIndex = GetMemberIndex(lpObj, i)
            
            if OBJECT_RANGE(cIndex) then
                local lpTarget = GetUser(cIndex)

                if lpTarget 
                    and gObjCheckWarStatus(lpObj, lpTarget) ~= 1
                    and gObjCheckDuelStatus(lpObj, lpTarget) ~= 1
                    and CheckSkillRadio(lpObj, SkillIndex, lpObj.X, lpObj.Y, lpTarget.X, lpTarget.Y) ~= 0 then
                    
                    applyEffectToTarget(lpTarget)
                end
            end
        end
    end
end

function SkillBattleOfGlory(aIndex, SkillIndex) -- SKILL_BATTLE_OF_GLORY

    local DURATION_BASE = 60
    local ENERGY_DIVISOR = 30

    local lpObj = GetUser(aIndex)
    if not lpObj then return end

    local energy = lpObj.Energy + lpObj.AddEnergy

	local value1 = GetMasterSkillValue(lpObj, MASTER_SKILL_ADD_BATTLE_GLORY_IMPROVED)
	local count = DURATION_BASE + (energy / ENERGY_DIVISOR)
	
    local skillEffect = GetSkillEffect(SkillIndex)

	AddEffect(lpObj, 0, skillEffect, count, value1, 0, 0, 0, 0, 0, 0, aIndex, -1)
end

function defaultFormula(lpObj)
    local strength = lpObj.Strength + lpObj.AddStrength
    local dexterity = lpObj.Dexterity + lpObj.AddDexterity
    local energy = lpObj.Energy + lpObj.AddEnergy
    
    local totalStats = strength + dexterity + energy
    local STAT_DIVISOR = 2
    
    return totalStats / STAT_DIVISOR
end

local COMBO_FORMULAS_BY_CLASS = {
	-- Demostration for remplace funcion
    --[CLASS_DW] = function(lpObj)
    --     return defaultFormula(lpObj)
    --end,
	[CLASS_DW] = defaultFormula,
    [CLASS_DK] = defaultFormula,
    [CLASS_FE] = defaultFormula,
    [CLASS_MG] = defaultFormula,
    [CLASS_DL] = defaultFormula,
    [CLASS_SU] = defaultFormula,
    [CLASS_RF] = defaultFormula,
    [CLASS_GL] = defaultFormula,
    [CLASS_RW] = defaultFormula,
    [CLASS_SL] = defaultFormula,
    [CLASS_GC] = defaultFormula,
    [CLASS_KM] = defaultFormula,
    [CLASS_LM] = defaultFormula,
    [CLASS_IK] = defaultFormula,
    [CLASS_AL] = defaultFormula,
}

function SkillCombo(aIndex, bIndex)

    local lpObj = GetUser(aIndex)
    local lpTarget = GetUser(bIndex)

    if not lpObj or not lpTarget then
        return 0
    end

    local formulaToExecute = defaultFormula

    if lpTarget.Type == OBJECT_USER then
        formulaToExecute = COMBO_FORMULAS_BY_CLASS[lpTarget.Class] or defaultFormula
    end
    
    local finalDamage = formulaToExecute(lpObj)
    
    return finalDamage
end