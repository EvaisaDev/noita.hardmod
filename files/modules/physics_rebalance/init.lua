local hooks = {} ---@type hooks
local utils = dofile_once("mods/noita.hardmod/lib/utilities.lua") ---@type utils
local nxml = dofile_once("mods/noita.hardmod/lib/nxml/nxml.lua") ---@type nxml

local dir = utils.module_dir.."physics_rebalance/"


-- Tablets & statues are no more
function hooks.new_eid(eid)
	if not EntityHasTag(eid, "enemy") then return end

	local dmc = EntityGetComponent(eid, "DamageModelComponent")
	if not dmc then return end

	for _,comp in pairs(dmc) do
		ComponentObjectSetValue2(comp, "damage_multipliers", "physics_hit",
			ComponentObjectGetValue2(comp, "damage_multipliers", "physics_hit") * 0.6
		)
	end

	EntityAddComponent2(eid, "LuaComponent", {
		execute_every_n_frame = -1,
		script_damage_about_to_be_received = dir.."scripts/physics_damage_handler.lua"
	})
end

local target_physics_items = {
	"data/entities/items/books/base_book.xml",
	"data/entities/base_item_projectile.xml",
}

for _,path in ipairs(target_physics_items) do
	for xml in nxml.edit_file(path) do
		xml:add_child(
			nxml.new_element("LuaComponent", {
				_tags = "enabled_in_world",
				script_enabled_changed=dir.."scripts/check_player_cheese_throw.lua",
				execute_every_n_frame="-1",
			})
		)
		local proj_comp = xml:first_of("ProjectileComponent")
		if proj_comp then proj_comp.attr.damage = "0" end
	end
end
-- Nerf Tablets to not lose mWhoShot when dragged out of the inventory

return hooks