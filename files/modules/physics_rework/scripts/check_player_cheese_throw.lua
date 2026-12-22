local utils = dofile_once("mods/noita.hardmod/lib/utilities.lua") ---@type utils

function enabled_changed(_, is_enabled)
    local entity_id = GetUpdatedEntityID()
	local proj_comp = EntityGetFirstComponentIncludingDisabled(entity_id, "ProjectileComponent")
	if not proj_comp then return end

	if is_enabled and ComponentGetValue2(proj_comp, "mWhoShot") == 0 then
        local x,y = EntityGetTransform(entity_id)
        ComponentSetValue2(proj_comp, "mWhoShot", EntityGetClosestWithTag(x, y, "player_unit"))
        EntityAddTag(entity_id, "player_projectile")
	end
end