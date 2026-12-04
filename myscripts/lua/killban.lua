

local function MenuOpen()
    local panel = vgui.Create("DFrame")
    panel:SetPos(ScrW() * 0.5, ScrH() * 0.5)
    panel:SetSize(200, (player.GetCount() * 22) + 40)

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

    local buttons = 0
    for _, player in ipairs(player.GetAll()) do
	if !IsValid(player) then return end
	buttons = buttons + 1
	local x, y = panel:GetSize()

	local button = vgui.Create("DButton", panel)
	button:Dock(TOP)
	button:SetText(player:Nick())
        button:SetMouseInputEnabled(true)
        button:SetKeyboardInputEnabled(false)
	button.DoClick = function()
	    if timer.Exists(player:Nick() .. "_killban") then
	    	timer.Remove(player:Nick() .. "_killban")
	    else
    	    	timer.Create(player:Nick() .. "_killban", 0, 0, function() 
	    	    if IsValid(player) and player:Alive() then
	         	RunConsoleCommand("kill", player:Nick())
		    end
	    	end)
    	    end
    	end
    end
end

concommand.Add("OpenKillBanUI", MenuOpen)