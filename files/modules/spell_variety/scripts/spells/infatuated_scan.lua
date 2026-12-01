local utils = dofile_once( "mods/noita.hardmod/lib/utilities.lua" ) ---@type utils
local biome_index = dofile_once("mods/noita.hardmod/lib/biome_index.lua")

local MAX_DIST_FROM_PLAYER = 100
local TARGET_LIFETIME = 150

local effect = GetUpdatedEntityID()
local owner = EntityGetRootEntity(effect)
local x, y = EntityGetTransform(owner)

local player = utils.GetInternalInt(owner, "hardmod_infatuated_with") or -1
if player == -1 or (not EntityGetIsAlive(player)) then
	EntityKill(effect)
	return
end

local cdatacomp = EntityGetFirstComponentIncludingDisabled(player, "CharacterDataComponent")
if not cdatacomp then return end

local px, py = EntityGetTransform(player)
local dist = utils.GetDistance(x, y, px, py)
local can_owner_teleport = not EntityHasTag(owner, "glue_NOT")
local is_player_not_in_hm = biome_index[DebugBiomeMapGetFilename(px, py)] ~= "holy_mountain"
local is_player_grounded = ComponentGetValue2(cdatacomp, "is_on_ground")

-- if the player is too far away, teleport this enemy to the player - unless they're in a HM
if dist > MAX_DIST_FROM_PLAYER
and can_owner_teleport
and is_player_not_in_hm
and is_player_grounded then
	utils.Teleport(owner, px, py)
end

-- local ctrl_comp = EntityGetFirstComponentIncludingDisabled(player, "ControlsComponent")
-- if ctrl_comp and utils.GetDistance(x, y, px, py) < 100 then
-- 	-- local mButtonFrameFire = ComponentGetValue2(ctrl_comp, "mButtonDownFire")
-- 	-- local fire_just_pressed = GameGetFrameNum() - mButtonFrameFire == 0
-- 	if ComponentGetValue2(ctrl_comp, "mButtonDownFire") then
-- 		local target = EntityGetWithName("hardmod.infatuated_target")
-- 		local mx, my = DEBUG_GetMouseWorld()
-- 		if target and target ~= 0 then
-- 			EntitySetTransform(target, mx, my)

-- 			local lt_comp = EntityGetFirstComponentIncludingDisabled(target, "LifetimeComponent")
-- 			if lt_comp then
-- 				ComponentSetValue2(lt_comp, "kill_frame", GameGetFrameNum() + TARGET_LIFETIME)
-- 			end
-- 		else
-- 			EntityLoad("mods/noita.hardmod/files/modules/spell_variety/entities/spells/infatuated_invis_target.xml", mx, my)
-- 			GamePlaySound("data/audio/Desktop/misc.bank", "game_effect/teleport/tick", px, py)
-- 		end
-- 	end
-- end
