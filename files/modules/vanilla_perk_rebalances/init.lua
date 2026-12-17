local hooks = {}---@type hooks
local dir = "mods/noita.hardmod/files/modules/vanilla_perk_rebalances/"

local nxml = dofile_once("mods/noita.hardmod/lib/nxml/nxml.lua") ---@type nxml
local utils = dofile_once("mods/noita.hardmod/lib/utilities.lua") ---@type utils
local imutil = dofile_once("mods/noita.hardmod/lib/image_utils.lua") ---@type image_utils

local lootlib = dofile_once("mods/noita.hardmod/lib/lootlib.lua") ---@type lootlib
lootlib.add_patch_script(dir.."scripts/lootlib_patch.lua")

ModMaterialsFileAdd(dir.."materials.xml")

local orbrooms = { "00", "01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11" }
for _,num in pairs(orbrooms) do
	ModLuaFileAppend("data/scripts/biomes/orbrooms/orbroom_"..num..".lua", dir.."scripts/appends/orbroom.lua")
end

imutil.ImageOverlay("data/biome_impl/orbroom_visual.png", dir.."gfx/orbroom_visual.png")

-- xml modifications as separate functions for better readability

local function modify_wandstone()
	for xml in nxml.edit_file("data/entities/items/pickup/wandstone.xml") do
		local tags = xml.attr.tags
		if #tags == 0 then xml.attr.tags = "hardmod_wandstone"
		else xml.attr.tags = tags .. ",hardmod_wandstone" end
	end
end

local function modify_mountain_altar()
	for xml in nxml.edit_file("data/entities/animals/boss_centipede/ending/ending_sampo_spot_mountain.xml") do
		xml:add_child(nxml.new_element("LuaComponent", {
			script_source_file=dir.."scripts/appends/altar_tablet_magic.lua",
			execute_every_n_frame="240",
		}))
	end
end

local function modify_xray()
	local path = "data/entities/projectiles/deck/xray.xml"
	local xml = nxml.parse(ModTextFileGetContent(path))
	local proj_comp = xml:first_of("ProjectileComponent")
	if proj_comp then
		proj_comp:set("lifetime", 30)
	end
	ModTextFileSetContent(path, tostring(xml))
end

local function modify_wand_experimenter()
	for file in nxml.edit_file("data/entities/base_wand.xml") do
		file:create_child("LuaComponent", {
			_enabled = true,
			execute_every_n_frame = 2,
			remove_after_executed = true,
			script_source_file = dir.."scripts/perks/wand_experimenter/init.lua"
		})
	end

	ModLuaFileAppend("data/scripts/perks/wand_experimenter.lua", dir.."scripts/perks/wand_experimenter/append.lua")
end


--[[ Spells Materialised ]]
--#region
local spell_card_append_targets = {
	["data/entities/misc/custom_cards/action.xml"] = true,
	["data/entities/base_custom_card.xml"] = true,
}
--#endregion


--[[ Gold Is Dust ]]
--#region
--if ModSettingGet("GID.vanilla_bloody then") then ModMaterialsFileAdd(root.."materials/materials_extra_bloody.xml") end
if ModIsEnabled("prospector-perk") then
	ModLuaFileAppend("mods/prospector-perk/files/perk/prospector.lua", dir.."gold_is_dust/append_prospector.lua")
end
local list_of_nuggets = {
	"data/entities/items/pickup/goldnugget.xml",
	"data/entities/items/pickup/goldnugget_10.xml",
	"data/entities/items/pickup/goldnugget_50.xml",
	"data/entities/items/pickup/goldnugget_200.xml",
	"data/entities/items/pickup/goldnugget_1000.xml",
	"data/entities/items/pickup/goldnugget_10000.xml",
	"data/entities/items/pickup/goldnugget_200000.xml",
	"data/entities/items/pickup/goldnugget_x.xml",
}
local luacomp = nxml.new_element("LuaComponent", {
	script_source_file = dir.."gold_is_dust/nugget_expire.lua",
	script_item_picked_up = dir.."gold_is_dust/nugget_pickup.lua",
	execute_every_n_frame = "-1",
	execute_on_removed = "1"
})
for _, path in ipairs(list_of_nuggets) do
	for xml in nxml.edit_file(path) do xml:add_child(luacomp) end
