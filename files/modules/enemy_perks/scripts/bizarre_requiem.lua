local entity_id = GetUpdatedEntityID()

local x,y = EntityGetTransform(entity_id)
local ignore = {}
for _,target in ipairs(EntityGetInRadiusWithTag(x, y, 220, "player_unit")) do ignore[target] = true end
for _,target in ipairs(EntityGetInRadiusWithTag(x, y, 220, "polymorphed_player")) do ignore[target] = true end

for _,target in ipairs(EntityGetInRadiusWithTag(x, y, 220, "enemy")) do
	if not ignore[target] then
		ignore[target] = true
		GetGameEffectLoadTo(target, "POLYMORPH_RANDOM", true)
	end
end

for _,target in ipairs(EntityGetInRadiusWithTag(x, y, 220, "enemy")) do
	if not ignore[target] then
		ignore[target] = true
		GetGameEffectLoadTo(target, "POLYMORPH_RANDOM", true)
	end
end

GamePlaySound("data/audio/Desktop/projectiles.bank", "explosions/box", x, y)
GameScreenshake(50)

EntityKill(entity_id)