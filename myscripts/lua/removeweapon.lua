



local function MenuOpen()
    local panel = vgui.Create("DFrame")
    
    panel:SetPos(ScrW() * 0.5, ScrH() * 0.5)
    panel:SetSize(400, math.Clamp(((player.GetCount() * 22) + 40), 200, math.huge))

    panel:ShowCloseButton(true)
    gui.EnableScreenClicker(true)
    panel.OnClose = function()
	gui.EnableScreenClicker(false)
    end
    panel.OnRemove = function()
	gui.EnableScreenClicker(false)
    end
    local pthink = panel.Think
    local starttime = CurTime() + 1
    function panel:Think()
	if pthink then 
	    pthink(self)
	end
	if !vgui.CursorVisible() and IsValid(self) and starttime < CurTime() then
	    self:Remove()
	end
    end

    panel:SetDraggable(true)
    panel:SetSizable(true)

    local clicked = false
    local wpanel = vgui.Create("DPanel", panel, "wpanel")
    wpanel:SetSize(200, 200)
    wpanel:Dock(RIGHT)

    local scroll = vgui.Create("DScrollPanel", wpanel)
    scroll:Dock(FILL)

    

    for _, plr in ipairs(player.GetAll()) do
	if !IsValid(plr) then return end

	local x, y = panel:GetSize()
	
	local button = vgui.Create("DButton", panel)
	button:Dock(TOP)
	button:SetText(plr:Nick())
        button:SetMouseInputEnabled(true)
        button:SetKeyboardInputEnabled(false)


	button.DoClick = function()
	    
	    if clicked == true then
		scroll:Clear()

		clicked = false
	    end

	    local wbc = 0
	    if plr:Alive() and IsValid(plr) and clicked == false then

		clicked = true


		for _, weapon in ipairs(plr:GetWeapons()) do	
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
