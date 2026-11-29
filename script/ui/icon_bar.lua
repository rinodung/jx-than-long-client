if MODEL_GAMECLIENT ~= 1 then
	return
end

Require("\\script\\protocol.lua")

function IconBar_SendToServer(nIcon)
	if ScriptProtocol == nil then
		return
	end
	local nProtocol = ScriptProtocol["emSCRIPT_PROTOCOL_ICON_BAR"]
	if type(nProtocol) ~= "number" then
		return
	end
	SendScriptDataToServer(nProtocol, nIcon)
end

function OnClickIcon_0()
	IconBar_SendToServer(0)
end

function OnClickIcon_1()
	IconBar_SendToServer(1)
end

function OnClickIcon_2()
	IconBar_SendToServer(2)
end

function OnClickIcon_3()
	IconBar_SendToServer(3)
end

function OnClickIcon_4()
	IconBar_SendToServer(4)
end

function OnClickIcon_5()
	IconBar_SendToServer(5)
end

function OnClickIcon_6()
	IconBar_SendToServer(6)
end

function OnClickIcon_7()
	IconBar_SendToServer(7)
end
