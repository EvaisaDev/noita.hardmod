return function(items)
	for _,item in ipairs({
		{
			path = "mods/noita.hardmod/files/modules/vanilla_perk_rebalances/entities/items/cheese.xml",
			name = "$hardmod_item_cheese_name"
		},
		{
			path = "mods/noita.hardmod/files/modules/vanilla_perk_rebalances/entities/items/spell_gem.xml",
			name = "$hardmod_item_spell_gem"
		},
		{
			path = "mods/noita.hardmod/files/modules/vanilla_perk_rebalances/entities/items/toolbox.xml",
		},
	}) do
		items[#items+1] = item
	end
end