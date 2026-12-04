



local function MenuOpen()
    local panel = vgui.Create("DFrame")
    panel:SetPos(ScrW() * 0.5, ScrH() * 0.5)
    panel:SetSize(400, 0)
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
    local buttons = 0
    local clicked = false
    local wpanel = vgui.Create("DPanel", panel, "wpanel")
    wpanel:SetSize(200, 200)
    wpanel:Dock(RIGHT)

    local scroll = vgui.Create("DScrollPanel", wpanel)
    scroll:Dock(FILL)

    for _, player in ipairs(player.GetAll()) do
	if !IsValid(player) then return end
	buttons = buttons + 1
	local x, y = panel:GetSize()
	panel:SetSize(x, (buttons * 35) + 35)
	local button = vgui.Create("DButton", panel)
	button:Dock(TOP)
	button:SetText(player:Nick())
        button:SetMouseInputEnabled(true)
        button:SetKeyboardInputEnabled(false)


	button.DoClick = function()
	    
	    if clicked == true then
		scroll:Clear()

		clicked = false
	    end

	    local wbc = 0
	    if player:Alive() and IsValid(player) and clicked == false then

		clicked = true


		for _, weapon in ipairs(player:GetWeapons()) do	
		    if !IsValid(scroll) then return end
		    wbc = wbc + 1
		    
		    local wbutton = scroll:Add("DButton")
		    wbutton:Dock(TOP)
		    wbutton:SetText(weapon:GetClass())
		    wbutton:SetMouseInputEnabled(true)
		    wbutton:SetKeyboardInputEnabled(false)
		    wbutton.DoClick = function()
			wbutton:Remove()
			if IsValid(weapon) then
			    RunConsoleCommand("ent_remove", weapon:EntIndex())
			end
		    end
		end
    	    end

    	end
    end
end

concommand.Add("OpenStripWeaponUI", MenuOpen)
