function item_pickup(item, picked_by)
	local has_amplified_items_perk
	for _,child in ipairs(EntityGetAllChildren(picked_by, "perk_entity") or {}) do
		local ui_icon_comp = EntityGetFirstComponentIncludingDisabled(child, "UIIconComponent")
		if ui_icon_comp and ComponentGetValue2(ui_icon_comp, "icon_sprite_file")
				== "mods/noita.hardmod/files/modules/vanilla_perk_rebalances/ui_gfx/perks/item_immunities_016.png" then
			has_amplified_items_perk = true
		end
	end

	if has_amplified_items_perk then
		for _,comp in ipairs(EntityGetAllComponents(item)) do
			if ComponentHasTag(comp, "hardmod_amplified_item") then
				ComponentAddTag(comp, "enabled_in_inventory")
				EntitySetComponentIsEnabled(item, comp, true)
			end
		end
	else
		for _,comp in ipairs(EntityGetAllComponents(item)) do
			if ComponentHasTag(comp, "hardmod_amplified_item") then
				ComponentRemoveTag(comp, "enabled_in_inventory")
				EntitySetComponentIsEnabled(item, comp, false)
			end
		end
	end
end