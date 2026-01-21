murequire("Define")
murequire("LuaScript.System.ScriptCore")

local function Comandos_OnCommandManager(aIndex, code, arg)
	-- La lógica de tu comando iría aquí...
	
	return 0
end

BridgeFunctionAttach("OnCommandManager", Comandos_OnCommandManager)