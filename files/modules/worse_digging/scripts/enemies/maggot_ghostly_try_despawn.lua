local utils = dofile_once( "mods/noita.hardmod/lib/utilities.lua" ) ---@type utils
local biome_index = dofile_once("mods/noita.hardmod/lib/biome_index.lua")

local maggot = GetUpdatedEntityID()
local x, y = EntityGetTransform(maggot)

-- despawn only if there are no nearby players
local all_players = EntityGetWithTag("player_unit")
local are_no_players_in_edr = true
for _,player in ipairs(all_players) do
	local px, py = EntityGetTransform(player)
	local player_biome = biome_index[DebugBiomeMapGetFilename(px, py)]
	if player_biome == "edr" or player_biome == "cursed_rock" then
		are_no_players_in_edr = false
	end
end

if are_no_players_in_edr then
	local nearby_players = EntityGetInRadiusWithTag( x, y, 800, "player_unit" )
	if not nearby_players or #nearby_players == 0 then
		
		-- store the maggot's remaining hp
		local dmg_comp = EntityGetFirstComponentIncludingDisabled( maggot, "DamageModelComponent" )
		if dmg_comp then
			local p_hp = ComponentGetValue2( dmg_comp, "hp" )
			GlobalsSetValue("maggot_ghostly_hp", tostring(p_hp))
		end

		-- "kill" the maggot
		GameRemoveFlagRun("hardmod_maggot_active")
		EntityKill(maggot)
	end
end
