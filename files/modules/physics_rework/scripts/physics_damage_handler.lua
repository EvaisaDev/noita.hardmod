function damage_about_to_be_received(amount, x, y, attacker, crit_chance)
	local entity_id = GetUpdatedEntityID()
	local dmc = EntityGetFirstComponent(entity_id, "DamageModelComponent")
	if not (dmc and EntityHasTag(attacker, "player_unit") and ComponentGetValue2(dmc, "mPhysicsDamageThisFrame") ~= 0) then return amount, crit_chance end

	return math.min(150, amount*.4), crit_chance
end