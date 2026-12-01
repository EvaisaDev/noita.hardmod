local utils = dofile_once( "mods/noita.hardmod/lib/utilities.lua" ) ---@type utils
local biome_index = dofile_once("mods/noita.hardmod/lib/biome_index.lua")

-- don't run this script if the maggot is already spawned and active
if GameHasFlagRun("hardmod_maggot_active") then return end
-- or defeated
if GameHasFlagRun("hardmod_maggot_defeated") then return end

local tracker = GetUpdatedEntityID()
local player = EntityGetRootEntity(tracker)
local px, py = EntityGetTransform(player)

-- next line is for when we want it to only spawn in PWs
if GetParallelWorldPosition(px, py) == 0 then return end
-- don't spawn the maggot if the player is in the first PW wall
if math.abs(px) < 21100 then return end


local function get_magnitude(x, y)
	local result = math.sqrt(x ^ 2 + y ^ 2)
	return result
end

local biome_origin = biome_index[DebugBiomeMapGetFilename(px, py)]
local biome_north = biome_index[DebugBiomeMapGetFilename(px, py-100)]
local biome_east = biome_index[DebugBiomeMapGetFilename(px+100, py)]
local biome_south = biome_index[DebugBiomeMapGetFilename(px, py+100)]
local biome_west = biome_index[DebugBiomeMapGetFilename(px-100, py)]

local old_count = utils.GetInternalInt(tracker, "hardmod_edr_tracker_count") or 0

if biome_origin == "edr"
and biome_north == biome_origin
and biome_east == biome_origin
and biome_south == biome_origin
and biome_west == biome_origin then
	local new_count = utils.SetInternalInt(tracker, "hardmod_edr_tracker_count", old_count + 1)
	if new_count == 1 then
		GamePlaySound("data/audio/Desktop/event_cues.bank", "event_cues/orb_distant_monster/create", px, py)
		GameScreenshake(150)
		GamePrintImportant("$hardmod_event_edr_tracker_msg_1", "$hardmod_event_edr_tracker_msg_1_sub")
	elseif new_count == 20 then
		GamePlaySound("data/audio/Desktop/event_cues.bank", "event_cues/orb_distant_monster/create", px, py)
		GameScreenshake(225)
		GamePrintImportant("$hardmod_event_edr_tracker_msg_2", "$hardmod_event_edr_tracker_msg_2_sub")
	end

	if new_count > 20 and new_count < 30 then
		GamePlaySound("data/audio/Desktop/event_cues.bank", "event_cues/heartbeat/create", px, py)
	elseif new_count >= 30 then
		GameScreenshake(300)
		GamePlaySound("data/audio/Desktop/event_cues.bank", "event_cues/sampo_pick/create", px, py)
		GameAddFlagRun("hardmod_maggot_active")

		local spawn_offset_x, spawn_offset_y = 0, 400
		local velo_comp = EntityGetFirstComponentIncludingDisabled(player, "VelocityComponent")
		if velo_comp then
			local pvx, pvy = ComponentGetValue2(velo_comp, "mVelocity")
			local vec_length = get_magnitude(pvx, pvy)
			GamePrint(vec_length)
			if vec_length > 0 then
				local pvx_norm, pvy_norm = pvx / vec_length, pvy / vec_length
				spawn_offset_x = pvx_norm * 400
				spawn_offset_y = pvy_norm * 400
				GamePrint(spawn_offset_x .. " / " .. spawn_offset_y)
			end
		end

		-- EntitySetTransform(EntityGetWithTag("player_unit")[1], -1777, 1410)

		local maggot = EntityLoad(
			"mods/noita.hardmod/files/modules/worse_digging/entities/enemies/maggot_ghostly.xml",
			px + spawn_offset_x,
			py + spawn_offset_y)
		local dmg_comp = EntityGetFirstComponentIncludingDisabled( maggot, "DamageModelComponent")
		if dmg_comp then
			ComponentSetValue2(dmg_comp, "hp", tonumber(GlobalsGetValue("maggot_ghostly_hp", "3680")))
		end
		utils.SetInternalInt(tracker, "hardmod_edr_tracker_count", 25)
	end
elseif old_count >= 25 then
	utils.SetInternalInt(tracker, "hardmod_edr_tracker_count", 25)
end
