local props = dofile_once("mods/component-explorer/spawn_data/props.lua")

for _,custom_prop in ipairs(dofile_once("mods/noita.hardmod/files/scripts/props.lua")) do
	props[#props+1] = {
		file = custom_prop.path,
		image = custom_prop.image,
		material = custom_prop.material,
		name = custom_prop.name,
		origin = "$mod.noita.hardmod",
		tags = custom_prop.tags or "",
	}
end