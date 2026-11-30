local utils = dofile_once( "mods/noita.hardmod/lib/utilities.lua" ) ---@type utils

local status = GetUpdatedEntityID()

-- if no infatuated enemies are nearby, remove this effect
local remove_status = true
local enemies = EntityGetWithTag("enemy")
if enemies and #enemies > 1 then
	for i,enemy in ipairs( enemies ) do
		local infat_effect = utils.EntityGetChildByName(enemy, "hardmod.infatuated")
		if infat_effect then
			remove_status = false
		end
	end
end

if remove_status then
	EntityKill(status)
end
