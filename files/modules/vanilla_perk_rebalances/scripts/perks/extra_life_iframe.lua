function damage_about_to_be_received(dmg)
	local eid = GetUpdatedEntityID()
	local dmc = EntityGetFirstComponent(eid, "DamageModelComponent")

	if dmc then
		local max_hp = ComponentGetValue2(dmc, "max_hp")
		ComponentSetValue2(dmc, "hp", math.min(4, max_hp))
	end

	return 0, 0
end
