local hooks = {}---@type hooks
local utils = dofile_once("mods/noita.hardmod/lib/utilities.lua") ---@type utils
local dir = utils.module_dir.."greed_curse_rework/"

utils.modifile("data/entities/items/pickup/greed_curse.xml",
	[[script_item_picked_up="data/scripts/magic/greed_curse/greed_curse_pickup.lua"]],
	[[script_item_picked_up="mods/noita.hardmod/files/modules/greed_curse_rework/greed_curse_pickup.lua"]]
)

utils.modifile("data/scripts/biomes/temple_altar_left.lua", [[if curse then]], [[if curse and false then]])
ModLuaFileAppend("data/scripts/biomes/boss_arena.lua", dir.."append_boss_arena.lua")

ModMaterialsFileAdd(dir.."materials.xml")
ModLuaFileAppend("data/scripts/items/__drop_money.lua", dir.."append_drop_money.lua")



return hooks
