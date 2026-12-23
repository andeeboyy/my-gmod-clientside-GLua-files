CreateClientConVar("cl_sounddelay_speed", 18004.07)

local function SoundDelay()
    if hook.GetTable()["EntityEmitSound"] and hook.GetTable()["EntityEmitSound"]["sounddelay"] then
    	hook.Remove("EntityEmitSound", "sounddelay")
	print("Sound Delay off")
    else
	print("Sound Delay on")
    	local plr = LocalPlayer()
	local listen = true
    	hook.Add("EntityEmitSound", "sounddelay", function(data)
	    local pos = data.Pos

	    if !pos then return end

	    if !listen then return end

	    local dist = plr:GetShootPos():Distance(pos)
	    local soundspeed = GetConVar("cl_sounddelay_speed"):GetFloat()
	    timer.Simple(dist / soundspeed, function()
		listen = false
		if IsValid(data.Entity) then
		    data.Entity:EmitSound(data.SoundName, data.SoundLevel, data.Pitch, data.Volume, data.Channel, data.Flags, data.DSP)
		else
		    EmitSound(data.SoundName, pos, 0, CHAN_STATIC, data.Volume, data.SoundLevel, data.Flags, data.Pitch, data.DSP)
		end
		listen = true
	    end)
	    return false
	end)
    end
end

concommand.Add("SoundDelay", SoundDelay)