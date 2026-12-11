local items = dofile_once("mods/component-explorer/spawn_data/items.lua")

for _,custom_item in ipairs(dofile_once("mods/noita.hardmod/files/scripts/items.lua")) do
	items[#items+1] = {
		file=custom_item.path,
		item_name=custom_item.name,
		origin="$mod.noita.hardmod",
		tags=custom_item.tags or "",
	}
end