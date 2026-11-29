dofile_once("mods/noita.hardmod/files/modules/trial_perks/scripts/trial_perk_utils.lua")
local utils = dofile_once( "mods/noita.hardmod/lib/utilities.lua" ) ---@type utils

if (tonumber(GlobalsGetValue("hardmod_interbellum_start_y")) or 0) == 0 then return end

local enemies_killed = tonumber(StatsGetValue("enemies_killed"))
local start_kc = tonumber(GlobalsGetValue("hardmod_interbellum_start_kc"))

if enemies_killed > start_kc then
	local player = EntityGetRootEntity(GetUpdatedEntityID())

	GamePrintImportant("$hardmod_perk_interbellum_msg_fail")
	utils.EntityRemoveAllByTag(player, "hardmod_interbellum")
	SwapPerkIconForSpent(player, "$hardmod_perk_interbellum_name", false)
	GlobalsSetValue("hardmod_interbellum_start_y", "0")

	local x, y = EntityGetTransform(player)
	GamePlaySound("data/audio/Desktop/animals.bank", "animals/sheep/confused", x, y)
end
