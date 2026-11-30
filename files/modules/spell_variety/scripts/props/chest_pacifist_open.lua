local biome_index = dofile_once("mods/noita.hardmod/lib/biome_index.lua")

local function spawn_heart_arrow_spell(chest)
	local x, y = EntityGetTransform(chest)
	CreateItemActionEntity("HARDMOD_CHARMING_ARROW", x, y)
end

function item_pickup(entity_item, entity_who_picked, name)
	spawn_heart_arrow_spell(entity_item)
end

function physics_body_modified( is_destroyed )
	spawn_heart_arrow_spell(GetUpdatedEntityID())
end
