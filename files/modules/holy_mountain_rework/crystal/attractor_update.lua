local entity_id = GetUpdatedEntityID()
local self = GetUpdatedComponentID()

local curr_crystal = tonumber(ComponentGetValue2(self, "script_pressure_plate_change"))


local x,y = EntityGetTransform(entity_id)
local new_crystal
local new_spark
for _,crystal in ipairs(EntityGetInRadiusWithTag(x, y, 65, "hm_crystal")) do
	if crystal == curr_crystal then return end
	new_crystal = crystal
	local pec = EntityGetFirstComponent(crystal, "ParticleEmitterComponent")
	if pec then
		new_spark = ComponentGetValue2(pec, "emitted_material_name")
		break
	else
		for _,child in ipairs(EntityGetAllChildren(crystal) or {}) do
			pec = EntityGetFirstComponent(child, "ParticleEmitterComponent")
			if pec then
				new_spark = ComponentGetValue2(pec, "emitted_material_name")
				break
			end
		end
	end
end

ComponentSetValue2(self, "script_pressure_plate_change", tostring(new_crystal))

if new_spark then
	for _,pec in ipairs(EntityGetComponent(entity_id, "ParticleEmitterComponent") or {}) do
		ComponentSetValue2(pec, "emitted_material_name", new_spark)
	end
end