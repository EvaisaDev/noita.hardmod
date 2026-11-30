dofile_once( "data/scripts/lib/utilities.lua" )

local effect = GetUpdatedEntityID()
local owner = EntityGetRootEntity(effect)
local x, y = EntityGetTransform(owner)

if owner then
	LoadGameEffectEntityTo(owner, "data/entities/misc/effect_berserk.xml", true)
end
