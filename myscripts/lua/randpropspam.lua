local proplist = {}

CreateClientConVar("cl_randprop_spam_saypath", 0)

CreateClientConVar("cl_randprop_spam_mount", 1)

CreateClientConVar("cl_randprop_spam_delay", 1)

CreateClientConVar("cl_randprop_spam_paths", "models", true, false, "Enabled with cl_randprop_spam_custom_paths.\nAdd the path of the directory and seperate with commas")

CreateClientConVar("cl_randprop_spam_custom_paths", 0)

CreateClientConVar("cl_randprop_spam_print", 0)

local doprint = GetConVar("cl_randprop_spam_print"):GetFloat()

local function AddToPropPool(path, tablechosen)
    local mount = GetConVar("cl_randprop_spam_mount"):GetFloat()
    if mount > 0 then
	if file.Exists(path, "GAME") then
    	    local models, _ = file.Find(path .. "/*.mdl", "hl2", "nameasc")

	    for _, propname in ipairs(models) do
	    	if util.IsValidModel(path .. "/" .. propname) then
	    	    table.insert(tablechosen, path .. "/" .. propname)
	    	end
    	    end
	end

    else
	if file.Exists(path, "garrysmod") then
    	    local models, _ = file.Find(path .. "/*.mdl", "garrysmod", "nameasc")

	    for _, propname in ipairs(models) do
	    	if util.IsValidModel(path .. "/" .. propname) then
	    	    table.insert(tablechosen, path .. "/" .. propname)
	    	end
    	    end
	end
    end
end

local custompaths = GetConVar("cl_randprop_spam_custom_paths"):GetFloat()

if custompaths > 0 then
    local paths = GetConVar("cl_randprop_spam_paths"):GetString()

    local pathtable = string.Split(paths, ",")

    for _, setpath in ipairs(pathtable) do
    	AddToPropPool(setpath, proplist)
    end
else

    AddToPropPool("models", proplist)

    AddToPropPool("models/props_c17", proplist)

    AddToPropPool("models/props_borealis", proplist)

    AddToPropPool("models/props_junk", proplist)

    AddToPropPool("models/props_interiors", proplist)

    AddToPropPool("models/props_trainstation", proplist)

    AddToPropPool("models/props_lab", proplist)

    AddToPropPool("models/props_wasteland", proplist)

    AddToPropPool("models/props_buildings", proplist)

    AddToPropPool("models/props_canal", proplist)

    AddToPropPool("models/props_doors", proplist)

    AddToPropPool("models/props_docks", proplist)

    AddToPropPool("models/props_pipes", proplist)

    AddToPropPool("models/props_vehicles", proplist)

    AddToPropPool("models/weapons", proplist)

    AddToPropPool("models/vehicles", proplist)

    AddToPropPool("models/props_rooftop", proplist)

    AddToPropPool("models/props_animated_breakable", proplist)

    AddToPropPool("models/shadertest", proplist)

    AddToPropPool("models/props_combine", proplist)

    AddToPropPool("models/props_debris", proplist)

    AddToPropPool("models/props_vents", proplist)

    AddToPropPool("models/tools", proplist)

    AddToPropPool("models/props_citizen_tech", proplist)

    AddToPropPool("models/props_building_details", proplist)

    AddToPropPool("models/perftest", proplist)

end

local modelchosen = table.Random(proplist)

local sayenabled = GetConVar("cl_randprop_spam_saypath"):GetFloat()

local delay = GetConVar("cl_randprop_spam_delay"):GetFloat()

if timer.Exists("spamrandprop") then
    timer.Remove("spamrandprop")

    print("Random prop spam Off.")

    else

    print("Random prop spam On.")

    timer.Create("spamrandprop", delay, 0, function()
	modelchosen = table.Random(proplist)
	if !modelchosen then return end
	if LocalPlayer():Alive() then
	    RunConsoleCommand("gm_spawn", modelchosen)
	else
	    if GetConVar("sv_cheats"):GetFloat() > 0 then
	        LocalPlayer():ConCommand("ent_create prop_physics model " .. modelchosen)
	    end
	end
	if doprint > 0 then
	    if sayenabled > 0 then
    	    	RunConsoleCommand("say", "Chosen Model: " .. modelchosen)
	    else
    	    	LocalPlayer():PrintMessage(HUD_PRINTTALK, "Model: " .. modelchosen)
	    end
	end

    end)

end