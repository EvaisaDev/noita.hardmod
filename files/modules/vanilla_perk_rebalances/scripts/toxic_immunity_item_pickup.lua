local utils = dofile_once("mods/noita.hardmod/lib/utilities.lua") ---@type utils

local toxic_materials = {
	["radioactive_gas"] = true,
	["radioactive_gas_static"] = true,
	["rock_static_radioactive"] = true,
	["ice_radioactive_static"] = true,
	["ice_radioactive_glass"] = true,
	["gold_radioactive"] = true,
	["gold_static_radioactive"] = true,
}

function item_pickup(item, taker)
	local state = ComponentGetIsEnabled(GetUpdatedComponentID())
	if state then
		if taker == item then return end

		EntityAddComponent2(item, "VariableStorageComponent", {
			name = "owner",
			value_int = taker
		})
		local damage_from_material = utils.EntityGetMaterialsThatDamage(taker)
		for _,md in ipairs(damage_from_material) do
			if toxic_materials[md.material] and md.damage ~= 0 then
				EntitySetDamageFromMaterial(taker, md.material, 0)
				EntityAddComponent2(item, "VariableStorageComponent", {
					name = "mat_damage_tracker",
					value_string = md.material,
					value_float = md.damage,
				})
			end
		end
	end
end
