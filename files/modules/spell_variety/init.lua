local utils = dofile_once("mods/noita.hardmod/lib/utilities.lua") ---@type utils

utils.patchifile("data/entities/animals/boss_limbs/boss_limbs_death.lua", {
	{
		from = [["NOLLA", ]],
		insert_after = [["HARDMOD_NOTLA", "HARDMOD_RANDOM_BURST", ]]
	},
	{
		from = [[for i=1,4 do]],
		to = [[for i=1,5 do]]
	},
})

utils.patchifile("data/scripts/buildings/workshop_trigger_check_stats.lua", {
	{
		from = [[local eid = EntityLoad( "data/entities/items/pickup/chest_random.xml", sx, sy )]],
		to = [[local eid = EntityLoad( "mods/noita.hardmod/files/modules/spell_variety/entities/props/chest_pacifist.xml", sx, sy )]]
	},
})

return {}
