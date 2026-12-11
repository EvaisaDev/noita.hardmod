return function(props)
	for _,prop in ipairs({
		{
			path = "mods/noita.hardmod/files/modules/holy_mountain_rework/crystal/crystal.xml",
			image = "mods/noita.hardmod/files/modules/holy_mountain_rework/crystal/crystal.png",
			material = "hardmod_magic_crystal_red",
			name = "$hardmod_hmrework_crystal",
			tags = "hm_crystal,mortal",
		},
		{
			path = "mods/noita.hardmod/files/modules/holy_mountain_rework/crystal/crystal_base.xml",
			image = "mods/noita.hardmod/files/modules/holy_mountain_rework/crystal/base.png",
			material = "metal_prop",
		},
	}) do
		props[#props+1] = prop
	end
end