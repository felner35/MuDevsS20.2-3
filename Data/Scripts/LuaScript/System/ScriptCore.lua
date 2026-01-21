------------------------------------------------------
-- ScriptCore.lua (versão segura e expandida)
-- Compatível com MU Server - Sistema Bridge Functions
-- Autor: RafaelxD
------------------------------------------------------

-- Inicialização segura das tabelas de eventos
local EventHandlers = {
    OnReadScript = {},
    OnShutScript = {},
    OnTimerThread = {},
    OnCommandManager = {},
    OnCharacterEntry = {},
    OnCharacterClose = {},
    OnNpcTalk = {},
    OnMonsterDie = {},
    OnUserDie = {},
    OnUserRespawn = {},
    OnCheckUserTarget = {},
    OnCheckUserKiller = {},
    OnPacketRecv = {},
    OnConnectDataBase = {},
    OnItemGet = {},
    OnItemDrop = {},
    OnMapChange = {},
    OnTradeStart = {},
    OnTradeConfirm = {},
    OnValidateSkillUse = {},
}

------------------------------------------------------
-- Função de registro de eventos
------------------------------------------------------
function BridgeFunctionAttach(eventName, handlerFunction)
    if EventHandlers[eventName] and type(handlerFunction) == "function" then
        table.insert(EventHandlers[eventName], handlerFunction)
    else
        print(string.format(
            "ADVERTENCIA: Tentativa de registrar um handler inválido ou desconhecido: '%s'",
            tostring(eventName)
        ))
    end
end

------------------------------------------------------
-- Execução dos eventos (com proteção nil)
------------------------------------------------------

local function SafeExecute(eventList, ...)
    if not eventList then return end
    for _, func in ipairs(eventList) do
        if type(func) == "function" then
            func(...)
        end
    end
end

local function SafeExecuteReturn(eventList, ...)
    if not eventList then return 0 end
    for _, func in ipairs(eventList) do
        local result = func(...)
        if result and result ~= 0 then
            return result
        end
    end
    return 0
end

------------------------------------------------------
-- Eventos principais
------------------------------------------------------

function BridgeFunction_OnReadScript()
    SafeExecute(EventHandlers.OnReadScript)
end

function BridgeFunction_OnShutScript()
    SafeExecute(EventHandlers.OnShutScript)
end

function BridgeFunction_OnTimerThread()
    SafeExecute(EventHandlers.OnTimerThread)
end

function BridgeFunction_OnConnectDataBase()
    SafeExecute(EventHandlers.OnConnectDataBase)
end

function BridgeFunction_OnCharacterEntry(aIndex)
    SafeExecute(EventHandlers.OnCharacterEntry, aIndex)
end

function BridgeFunction_OnCharacterClose(aIndex)
    SafeExecute(EventHandlers.OnCharacterClose, aIndex)
end

function BridgeFunction_OnUserDie(aIndex, bIndex)
    SafeExecute(EventHandlers.OnUserDie, aIndex, bIndex)
end

function BridgeFunction_OnMonsterDie(aIndex, bIndex)
    SafeExecute(EventHandlers.OnMonsterDie, aIndex, bIndex)
    return 0  
end

function BridgeFunction_OnUserRespawn(aIndex, killerType)
    SafeExecute(EventHandlers.OnUserRespawn, aIndex, killerType)
end

function BridgeFunction_OnPacketRecv(aIndex, head, packet)
    SafeExecute(EventHandlers.OnPacketRecv, aIndex, head, packet)
    return 0 
end

function BridgeFunction_OnCommandManager(aIndex, code, arg)
    return SafeExecuteReturn(EventHandlers.OnCommandManager, aIndex, code, arg)
end

function BridgeFunction_OnNpcTalk(aIndex, bIndex)
    return SafeExecuteReturn(EventHandlers.OnNpcTalk, aIndex, bIndex)
end

function BridgeFunction_OnCheckUserTarget(aIndex, bIndex)
    return SafeExecuteReturn(EventHandlers.OnCheckUserTarget, aIndex, bIndex)
end

function BridgeFunction_OnCheckUserKiller(aIndex, bIndex)
    return SafeExecuteReturn(EventHandlers.OnCheckUserKiller, aIndex, bIndex)
end

function BridgeFunction_OnItemGet(aIndex, index, item)
    for _, func in ipairs(EventHandlers.OnItemGet or {}) do
        if func(aIndex, index, item) == 0 then return 0 end
    end
    return 1
end

function BridgeFunction_OnItemDrop(aIndex, inventorySlot, item)
    for _, func in ipairs(EventHandlers.OnItemDrop or {}) do
        if func(aIndex, inventorySlot, item) == 0 then return 0 end
    end
    return 1
end

------------------------------------------------------
-- Novos eventos adicionados
------------------------------------------------------

function BridgeFunction_OnMapChange(aIndex, oldMap, newMap)
    SafeExecute(EventHandlers.OnMapChange, aIndex, oldMap, newMap)
end

function BridgeFunction_OnTradeStart(aIndex, bIndex)
    SafeExecute(EventHandlers.OnTradeStart, aIndex, bIndex)
end

function BridgeFunction_OnTradeConfirm(aIndex, bIndex)
    SafeExecute(EventHandlers.OnTradeConfirm, aIndex, bIndex)
end

function BridgeFunction_OnValidateSkillUse(aIndex, skillIndex, target)
    if not EventHandlers.OnValidateSkillUse then
        return true 
    end
    for _, func in ipairs(EventHandlers.OnValidateSkillUse) do
        local result = func(aIndex, skillIndex, target)
        if result == false or result == 0 then
            return false
        end
    end
    return true
end

------------------------------------------------------
-- Retorna a tabela (opcional, se usado como módulo)
------------------------------------------------------
return {
    EventHandlers = EventHandlers,
    BridgeFunctionAttach = BridgeFunctionAttach
}