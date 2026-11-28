local eid = GetUpdatedEntityID()
local dmc = EntityGetFirstComponent(eid, "DamageModelComponent")
local count = tonumber(GlobalsGetValue("hardmod_extra_life_count")) or 0

for _,comp in pairs(EntityGetComponent(eid, "LuaComponent", "extra_life_iframe") or {}) do
	EntityRemoveComponent(eid, comp)
end

if dmc then
	local max_hp = ComponentGetValue2(dmc, "max_hp")
	ComponentSetValue2(dmc, "hp", math.min(4, max_hp))

	if count == 0 then
		ComponentSetValue2(dmc, "wait_for_kill_flag_on_death", false)
	end
end