end
for xml in nxml.edit_file("data/entities/player_base.xml") do
	xml:add_child(nxml.new_element("Entity", {name="hardmod.gold_collect"}, {
		nxml.new_element("InheritTransformComponent", {}, {
			nxml.new_element("Transform", {
				["position.y"]="6"
			})
		}),
		nxml.new_element("MaterialSuckerComponent", {
			material_type = "1",
			suck_tag = "[hardmod.gold]",
			barrel_size="100",
			num_cells_sucked_per_frame="50",
			["randomized_position.min_x"]="-5",
			["randomized_position.max_x"]="5",
			["randomized_position.min_y"]="-4",
			["randomized_position.max_y"]="-1",
		}),
		nxml.new_element("MaterialInventoryComponent"),
		nxml.new_element("LuaComponent", {
			script_source_file=dir.."gold_is_dust/collect_gold.lua"
		})
	}))
end
--#endregion


local function amplify_game_effect(game_effect)
	return function(xml) ---@param xml element
		for gec in xml:each_of("GameEffectComponent") do
			local tags = gec.attr._tags or ""
			if #tags ~= 0 then gec.attr._tags = tags..",hardmod_amplified_item" end
		end
	end
end

local amplified_items = {
	["data/entities/items/pickup/brimstone.xml"] = amplify_game_effect("PROTECTION_FIRE"),
	["data/entities/items/pickup/waterstone.xml"] = amplify_game_effect("BREATH_UNDERWATER"),
	["data/entities/items/pickup/thunderstone.xml"] = amplify_game_effect("PROTECTION_ELECTRICITY"),
	--["data/entities/items/pickup/stonestone.xml"] = amplify_game_effect("toxic_immunity_item"), --we do this below
	["data/entities/items/pickup/wandstone.xml"] = amplify_game_effect("EDIT_WANDS_EVERYWHERE"),
	["mods/noita.hardmod/files/modules/vanilla_perk_rebalances/entities/items/cheese.xml"] = amplify_game_effect("PROTECTION_MELEE"),
	["data/entities/items/pickup/sun/sunseed.xml"] = amplify_game_effect("REMOVE_FOG_OF_WAR"),
	["data/entities/items/pickup/sun/sunstone.xml"] = amplify_game_effect("REMOVE_FOG_OF_WAR"),
	["data/entities/items/pickup/evil_eye.xml"] = function(xml) ---@param xml element
		for elem in  xml:each_child() do
			local tags = elem.attr._tags or ""
			if table.concat({',',tags,','}):find(",magic_eye_check,") then
				elem.attr._tags = tags..",hardmod_amplified_item"
			end
		end
	end,
}

local amplified_item_update = nxml.new_element("LuaComponent", {
	execute_every_n_frame = "-1",
	script_item_picked_up = dir.."scripts/perks/amplify_item.lua"
})
for path,func in pairs(amplified_items) do
	for xml in nxml.edit_file(path) do
		xml:add_child(amplified_item_update)
		func(xml)
	end
end

for xml in nxml.edit_file("data/entities/items/pickup/stonestone.xml") do
	xml:add_children({
		amplified_item_update,
		nxml.new_element("GameEffectComponent", {
			_tags = "enabled_in_hand,hardmod_amplified_item",
			effect = "PROTECTION_RADIOACTIVITY",
		}),
		nxml.new_element("LuaComponent", {
			_tags = "enabled_in_hand,hardmod_amplified_item",
			script_source_file=dir.."scripts/toxic_immunity_item_update.lua",
			execute_every_n_frame = "60",
			script_enabled_changed = dir.."scripts/toxic_immunity_item.lua",
			script_item_picked_up = dir.."scripts/toxic_immunity_item_pickup.lua",
		}),
	})
end




-- Extra Items in HM
local shops = {
	{ biome = "coalmine", x = 78, y = 92 },
	{ biome = "excavationsite", x = 162, y = 106 },
	{ biome = "snowcave", x = 307, y = 114 },
	{ biome = "vault", x = 95, y = 153 },
	{ biome = "crypt", x = 131, y = 156 },
}

