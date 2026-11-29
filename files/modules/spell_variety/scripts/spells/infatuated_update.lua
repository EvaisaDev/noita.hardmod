local utils = dofile_once( "mods/noita.hardmod/lib/utilities.lua" ) ---@type utils
local biome_index = dofile_once("mods/noita.hardmod/lib/biome_index.lua")

local MAX_DIST_FROM_PLAYER = 100
local TARGET_LIFETIME = 150

local effect = GetUpdatedEntityID()
local owner = EntityGetRootEntity(effect)
local x, y = EntityGetTransform(owner)

local player = utils.GetInternalInt(owner, "hardmod_infatuated_with") or -1
if player == -1 then return end
local px, py = EntityGetTransform(player)

local ctrl_comp = EntityGetFirstComponentIncludingDisabled(player, "ControlsComponent")
if ctrl_comp and utils.GetDistance(x, y, px, py) < 100 and utils.GetHeldWand(player) ~= nil then
	-- local mButtonFrameFire = ComponentGetValue2(ctrl_comp, "mButtonDownFire")
	-- local fire_just_pressed = GameGetFrameNum() - mButtonFrameFire == 0
	if ComponentGetValue2(ctrl_comp, "mButtonDownFire") then
		local target = EntityGetWithName("hardmod.infatuated_target")
		local mx, my = DEBUG_GetMouseWorld()
		if target and target ~= 0 then
			EntitySetTransform(target, mx-2, my+4)

			local lt_comp = EntityGetFirstComponentIncludingDisabled(target, "LifetimeComponent")
			if lt_comp then
				ComponentSetValue2(lt_comp, "kill_frame", GameGetFrameNum() + TARGET_LIFETIME)
			end
		else
			EntityLoad("mods/noita.hardmod/files/modules/spell_variety/entities/spells/infatuated_invis_target.xml", mx-2, my+4)
			GamePlaySound("data/audio/Desktop/misc.bank", "game_effect/teleport/tick", px, py)
		end
	end
end