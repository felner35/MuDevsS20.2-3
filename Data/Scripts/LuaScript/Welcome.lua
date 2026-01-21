BridgeFunctionAttach("OnCharacterEntry", "BridgeFunction_OnCharacterEntry")
LogAdd(LOG_BLUE,string.format("SYSTEM SCRIPTS WELCOME - OK - By RafaelxD"))

function BridgeFunction_OnCharacterEntry(aIndex)

	GCNoticeSend(aIndex,0, "<FONT color='#ffffff' size='20'>Bem vindo</FONT>");
	GCNoticeSend(aIndex,0, "<FONT color='#FF0000' size='16'>Mu Supreme Season 20 2-3</FONT>");
	GCNoticeSend(aIndex,0, "<FONT color='#ffff00' size='16'>============</FONT>");
	
end