for _,shop in pairs(shops) do
	imutil.ImageOverlay(
		"data/biome_impl/"..shop.biome.."/shop.png",
		dir.."gfx/shop_overlay.png",
		shop.x, shop.y
	)
end

imutil.ImageOverlay("data/biome_impl/snowcastle/side_cavern_left.png", dir.."gfx/shop_overlay_hiisi.png", 133, 360)
imutil.ImageOverlay("data/biome_impl/snowcastle/side_cavern_right.png", dir.."gfx/shop_overlay_hiisi.png", 304, 360)

ModLuaFileAppend("data/scripts/biome_scripts.lua", dir.."scripts/appends/biome_scripts.lua")
ModLuaFileAppend("data/scripts/biomes/snowcastle_cavern.lua", dir.."scripts/appends/snowcastle_cavern.lua")
-----

ModLuaFileAppend("data/scripts/items/__drop_money.lua", dir.."scripts/append_gold_drops.lua")

hooks.mod_init = function()
	modify_wandstone()
	modify_mountain_altar()
	modify_xray()
	modify_wand_experimenter()
end

hooks.mod_post_init = function()
	ModLuaFileAppend("data/scripts/gun/gun_extra_modifiers.lua", dir.."scripts/appends/gun_extra_modifiers.lua")
	ModLuaFileAppend("data/scripts/item_spawnlists.lua", dir.."scripts/appends/item_spawnlists.lua")
	ModLuaFileAppend("data/scripts/biomes/snowcastle_hourglass_chamber.lua", dir.."scripts/appends/hourglass_chamber.lua")
	-- ModLuaFileAppend("data/scripts/gun/gun.lua", dir.."/scripts/appends/gun.lua")
	-- ModLuaFileAppend("data/scripts/gun/procedural/gun_procedural.lua", dir.."/scripts/appends/gun_procedural.lua")

	-- ModLuaFileAppend("data/scripts/perks/perk.lua", root.."scripts/appends/perk.lua")
	-- ModLuaFileAppend("data/scripts/magic/altar_tablet_magic.lua", root.."scripts/appends/altar_tablet_magic.lua")

	dofile_once("data/scripts/gun/gun_actions.lua")
	for _,action in pairs(actions) do
		if action.custom_xml_file then
			spell_card_append_targets[action.custom_xml_file] = true
		end
	end

	for path,_ in pairs(spell_card_append_targets) do
		for xml in nxml.edit_file(path) do
			if xml:first_of("AbilityComponent") then break end

			xml:add_child(nxml.new_element("LuaComponent", {
				_tags = "enabled_in_world,enabled_in_inventory,enabled_in_world",
				script_source_file = dir.."spells_materialised/spell_append.lua",
				remove_after_executed = "1"
			}))
		end
	end

	for xml in nxml.edit_file("data/entities/player_base.xml") do
		for child in xml:each_of("Entity") do
			if child.attr.name == "arm_r" then
				child:add_child(nxml.new_element("LuaComponent", {
					script_shot = dir.."spells_materialised/shoot_spell.lua"
				}))
			end
		end
	end
end

hooks.new_eid = function(entity_id)
	if not EntityHasTag(entity_id, "enemy") then return end

	local spell_gems = tonumber(GlobalsGetValue("PERK_PICKED_HARDMOD_SPELL_GEMS_PICKUP_COUNT","0"))
	if spell_gems > 0 then
		EntityAddComponent2(entity_id, "LuaComponent", {
			script_death = "mods/noita.hardmod/files/modules/vanilla_perk_rebalances/scripts/perks/spell_gems_try_drop_on_death.lua",
			execute_every_n_frame = -1,
		})
	end
end

utils.patchifile("data/scripts/perks/adventurer.lua", {
	{
		from = [[heal_entity]],
		insert_before = [[
			for _,child in pairs(EntityGetAllChildren(player_id) or {}) do
				if EntityGetName(child) == "hardmod.wounded_effect" then
					EntityKill(child)
					break
				end
			end
		]]
	}
})

return hooks