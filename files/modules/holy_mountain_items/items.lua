return function(items)
	for _,item in ipairs({
		{
			path = "mods/noita.hardmod/files/modules/holy_mountain_items/entities/heal_shop.xml",
			name = "$hardmod_item_ring_of_returning_name"
		},
		{
			path = "mods/noita.hardmod/files/modules/holy_mountain_items/entities/spell_refresh_shop.xml",
			name = "$hardmod_item_ring_of_returning_name"
		},
		{
			path = "mods/noita.hardmod/files/modules/holy_mountain_items/entities/ring_of_returning.xml",
			name = "$hardmod_item_ring_of_returning_name"
		},
		{
			path = "mods/noita.hardmod/files/modules/holy_mountain_items/entities/ring_of_elevation.xml",
			name = "$hardmod_item_ring_of_elevation_name"
		},
	}) do
		items[#items+1] = item
	end
end