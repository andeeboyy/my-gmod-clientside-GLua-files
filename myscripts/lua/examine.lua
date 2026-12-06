CreateClientConVar("cl_examine_props", 0)
CreateClientConVar("cl_examine_ragdolls", 0)
CreateClientConVar("cl_examine_npcs", 0)
CreateClientConVar("cl_examine_players", 1)
CreateClientConVar("cl_examine_other", 0)
CreateClientConVar("cl_examine_highlight", 1)
CreateClientConVar("cl_examine_highlight_persist", 0)

if hook.GetTable()["HUDPaint"]["examine"] then
    hook.Remove("HUDPaint", "examine")
    hook.Remove("PostDrawTranslucentRenderables", "drawboxofent")
    print("Examine Off.")

    else


    print("Examine On.")
    hook.Add("HUDPaint", "examine", function()
	surface.SetFont("CloseCaption_Bold")
	local enableprops = GetConVar("cl_examine_props"):GetFloat()
	local enableragdolls = GetConVar("cl_examine_ragdolls"):GetFloat()
	local enablenpcs = GetConVar("cl_examine_npcs"):GetFloat()
	local enableplayers = GetConVar("cl_examine_players"):GetFloat()
	local enableother = GetConVar("cl_examine_other"):GetFloat()


	if enableother > 0 then
	    for _, other in ipairs(ents.GetAll()) do
		if IsValid(other) then
		    if !other:IsPlayer() and !other:IsNPC() and !other:IsRagdoll() and other:GetClass() ~= "prop_physics" then
	    	    	local otherpos = other:WorldSpaceCenter()
	    	    	local othermarker = otherpos:ToScreen()
		    	draw.SimpleText("Other Entity" .. " " .. other:GetClass(), "DefaultFixedDropShadow", othermarker.x, othermarker.y, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		    end
	    	end
	    end
	end

	if enableprops > 0 then
            for _, prop in ipairs(ents.FindByClass("prop_physics")) do
	    	surface.SetFont("CloseCaption_Bold")
	    	if prop ~= ent then
		    if IsValid(prop) then
	    	    	local proppos = prop:WorldSpaceCenter()
	    	    	local propmarker = proppos:ToScreen()
	    	    	draw.SimpleText("Prop" .. " " .. prop:GetModel(), "DefaultFixedDropShadow", propmarker.x, propmarker.y, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		    end
	    	end
	    end
	end

	if enableragdolls > 0 then
            for _, rag in ipairs(ents.FindByClass("prop_ragdoll")) do
	    	surface.SetFont("CloseCaption_Bold")
	    	if rag ~= ent then
		    if IsValid(rag) then
	    	    	local ragpos = rag:WorldSpaceCenter()
	    	    	local ragmarker = ragpos:ToScreen()
	    	    	draw.SimpleText("Ragdoll" .. " " .. rag:GetModel(), "DefaultFixedDropShadow", ragmarker.x, ragmarker.y, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		    end
	    	end
	    end
	end
	
	if enablenpcs > 0 then
            for _, npc in ipairs(ents.GetAll()) do
	    	surface.SetFont("CloseCaption_Bold")
	    	if npc ~= ent then
		    if npc:IsNPC() then
		    	if IsValid(npc) then
	    	    	    local npcpos = npc:WorldSpaceCenter()
	    	    	    local npcmarker = npcpos:ToScreen()
	    	    	    draw.SimpleText("NPC" .. " " .. npc:GetClass(), "DefaultFixedDropShadow", npcmarker.x, npcmarker.y, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		    	end
	    	    end
	    	end
	    end
	end

	if enableplayers > 0 then
            for _, player in ipairs(ents.FindByClass("player")) do
	    	surface.SetFont("CloseCaption_Bold")
		if player ~= ent then
		    if IsValid(player) then
	    	    	local pos = player:WorldSpaceCenter()
	    	    	local marker = pos:ToScreen()
		    	local pmaxhealth = player:GetMaxHealth()
		    	local phealth = player:Health()
		    	if player:GetMaxHealth() < 0 then 
		            pmaxhealth = 100
		    	end
		    	local phealthfraction = math.Clamp(phealth / pmaxhealth, 0, 1)
		    	local phgreen = math.Round(phealthfraction * 255)
		    	local phred = math.Round((1 - phealthfraction) * 255)
			local phtextwhite = 255
			if player:Alive() then
			    phtextwhite = 255
			else
			    phtextwhite = 0
			end
	    	    	draw.RoundedBox(10, marker.x - surface.GetTextSize(player:Nick()) / 2 - 5, marker.y - 15, (surface.GetTextSize(player:Nick()) + surface.GetTextSize(player:EntIndex()) + surface.GetTextSize(player:EntIndex())) + 10, 30, Color(phred, phgreen, 0))
	    	    	draw.SimpleText(player:Nick(), "CloseCaption_Bold", marker.x, marker.y, Color(phtextwhite, phtextwhite, phtextwhite), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

	    	    	draw.SimpleText(player:EntIndex(), "CloseCaption_Bold", marker.x + (surface.GetTextSize(player:Nick()) / 2 + surface.GetTextSize(player:EntIndex())), marker.y, Color(0, 0, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

			draw.SimpleText(math.Round(player:WorldSpaceCenter():Distance(LocalPlayer():WorldSpaceCenter())), "CloseCaption_Bold", marker.x, marker.y + 25, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

		    end
		end
	    end
	end

	local plr = LocalPlayer()
	local trace = plr:GetEyeTrace()
	local ent = plr:GetEyeTrace().Entity
	surface.SetFont("CloseCaption_Bold")
	if isentity(ent) and IsValid(ent) then

	    draw.RoundedBox(10, ScrW() / 2 - surface.GetTextSize(tostring(ent:GetClass())) / 2 - 10, ScrH() / 2 + 75, surface.GetTextSize(tostring(ent:GetClass())) + 20, 30, Color(0, 0, 0))
	    draw.SimpleText(tostring(ent:GetClass()), "CloseCaption_Bold", ScrW() / 2, ScrH() / 2 + 90, Color(255, 180, 0), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

	    draw.RoundedBox(10, ScrW() / 2 - surface.GetTextSize(tostring(ent:GetModel())) / 2 - 5, ScrH() / 2 + 105, surface.GetTextSize(tostring(ent:GetModel())) + 10, 30, Color(0, 0, 0))
	    draw.SimpleText(tostring(ent:GetModel()), "CloseCaption_Bold", ScrW() / 2, ScrH() / 2 + 120, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

	    draw.RoundedBox(10, ScrW() / 2 - surface.GetTextSize(tostring(ent:EntIndex())) / 2 - 5, ScrH() / 2 + 135, surface.GetTextSize(tostring(ent:EntIndex())) + 10, 30, Color(0, 0, 0))
	    draw.SimpleText(tostring(ent:EntIndex()), "CloseCaption_Bold", ScrW() / 2, ScrH() / 2 + 150, Color(0, 0, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

	    if ent:GetMaxHealth() > 1 then
	    	draw.RoundedBox(10, ScrW() / 2 - surface.GetTextSize(tostring(ent:Health())) / 2 - 5, ScrH() / 2 + 195, surface.GetTextSize(tostring(ent:Health())) + 10, 30, Color(0, 0, 0))
	    	draw.SimpleText(tostring(ent:Health()), "CloseCaption_Bold", ScrW() / 2, ScrH() / 2 + 210, Color(0, 255, 0), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	    end

	    if ent:IsScripted() then
	    	draw.RoundedBox(10, ScrW() / 2 - surface.GetTextSize("Scripted") / 2 - 5, ScrH() / 2 + 225, surface.GetTextSize("Scripted") + 10, 30, Color(0, 0, 0))
	    	draw.SimpleText("Scripted", "CloseCaption_Bold", ScrW() / 2, ScrH() / 2 + 240, Color(0, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	    end

	end

	local dist = math.Round(trace.HitPos:Distance(LocalPlayer():GetShootPos()))
	local hitposvec = Vector(trace.HitPos.x, trace.HitPos.y, trace.HitPos.z)

	local x = math.Round(hitposvec.x)
	local y = math.Round(hitposvec.y)
	local z = math.Round(hitposvec.z)
	local hitpos = x .. ", " .. y .. ", " .. z

	draw.RoundedBox(10, ScrW() / 2 - surface.GetTextSize(dist) / 2 - 5, ScrH() / 2 - 165, surface.GetTextSize(dist) + 10, 30, Color(0, 0, 0))
	draw.SimpleText(dist, "CloseCaption_Bold", ScrW() / 2, ScrH() / 2 - 150, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

	draw.RoundedBox(10, ScrW() / 2 - surface.GetTextSize(hitpos) / 2 - 5, ScrH() / 2 - 200, surface.GetTextSize(hitpos) + 10, 30, Color(0, 0, 0))
	draw.SimpleText(hitpos, "CloseCaption_Bold", ScrW() / 2, ScrH() / 2 - 185, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	
	local string = "a string"
	if ent:IsNextBot() then
	    string = "NextBot"
	elseif ent:IsNPC() then
	    string = "NPC"
	elseif ent:IsRagdoll() then
	    string = "Ragdoll"
	elseif ent:IsVehicle() then
	    string = "Vehicle"
	elseif ent:IsWeapon() then
	    string = "Weapon"
	elseif ent:IsWorld() then
	    string = "World"
	elseif trace.Hit == false then
	    string = "Nothing?"
	else
	    return
	end
	draw.RoundedBox(10, ScrW() / 2 - surface.GetTextSize(string) / 2 - 5, ScrH() / 2 + 165, surface.GetTextSize(string) + 10, 30, Color(0, 0, 0))
	draw.SimpleText(string, "CloseCaption_Bold", ScrW() / 2, ScrH() / 2 + 180, Color(255, 255, 0), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end)
    local rendertarget = nil
    hook.Add("PostDrawTranslucentRenderables", "drawboxofent", function()
	local highlightenabled = GetConVar("cl_examine_highlight"):GetFloat()
	local persistenabled = GetConVar("cl_examine_highlight_persist"):GetFloat()

	local ent = LocalPlayer():GetEyeTrace().Entity
	if IsValid(ent) and persistenabled > 0 then
	    rendertarget = ent
	end
	if persistenabled < 1 then
	    rendertarget = ent
	end

	if !IsValid(rendertarget) or highlightenabled < 1 then return end

	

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