



local function MenuOpen()
    local panel = vgui.Create("DFrame")
    panel:SetPos(ScrW() * 0.5, ScrH() * 0.5)
    panel:SetSize(200, 0)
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
	    if timer.Exists(player:Nick() .. "_toolban") then
	    	timer.Remove(player:Nick() .. "_toolban")
	    else
    	    	timer.Create(player:Nick() .. "_toolban", 0, 0, function() 
	    	    if IsValid(player) and player:Alive() then
	    	    	local tool = player:GetWeapon("gmod_tool")
			local index = tool:EntIndex()
            	    	if IsValid(tool) and index > game.MaxPlayers() then
	         	    RunConsoleCommand("ent_remove", index)
	    	    	end
		    end
	    	end)
    	    end
    	end
    end
end

concommand.Add("OpenToolBanUI", MenuOpen)
