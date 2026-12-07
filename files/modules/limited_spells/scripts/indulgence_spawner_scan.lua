local utils = dofile_once( "mods/noita.hardmod/lib/utilities.lua" ) ---@type utils

local INDULGENCE_COST = 1000

local spawner = GetUpdatedEntityID()
local ptc_comp = EntityGetFirstComponentIncludingDisabled(spawner, "ParticleEmitterComponent")
if not ptc_comp then return end
local x, y = EntityGetTransform(spawner)
if not EntityGetInRadiusWithTag(x, y, 128, "player_unit")[1] then return end

local function count_shop_items()
	local result = 0
	for _,card_action in pairs(EntityGetInRadiusWithTag(x, y, 128, "card_action")) do
		local cost_comp = EntityGetFirstComponentIncludingDisabled(card_action, "ItemCostComponent")
		if cost_comp ~= nil then
			result = result + 1
		end
	end
	for _,wand in pairs(EntityGetInRadiusWithTag(x, y, 128, "wand") or {}) do
		local cost_comp = EntityGetFirstComponentIncludingDisabled(wand, "ItemCostComponent")
		if cost_comp ~= nil then
			result = result + 1
		end
	end

	return result
end

local init_count = utils.GetInternalInt(spawner, "shop_item_count") or -1
local current_count = count_shop_items()
local purchased_items = init_count - current_count
local hint_threshold = math.floor(init_count / 2)
if init_count == -1 then
	utils.SetInternalInt(spawner, "shop_item_count", current_count)
elseif purchased_items >= hint_threshold then
	local total = init_count - hint_threshold
	ComponentSetValue2(ptc_comp, "emission_chance", (100 / total) * (total - current_count + 1))
end
-- if there are no shop items left, spawn Indulgence
if current_count > 0 then return end

local sx, sy = x + 88, y
EntityLoad("mods/noita.hardmod/files/modules/limited_spells/entities/misc/indulgence_emitter.xml", sx, sy)
GamePlaySound("data/audio/Desktop/projectiles.snd", "player_projectiles/crumbling_earth/create", sx, sy)

local indulgence = CreateItemActionEntity("HARDMOD_SPELL_INDULGENCE", sx, sy)
EntityAddComponent2(indulgence, "ItemCostComponent", {
	_tags = "shop_cost,enabled_in_world",
	cost = INDULGENCE_COST,
	stealable = true
})

EntityAddComponent2(indulgence, "LuaComponent", {
	script_item_picked_up = "data/scripts/items/shop_effect.lua",
})

-- show the cost
local offsetx = 6
local text = tostring(INDULGENCE_COST)
local textwidth = 0
for i=1,#text do
	local l = string.sub(text, i, i)

	if l ~= "1" then textwidth = textwidth + 6
	else textwidth = textwidth + 3 end
end
offsetx = textwidth * 0.5 - 0.5
EntityAddComponent2(indulgence, "SpriteComponent", {
	_tags = "shop_cost,enabled_in_world",
	image_file = "data/fonts/font_pixel_white.xml",
	is_text_sprite = true,
	offset_x = offsetx,
	offset_y = 25,
	update_transform = true,
	update_transform_rotation = false,
	text = tostring(INDULGENCE_COST),
	z_index = -1,
})

AddFlagPersistent("hardmod_unlocked_indulgence")

EntityKill(spawner)
