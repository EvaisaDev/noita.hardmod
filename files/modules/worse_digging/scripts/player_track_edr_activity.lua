local utils = dofile_once( "mods/noita.hardmod/lib/utilities.lua" ) ---@type utils
local biome_index = dofile_once("mods/noita.hardmod/lib/biome_index.lua")

-- don't run this script if the maggot is already spawned and active
if GameHasFlagRun("hardmod_maggot_defeated") then return end
if GameHasFlagRun("hardmod_maggot_active") then return end

local player = GetUpdatedEntityID()
local px, py = EntityGetTransform(player)

local biome_origin = biome_index[DebugBiomeMapGetFilename(px, py)]
local biome_north = biome_index[DebugBiomeMapGetFilename(px, py-100)]
local biome_east = biome_index[DebugBiomeMapGetFilename(px+100, py)]
local biome_south = biome_index[DebugBiomeMapGetFilename(px, py+100)]
local biome_west = biome_index[DebugBiomeMapGetFilename(px-100, py)]

GamePrint( biome_origin .. " / " .. biome_north .. " / " .. biome_east .. " / " .. biome_south .. " / " .. biome_west )

if (biome_origin == "edr" or biome_origin == "cursed_rock")
and biome_north == biome_origin
and biome_east == biome_origin
and biome_south == biome_origin
and biome_west == biome_origin then
	local old_count = utils.GetInternalInt(player, "hardmod_edr_tracker_count") or 0
	local new_count = utils.SetInternalInt(player, "hardmod_edr_tracker_count", old_count + 1)
	if new_count == 1 then
		GamePlaySound("data/audio/Desktop/event_cues.bank", "event_cues/orb_distant_monster/create", px, py)
		GameScreenshake(150)
		GamePrintImportant("$hardmod_event_edr_tracker_msg_1", "$hardmod_event_edr_tracker_msg_1_sub")
	elseif new_count == 20 then
		GamePlaySound("data/audio/Desktop/event_cues.bank", "event_cues/orb_distant_monster/create", px, py)
		GameScreenshake(225)
		GamePrintImportant("$hardmod_event_edr_tracker_msg_2", "$hardmod_event_edr_tracker_msg_2_sub")
	end

	if not GameHasFlagRun("hardmod_maggot_ghostly_defeated") then
		if new_count > 20 and new_count < 30 then
			GamePlaySound("data/audio/Desktop/event_cues.bank", "event_cues/heartbeat/create", px, py)
		elseif new_count >= 30 then
			GameScreenshake(300)
			GamePlaySound("data/audio/Desktop/event_cues.bank", "event_cues/sampo_pick/create", px, py)
			GameAddFlagRun("hardmod_maggot_active")

			local maggot = EntityLoad("mods/noita.hardmod/files/modules/worse_digging/entities/enemies/maggot_ghostly.xml", px, py + 300)
			local dmg_comp = EntityGetFirstComponentIncludingDisabled( maggot, "DamageModelComponent")
			if dmg_comp then
				ComponentSetValue2(dmg_comp, "hp", tonumber(GlobalsGetValue("maggot_ghostly_hp", "240000")))
			end
		end
	end
end
