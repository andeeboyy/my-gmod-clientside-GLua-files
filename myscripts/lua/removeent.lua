


local function UniqueValuesInTable(t)
    local found = {}
    local unique = {}

    for _, v in pairs(t) do
	if !istable(v) and !found[v] then
	    found[v] = true
	    table.insert(unique, v)
	end
    end
    return unique
end

local function MenuOpen()
    local rendertarget = nil

    local panel = vgui.Create("DFrame")
    
    panel:SetPos(ScrW() * 0.5, ScrH() * 0.5)
    

    panel:ShowCloseButton(true)
    gui.EnableScreenClicker(true)
    panel.OnClose = function()
	gui.EnableScreenClicker(false)
	hook.Remove("PostDrawTranslucentRenderables", "drawboxofhoveredent")
    end
    panel.OnRemove = function()
	gui.EnableScreenClicker(false)
	hook.Remove("PostDrawTranslucentRenderables", "drawboxofhoveredent")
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

    local scrollpanel = vgui.Create("DScrollPanel", panel)
    scrollpanel:Dock(FILL)

    local entities = ents.GetAll()


    local function GetClassNames()
	local found = {}
	local allclasses = {}
	
	for _, entity in ents.Iterator() do
	    local class = entity:GetClass()
	    table.insert(allclasses, class)
	end
	local uniqueclasses = UniqueValuesInTable(allclasses)

	return uniqueclasses
    end

    

    local classes = GetClassNames()

    panel:SetSize(400, math.Clamp(((table.Count(classes) * 22) + 40), 0, 500))

    for _, entclass in pairs(classes) do
	if !entclass then return end

	local x, y = panel:GetSize()
	
	local button = scrollpanel:Add("DButton")
	button:Dock(TOP)
	button:SetText(entclass)
        button:SetMouseInputEnabled(true)
        button:SetKeyboardInputEnabled(false)

	local c, d = nil

	
	button.DoClick = function()
	    
	    if clicked == true then
		scroll:Clear()

		clicked = false
	    end


	    if clicked == false then

		clicked = true


		for _, ent in ipairs(ents.FindByClass(entclass)) do	
		    if !IsValid(scroll) then return end

		    local dist = LocalPlayer():GetShootPos():Distance(ent:WorldSpaceCenter())

		    local entbutton = scroll:Add("DButton")
		    entbutton:Dock(TOP)
		    entbutton:SetText("Distance " .. math.Round(dist) .. ", Index: " .. ent:EntIndex())
		    entbutton:SetZPos(dist)
		    entbutton:SetMouseInputEnabled(true)
		    entbutton:SetKeyboardInputEnabled(false)
		    entbutton.DoClick = function()
			entbutton:Remove()
			if IsValid(ent) then
			    RunConsoleCommand("ent_remove", ent:EntIndex())
			end
		    end
		    entbutton.OnCursorEntered = function()
			rendertarget = ent
		    end
		    entbutton.OnCursorExited = function()
			rendertarget = nil
		    end
		end
    	    end
    	end
    end
    hook.Add("PostDrawTranslucentRenderables", "drawboxofhoveredent", function()
	if !IsValid(rendertarget) then return end

	

	local min, max = rendertarget:WorldSpaceAABB()
	render.DrawBox(Vector(0, 0, 0), Angle(0, 0, 0), min, max, Color(255, 255, 255, 50))
	cam.IgnoreZ(true)
	render.DrawWireframeBox(Vector(0, 0, 0), Angle(0, 0, 0), min, max, Color(255, 255, 255), true)

	local minobb = rendertarget:OBBMins()
	local maxobb = rendertarget:OBBMaxs()
	if rendertarget:GetPos() and minobb and maxobb then
	    

	    render.SetColorMaterial()

	    
	    render.DrawWireframeBox(rendertarget:GetPos(), rendertarget:GetAngles(), minobb, maxobb, Color(0, 0, 255), true)
	    cam.IgnoreZ(false)
	    render.DrawBox(rendertarget:GetPos(), rendertarget:GetAngles(), minobb, maxobb, Color(0, 0, 255, 100))
	end
	local model = rendertarget:GetModel()
    end)
end

concommand.Add("OpenRemoveEntityUI", MenuOpen)
