local utils = dofile_once( "mods/noita.hardmod/lib/utilities.lua" ) ---@type utils

local friend = GetUpdatedEntityID()
local x, y = EntityGetTransform(friend)

local nearby_players = EntityGetInRadiusWithTag( x, y, 115, "player_unit" )
if nearby_players and #nearby_players > 0 then
	local helpless_kills = tonumber(GlobalsGetValue("hardmod.judgement.kills", "0")) or 0
	if helpless_kills < 10 then
		CreateItemActionEntity("HARDMOD_RIGHTEOUS_FORCE", x, y)
	end
	EntityRemoveComponent(friend, GetUpdatedComponentID())
end
