local plr = LocalPlayer()

local function MenuOpen()
    local panel = vgui.Create("DFrame")
    panel:SetPos(ScrW() * 0.5, ScrH() * 0.5)
    panel:SetSize(200, 200)
    panel:SetDraggable(true)
    panel:SetSizable(true)
    panel:ShowCloseButton(true)
    gui.EnableScreenClicker(true)
    panel.OnClose = function()
	gui.EnableScreenClicker(false)
    end
    panel.OnRemove = function()
	gui.EnableScreenClicker(false)
    end

    local sound = vgui.Create("DButton", panel)
    sound:SetPos(50, 50)
    
    sound:SetText("Play a beep")
    sound:SetSize(100, 35)
    sound:SetMouseInputEnabled(true)
    sound:SetKeyboardInputEnabled(false)

    local sounds, _ = file.Find("sound/buttons/*.wav", "hl2")
    sound.DoClick = function()
	local pickedsound = table.Random(sounds)
	if pickedsound ~= nil then
	    EmitSound("buttons/" .. pickedsound, Vector(0, 0, 0), -2)
	else
	    EmitSound("buttons/button1.wav", Vector(0, 0, 0), -2)
	end
    end


end
concommand.Add("openmyui", MenuOpen)

