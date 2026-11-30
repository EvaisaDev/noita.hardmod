local dir = "mods/noita.hardmod/files/modules/greed_curse_rework/"

local old_spawn_hp = spawn_hp
function spawn_hp(x, y, ...)
	old_spawn_hp(x, y, ...)

    if GameHasFlagRun("greed_curse") then EntityLoad("data/entities/misc/greed_curse/greed_crystal.xml", x-280, y-8) end
end