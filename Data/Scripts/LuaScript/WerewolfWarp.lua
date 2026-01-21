BridgeFunctionAttach("OnNpcTalk", Barraks_warp)

local minLevel = 400 -- Normal Level
local maxLevel = 0 -- Master Level
local maxLevel_enabled = 1 -- 0 = Disabled, 1 = Enabled
local Npc_Id = 407 -- NPC ID
local Map_Coords = {41, 36, 88} -- MapID, X, Y

function Barraks_warp(aIndex, bIndex)
    if GetUser(aIndex).Class == Npc_Id then
        local user = GetUser(bIndex)

        if tonumber(user.Level) < minLevel then
            GCNoticeSend(bIndex, 1, "You need to be at least level " .. minLevel .. " to warp to the Barracks.")
            return 0
        end

        if maxLevel_enabled == 1 then
            if tonumber(user.MasterLevel) > maxLevel then
                GCNoticeSend(bIndex, 1, "You exceed the maximum Master Level to warp to the Barracks.")
                return 0
            end
        end

        gObjTeleport(bIndex, Map_Coords[1], Map_Coords[2], Map_Coords[3])
        return 1
    end
    return 0
end

LogAdd(LOG_BLUE, "[WerewolfWarp] Loaded successfully.")