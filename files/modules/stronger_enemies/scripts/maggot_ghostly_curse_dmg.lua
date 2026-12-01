local RADIUS = 40

local maggot = GetUpdatedEntityID()
local x,y = EntityGetTransform(maggot)

local nearby_mortals = EntityGetInRadiusWithTag(x, y, RADIUS, "mortal")
for _,mortal in ipairs(nearby_mortals) do
	EntityInflictDamage(mortal, 0.4, "DAMAGE_CURSE", "$hardmod_death_cause_maggot_ghostly", "NORMAL", 0, 0, maggot)
	EntityAddRandomStains(mortal, CellFactory_GetType("material_darkness"), 20)
end
